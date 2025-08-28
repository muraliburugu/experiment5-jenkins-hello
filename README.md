
### `README.md` (quick instructions)

````markdown
# Experiment 5 - Jenkins CI/CD Demo

## Prerequisites
- Git repository (GitHub/GitLab/Bitbucket) reachable by Jenkins
- Jenkins server with:
  - Git plugin
  - Maven installed (or a Maven container)
  - (Optional) Docker if building images

## Local build

```bash
mvn -B clean package
java -jar target/experiment5-jenkins-hello-1.0-SNAPSHOT.jar
````

## Steps to run CI/CD in Jenkins

1. Push this project to a Git repo.
2. On Jenkins, create a new Pipeline job and point it to the repository.
3. Configure credentials (if private repo) and set webhook (optional).
4. Ensure Jenkins has a Maven installation configured with the same name used in `Jenkinsfile`.
5. Configure build triggers (e.g., GitHub hook trigger for GITScm polling).
6. Save and run the pipeline. The pipeline will:

   * checkout code
   * run `mvn clean package` (build)
   * run unit tests
   * (optional) build Docker image
   * run `deploy.sh` to copy the jar to `deploys/` (simulated deploy)

## Notes

* Replace `maven 'Maven-3.8'` in `Jenkinsfile` with the actual tool name in Jenkins global tool configuration.
* To deploy to a real server, replace `deploy.sh` with an SCP/SSH command, or push the Docker image to a registry and deploy to Kubernetes.

```

---

## How this maps to your experiment description
- **Create a simple Java application**: `App.java` prints *Hello, World!*
- **Commit the code to a Git repository**: push above tree to your git provider.
- **Create a Jenkins job**: Use the provided `Jenkinsfile` (Pipeline) and point the Jenkins job to the repo.
- **Build the application**: Jenkins runs `mvn clean package` and produces a jar in `target/`.
- **Monitor the build**: Jenkins shows console output, test reports and archived artifacts.
- **Deploy the application**: `deploy.sh` simulates deployment; Dockerfile + image build is provided as a more sophisticated option.

---

If you want, I can:
- generate the actual files for you to download as a zip,
- or create a Git repo structure and show exact commands to push to GitHub,
- or produce a step-by-step Jenkins setup guide with screenshots.

Which would you like next?

```
