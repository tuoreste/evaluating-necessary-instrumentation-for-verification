// Local data races in helper functions: the buffer is passed as a pointer.
// The MPI calls are in main, the racing accesses are in other functions.
// ERROR 1: helper writes the send buffer before MPI_Wait (rank 0)
// ERROR 2: helper reads the receive buffer before MPI_Wait (rank 1)
#include <mpi.h>
#include <stdio.h>

void update(int *value) {
    *value = 42; /* ERROR 1 */
}

int peek(const int *value) {
    return *value; /* ERROR 2 */
}

int main(int argc, char **argv) {
    int rank;
    int a = 1, b = 0;
    MPI_Request req;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == 0) {
        MPI_Isend(&a, 1, MPI_INT, 1, 0, MPI_COMM_WORLD, &req);
        update(&a);
        MPI_Wait(&req, MPI_STATUS_IGNORE);
    } else if (rank == 1) {
        MPI_Irecv(&b, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, &req);
        printf("rank 1 peek: %d\n", peek(&b));
        MPI_Wait(&req, MPI_STATUS_IGNORE);
        printf("rank 1 received: %d\n", b);
    }

    MPI_Finalize();
    return 0;
}