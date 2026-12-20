.PHONY := clean_secrets decrypt encrypt tunnel-token mail-tunnel-token

ifndef AWS_SESSION_TOKEN
  $(error Not logged in, please run 'assume')
endif

clean_secrets:
	@rm -f terraform/secrets.yaml

decrypt: clean_secrets
	@aws kms decrypt \
		--ciphertext-blob $$(cat terraform/secrets.yaml.encrypted) \
		--output text \
		--query Plaintext \
		--encryption-context target=tf-cloudflare | base64 -d > terraform/secrets.yaml

encrypt:
	@aws kms encrypt \
		--key-id alias/generic \
		--plaintext fileb://terraform/secrets.yaml \
		--encryption-context target=tf-cloudflare \
		--output text \
		--query CiphertextBlob > terraform/secrets.yaml.encrypted
	@rm -f terraform/secrets.yaml

tunnel-token:
	@terraform -chdir=terraform output -json tunnel_token

mail-tunnel-token:
	@terraform -chdir=terraform output -json mail_tunnel_token

fmt:
	@terraform -chdir=terraform fmt

init:
	@terraform -chdir=terraform init

plan: init decrypt
	@terraform -chdir=terraform plan

apply: init decrypt
	@terraform -chdir=terraform apply
