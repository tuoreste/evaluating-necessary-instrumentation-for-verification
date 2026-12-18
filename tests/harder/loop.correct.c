// Correct twin of loop.buggy.c: the buffers are used only after MPI_Wait.
#include <mpi.h>
#include <stdio.h>

#define ROUNDS 3

int main(int argc, char **argv) {
    int rank;
    int x = 0, y = 0, sum = 0;
    MPI_Request req;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    for (int i = 0; i < ROUNDS; i++) {
        if (rank == 0) {
            x = i;
            MPI_Isend(&x, 1, MPI_INT, 1, i, MPI_COMM_WORLD, &req);
            MPI_Wait(&req, MPI_STATUS_IGNORE);
            x = 100 + i;
        } else if (rank == 1) {
            MPI_Irecv(&y, 1, MPI_INT, 0, i, MPI_COMM_WORLD, &req);
            MPI_Wait(&req, MPI_STATUS_IGNORE);
            sum += y;
        }
    }

    if (rank == 1) {
        printf("rank 1 sum: %d\n", sum);
    }

    MPI_Finalize();
    return 0;
}