#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct Student {
    int id;
    char name[50];
    float marks;
};

// Function prototypes
void inputStudents(struct Student *students, int n);
void displayStudents(struct Student *students, int n);
void sortStudents(struct Student *students, int n);
float calculateAverage(struct Student *students, int n);

int main() {
    int n;
    printf("Enter number of students: ");
    scanf("%d", &n);

    struct Student *students = (struct Student *) malloc(n * sizeof(struct Student));
    if (students == NULL) {
        printf("Memory allocation failed!\n");
        return 1;
    }

    inputStudents(students, n);
    printf("\n--- Student Data Before Sorting ---\n");
    displayStudents(students, n);

    sortStudents(students, n);
    printf("\n--- Student Data After Sorting by Marks ---\n");
    displayStudents(students, n);

    float avg = calculateAverage(students, n);
    printf("\nAverage Marks: %.2f\n", avg);

    free(students);
    return 0;
}

void inputStudents(struct Student *students, int n) {
    for (int i = 0; i < n; i++) {
        printf("\nEnter details for student %d:\n", i + 1);
        printf("ID: ");
        scanf("%d", &students[i].id);
        printf("Name: ");
        scanf("%s", students[i].name);
        printf("Marks: ");
        scanf("%f", &students[i].marks);
    }
}

void displayStudents(struct Student *students, int n) {
    printf("\n%-10s %-20s %-10s\n", "ID", "Name", "Marks");
    printf("-------------------------------------------\n");
    for (int i = 0; i < n; i++) {
        printf("%-10d %-20s %-10.2f\n", students[i].id, students[i].name, students[i].marks);
    }
}

void sortStudents(struct Student *students, int n) {
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - i - 1; j++) {
            if (students[j].marks < students[j + 1].marks) {
                struct Student temp = students[j];
                students[j] = students[j + 1];
                students[j + 1] = temp;
            }
        }
    }
}

float calculateAverage(struct Student *students, int n) {
    float sum = 0.0;
    for (int i = 0; i < n; i++) {
        sum += students[i].marks;
    }
    return sum / n;
}
