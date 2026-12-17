// Correct twin of waitall-test.buggy.c: buffers are used only after MPI_Test / MPI_Waitall complete them.
#include <mpi.h>
#include <stdio.h>

int main(int argc, char **argv) {
    int rank;
    int a = 0, b = 0, c = 3;
    int done = 0;
    MPI_Request req[2];

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == 0) {
        int other = 4;
        MPI_Isend(&c, 1, MPI_INT, 1, 0, MPI_COMM_WORLD, &req[0]);
        while (!done) {
            MPI_Test(&req[0], &done, MPI_STATUS_IGNORE);
        }
        c = 30;
        MPI_Send(&other, 1, MPI_INT, 1, 1, MPI_COMM_WORLD);
    } else if (rank == 1) {
        MPI_Irecv(&a, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, &req[0]);
        MPI_Irecv(&b, 1, MPI_INT, 0, 1, MPI_COMM_WORLD, &req[1]);
        MPI_Waitall(2, req, MPI_STATUSES_IGNORE);
        printf("rank 1 read a: %d\n", a);
        b = 5;
        printf("rank 1 received: a=%d b=%d\n", a, b);
    }

    MPI_Finalize();
    return 0;
}