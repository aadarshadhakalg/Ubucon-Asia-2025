.PHONY: present
present:
	@echo "Presenting the project..."
	vagrant ssh -c 'sudo -i presenterm -x /root/presentation.md'
