const base = {
    get() {
        return {
            url : "http://localhost:8080/springboot2y6s2/",
            name: "springboot2y6s2",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/springboot2y6s2/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "基于java的健身房管理系统"
        } 
    }
}
export default base
