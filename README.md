# Kirito

Kirito adalah sebuah aplikasi berbasis Go yang dapat dijalankan sebagai container dan di-deploy ke Kubernetes.

- `main.go`: Kode utama aplikasi Go.
- `Dockerfile`: Untuk membangun image container aplikasi.
- `deployment.yaml`: Manifest Kubernetes untuk deployment aplikasi.
- `kubeconfig.yml`: Konfigurasi Kubernetes.
- `go.mod`: Manajemen dependensi Go.

## Cara Menjalankan

### 1. Build Aplikasi

```bash
go build -o kirito main.go
```

### 2. Build Docker Image

```bash
docker build -t kirito:latest .
```

### 3. Deploy ke Kubernetes

Pastikan kubeconfig sudah benar, lalu jalankan:

```bash
kubectl apply -f deployment.yaml
```
