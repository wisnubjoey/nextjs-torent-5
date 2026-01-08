# Menggunakan base image Node.js versi ringan (Alpine)
FROM node:22-alpine

# Menentukan folder kerja di dalam container
WORKDIR /app

# Menyalin file package.json dan package-lock.json
COPY package*.json ./

# Menginstall dependencies
RUN npm install

# Menyalin seluruh sisa kode project ke dalam container
COPY . .

# Membuka port 3000 (port default Next.js)
EXPOSE 3000

# Perintah untuk menjalankan aplikasi saat container start
CMD ["npm", "run", "dev"]