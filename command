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




Step 2: Connect your Mac to CCE over VPN

1. Allow VPN users to reach the API server (Huawei Cloud console):

VPC console → Security Groups → find the cluster's control-plane group (named like <cluster-name>-cce-control-xxxx)
Inbound Rules → Add Rule: Protocol TCP, Port 5443, Source = your VPN client CIDR (e.g. 192.168.100.0/24)

2. Check your permissions:
CCE console → Permissions → make sure your IAM user has cluster-admin on the management cluster.

3. Download the intranet kubeconfig:
CCE console → management cluster → Overview → Connection Information → kubectl → Configure → choose a validity period (e.g. 1 year) → Download. It lands in your Downloads folder.

4. Move it into place (VS Code terminal; adjust the file name if it's different):

bash
mkdir -p ~/.kube
mv ~/Downloads/kubeconfig.yaml ~/.kube/config
chmod 600 ~/.kube/config

5. Connect the VPN, then check you can reach the API server:

bash
grep server ~/.kube/config            # note the private IP
nc -vz <that-private-IP> 5443

succeeded means the network path is good. If it times out, the problem is the VPN route or the security group from item 1.

6. Test kubectl:

bash
kubectl config get-contexts
kubectl config use-context internal
kubectl get nodes

Reply yes when your nodes show Ready, or paste the error if something fails. Next is Step 3: installing Argo CD with Helm.
