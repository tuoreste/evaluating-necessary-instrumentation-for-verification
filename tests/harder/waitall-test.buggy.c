// Races on both ranks, completed with MPI_Waitall and MPI_Test instead of MPI_Wait.
// Rank 0 sends c with MPI_Isend and polls with MPI_Test.
// Rank 1 receives a and b with two MPI_Irecv and completes both with MPI_Waitall.
// ERROR 1: write to send buffer c before MPI_Test reports completion (rank 0)
// ERROR 2: read of receive buffer a before MPI_Waitall (rank 1)
// ERROR 3: write to receive buffer b before MPI_Waitall (rank 1)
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
        c = 30; /* ERROR 1 */
        while (!done) {
            MPI_Test(&req[0], &done, MPI_STATUS_IGNORE);
        }
        MPI_Send(&other, 1, MPI_INT, 1, 1, MPI_COMM_WORLD);
    } else if (rank == 1) {
        MPI_Irecv(&a, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, &req[0]);
        MPI_Irecv(&b, 1, MPI_INT, 0, 1, MPI_COMM_WORLD, &req[1]);
        printf("rank 1 read a: %d\n", a); /* ERROR 2 */
        b = 5; /* ERROR 3 */
        MPI_Waitall(2, req, MPI_STATUSES_IGNORE);
        printf("rank 1 received: a=%d b=%d\n", a, b);
    }

    MPI_Finalize();
    return 0;
}