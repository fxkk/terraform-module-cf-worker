
export default {
  async fetch(request, env) {
    return Response.json({
      message: env.MESSAGE,
    });
  },
};