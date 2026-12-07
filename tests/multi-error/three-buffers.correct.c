// Correct twin of three-buffers.buggy.c: every buffer is used only after MPI_Wait.
#include <mpi.h>
#include <stdio.h>

int main(int argc, char **argv) {
    int rank;
    int a = 1, b = 2, c = 0, d = 0;
    MPI_Request req[2];

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == 0) {
        MPI_Isend(&a, 1, MPI_INT, 1, 0, MPI_COMM_WORLD, &req[0]);
        MPI_Isend(&b, 1, MPI_INT, 1, 1, MPI_COMM_WORLD, &req[1]);
        MPI_Wait(&req[0], MPI_STATUS_IGNORE);
        MPI_Wait(&req[1], MPI_STATUS_IGNORE);
        a = 10;
    } else if (rank == 1) {
        MPI_Irecv(&c, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, &req[0]);
        MPI_Irecv(&d, 1, MPI_INT, 0, 1, MPI_COMM_WORLD, &req[1]);
        MPI_Wait(&req[0], MPI_STATUS_IGNORE);
        MPI_Wait(&req[1], MPI_STATUS_IGNORE);
        printf("rank 1 read c: %d\n", c);
        d = 5;
        printf("rank 1 received: c=%d d=%d\n", c, d);
    }

    MPI_Finalize();
    return 0;
}