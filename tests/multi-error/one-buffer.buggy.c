// Several conflicting accesses to one receive buffer between MPI_Irecv and MPI_Wait.
// Rank 0 sends 4 ints with MPI_Send, rank 1 receives them into buf with MPI_Irecv.
// ERROR 1: read of buf[0] before MPI_Wait
// ERROR 2: write to buf[1] before MPI_Wait
// ERROR 3: read of buf[2] before MPI_Wait
#include <mpi.h>
#include <stdio.h>

int main(int argc, char **argv) {
    int rank;
    int buf[4] = {0, 0, 0, 0};
    int sum = 0;
    MPI_Request req;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == 0) {
        int data[4] = {1, 2, 3, 4};
        MPI_Send(data, 4, MPI_INT, 1, 0, MPI_COMM_WORLD);
    } else if (rank == 1) {
        MPI_Irecv(buf, 4, MPI_INT, 0, 0, MPI_COMM_WORLD, &req);
        printf("rank 1 read buf[0]: %d\n", buf[0]); /* ERROR 1 */
        buf[1] = 7; /* ERROR 2 */
        sum = buf[2]; /* ERROR 3 */
        MPI_Wait(&req, MPI_STATUS_IGNORE);
        printf("rank 1 received: %d %d %d %d (sum=%d)\n", buf[0], buf[1], buf[2], buf[3], sum);
    }

    MPI_Finalize();
    return 0;
}