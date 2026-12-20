1. Create a personal bin folder and add it to your PATH:

bash
mkdir -p ~/bin
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

2. Detect your Mac's chip:

bash
ARCH=$(uname -m); [ "$ARCH" = "x86_64" ] && ARCH=amd64; echo $ARCH

(arm64 = M1–M4, amd64 = Intel)

3. kubectl:

bash
curl -Lo ~/bin/kubectl "https://dl.k8s.io/release/$(curl -Ls https://dl.k8s.io/release/stable.txt)/bin/darwin/${ARCH}/kubectl"
chmod +x ~/bin/kubectl

4. Helm (the installer script, told not to use sudo):

bash
curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
  | HELM_INSTALL_DIR=$HOME/bin USE_SUDO=false bash

5. argocd CLI (needed in Step 3):

bash
curl -Lo ~/bin/argocd "https://github.com/argoproj/argo-cd/releases/latest/download/argocd-darwin-${ARCH}"
chmod +x ~/bin/argocd

6. Check:

bash
kubectl version --client
helm version
argocd version --client


step 2: 

mkdir -p ~/.kube
mv ~/Downloads/kubeconfig.yaml ~/.kube/config
chmod 600 ~/.kube/config
kubectl config get-contexts
kubectl config use-context external
grep server ~/.kube/config     # the external entry should show the EIP
