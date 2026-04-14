# استخدم Node رسمي
FROM node:18-alpine

# إنشاء فولدر جوه الكونتينر
WORKDIR /app

# نسخ package files
COPY package*.json ./

# تثبيت dependencies
RUN npm install

# نسخ باقي الكود
COPY . .

# فتح البورت
EXPOSE 3000

# تشغيل السيرفر
CMD ["node", "app.js"]