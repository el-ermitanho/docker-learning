export default {
  server: {
    proxy: {
      "/api": { target: "http://api:3000", rewrite: (p) => p.replace(/^\/api/, "") },
    },
  },
};
