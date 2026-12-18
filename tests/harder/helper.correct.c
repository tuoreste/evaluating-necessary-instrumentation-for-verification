// Correct twin of helper.buggy.c: the helpers are called only after MPI_Wait.
#include <mpi.h>
#include <stdio.h>

void update(int *value) {
    *value = 42;
}

int peek(const int *value) {
    return *value;
}

int main(int argc, char **argv) {
    int rank;
    int a = 1, b = 0;
    MPI_Request req;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == 0) {
        MPI_Isend(&a, 1, MPI_INT, 1, 0, MPI_COMM_WORLD, &req);
        MPI_Wait(&req, MPI_STATUS_IGNORE);
        update(&a);
    } else if (rank == 1) {
        MPI_Irecv(&b, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, &req);
        MPI_Wait(&req, MPI_STATUS_IGNORE);
        printf("rank 1 peek: %d\n", peek(&b));
        printf("rank 1 received: %d\n", b);
    }

    MPI_Finalize();
    return 0;
}