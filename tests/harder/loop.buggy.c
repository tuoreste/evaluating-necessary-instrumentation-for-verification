// Local data races inside a loop: the same source lines race in every iteration.
// Rank 0 sends x three times with MPI_Isend, rank 1 receives y three times with MPI_Irecv.
// ERROR 1: write to send buffer x before MPI_Wait (in every iteration)
// ERROR 2: read of receive buffer y before MPI_Wait (in every iteration)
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
            x = 100 + i; /* ERROR 1 */
            MPI_Wait(&req, MPI_STATUS_IGNORE);
        } else if (rank == 1) {
            MPI_Irecv(&y, 1, MPI_INT, 0, i, MPI_COMM_WORLD, &req);
            sum += y; /* ERROR 2 */
            MPI_Wait(&req, MPI_STATUS_IGNORE);
        }
    }

    if (rank == 1) {
        printf("rank 1 sum: %d\n", sum);
    }

    MPI_Finalize();
    return 0;
}