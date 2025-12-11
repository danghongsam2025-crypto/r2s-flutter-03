#include <stdio.h>

// khai bao
void nhapMang(int a[], int *n);
void xuatMang(int a[], int n);
void inGiamDan(int a[], int n);
int tatCaLe(int a[], int n);
int timKiem(int a[], int n, int x);
int laSoNguyenTo(int n);
void hienThiSoNguyenTo(int a[], int n);

// main
int main() {
    int a[100];
    int n = 0;
    int chon;

    do {
        printf("\n===== Menu =====\n");
        printf("1. Nhap mang\n");
        printf("2. Xuat mang\n");
        printf("3. In mang theo thu tu giam dan\n");
        printf("4. Kiem tra tat ca phan tu co phai so le\n");
        printf("5. Tim kiem mot gia tri\n");
        printf("6. Hien thi cac so nguyen to trong mang\n");
        printf("7. Thoat\n");
        printf("Moi chon: ");
        scanf("%d", &chon);

        switch (chon) {
            case 1:
                nhapMang(a, &n);
                break;

            case 2:
                if (n == 0) printf("Chua khoi  tao mang!\n");
                else xuatMang(a, n);
                break;

            case 3:
                if (n == 0) printf("Chua khoi  tao mang!\n");
                else inGiamDan(a, n);
                break;

            case 4:
                if (n == 0) printf("Chua khoi  tao mang!\n");
                else {
                    if (tatCaLe(a, n))
                        printf("Tat ca cac phan tu trong mang deu la so le.\n");
                    else
                        printf("Mang co phan tu khong phai so le.\n");
                }
                break;

            case 5:
                if (n == 0) printf("Chua khoi  tao mang!\n");
                else {
                    int x;
                    printf("Nhap gia tri can tim: ");
                    scanf("%d", &x);
                    int count = timKiem(a, n, x);
                    printf("Gia tri %d xuat hien %d lan trong mang.\n", x, count);
                }
                break;

            case 6:
                if (n == 0) printf("Chua khoi  tao mang!\n");
                else hienThiSoNguyenTo(a, n);
                break;

            case 7: {
                int xacNhan;
                printf("Ban co chac chan muon thoat? (1 = Co): ");
                scanf("%d", &xacNhan);
                if (xacNhan == 1) {
                    printf("Tam biet Hong Sam. Hen gap lai!\n");
                    return 0;
                }
                break;
            }

            default:
                printf("Lua chon khong hop le!\n");
        }

    } while (1);

    return 0;
}

// dinh nghia ham

// 1. Nhap mang
void nhapMang(int a[], int *n) {
    do {
        printf("Nhap so phan tu (1-100): ");
        scanf("%d", n);
    } while (*n < 1 || *n > 100);

    for (int i = 0; i < *n; i++) {
        printf("Nhap a[%d]: ", i);
        scanf("%d", &a[i]);
    }
    printf("Nhap mang thanh cong!\n");
}

// 2. Xuat mang
void xuatMang(int a[], int n) {
    printf("Mang: ");
    for (int i = 0; i < n; i++) {
        printf("%d ", a[i]);
    }
    printf("\n");
}

// 3. In mang giam dan
void inGiamDan(int a[], int n) {
    int temp;
    for (int i = 0; i < n - 1; i++) {
        for (int j = i + 1; j < n; j++) {
            if (a[i] < a[j]) {
                temp = a[i];
                a[i] = a[j];
                a[j] = temp;
            }
        }
    }
    printf("Mang theo thu tu giam dan: ");
    xuatMang(a, n);
}

// 4. Kiem tra tat ca so le
int tatCaLe(int a[], int n) {
    for (int i = 0; i < n; i++) {
        if (a[i] % 2 == 0) return 0;
    }
    return 1;
}

// 5. Tim kiem gia tri
int timKiem(int a[], int n, int x) {
    int count = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] == x) count++;
    }
    return count;
}

// 6. Kiem tra số ngto
int laSoNguyenTo(int n) {
    if (n < 2) return 0;
    for (int i = 2; i * i <= n; i++) {
        if (n % i == 0) return 0;
    }
    return 1;
}

// 6. Hiển thị so ngto
void hienThiSoNguyenTo(int a[], int n) {
    printf("Cac so nguyen to trong mang: ");
    int found = 0;
    for (int i = 0; i < n; i++) {
        if (laSoNguyenTo(a[i])) {
            printf("%d ", a[i]);
            found = 1;
        }
    }
    if (!found) printf("Khong co so nguyen to nao.");
    printf("\n");
}
