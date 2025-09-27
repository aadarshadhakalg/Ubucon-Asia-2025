---
title: Compliance Made Easy
sub_title: 5 Minutes to Secure Your Infrastructure
author: Aadarsha Dhakal
theme:
  override:
    default:
      colors:
        foreground: "beeeff"
---

# The Pain Point

You know the feeling. The server count goes up, and so does the compliance anxiety. It’s like trying to keep your apartment clean, but every day a few hundred new socks appear on the floor.

* Maintaining compliance is complex and time-consuming.
* New regulations? More manual checks!
* Relying on manual checks is error-prone and inefficient.

> **Don't worry, we're not doing dishes today.**

<!-- end_slide -->

# Why Ubuntu Pro?

Because it's your new best friend for security. It's not just an OS; it's a security and compliance platform with superpowers.

* **Enhanced Security Maintenance (ESM):** 10 years of security patches. Ten! That's more years than a full-time student spends on a Ph.D.
* **Comprehensive Coverage:** Patches for the base OS and thousands of applications.
* **Compliance Tools:** Built-in automation to save your sanity.
* **Kernel Livepatch:** Apply critical kernel patches without a single reboot. Your uptime will thank you.
* **FIPS 140-2, CIS, and DISA-STIG:** Certified modules and tools to meet a wide range of standards.

> The secret ingredient? A tool called **USG**, built on **OpenSCAP**.

<!-- end_slide -->

# Demo Time! 🚀

Enough talk. Let's see this in action. I'm going to show you a live, automated compliance check and fix.

<!-- end_slide -->

# Step 1: Enable & Install USG

First, we'll enable the Ubuntu Security Guide (USG) service with Ubuntu Pro and install the tool. It's a quick `pro enable` and `apt install`.

<!-- column_layout: [1,1] -->

<!-- column: 0 -->

```bash +exec +id:enableusg
pro enable usg
```

<!-- column: 1 -->

```bash +exec +id:installusg
apt install -y -qq usg
```
<!-- reset_layout -->

> **Pro Tip:** This is a one-time setup. Once USG is enabled, you're ready for compliance automation.

<!-- end_slide -->

<!-- column_layout: [1,1] -->
<!-- column: 0 -->
<!-- snippet_output: enableusg -->
<!-- column: 1 -->
<!-- snippet_output: installusg -->

<!-- end_slide -->

# Step 2: Audit for Compliance

Now, for the big reveal. Let's audit our system against the **CIS Level 2 Server benchmark**. This command will generate a detailed report showing everything that isn't compliant.

```bash +exec +id:auditoutput
usg audit cis_level2_server
```

> While that's running, think about the time you're saving. No more manual checklists\!

<!-- end_slide -->
<!-- snippet_output: auditoutput -->
<!-- end_slide -->

# Step 3: Fix & Reboot

This is where the magic happens. We'll use the `usg fix` command to automatically apply the security hardening rules from the benchmark. Then, a quick reboot to make sure all changes are in place.

```bash +exec +acquire_terminal
sudo usg fix
/// sleep 30
sudo reboot
```

> It's like an automated spring cleaning for your server's security settings.

<!-- end_slide -->

# Step 4: Re-Audit to Confirm

And now, for the final check. Let's run the audit again to confirm that we are now fully compliant. The report should show a much healthier security posture.

```bash:exec
sudo usg audit cis_level2_server
```

> **And just like that... compliant.**

<!-- end_slide -->

# Conclusion

You've just witnessed how Ubuntu Pro makes compliance a breeze.

  * **Reduced Manual Effort:** Automate checks and remediation.
  * **Improved Security Posture:** Proactively find and fix vulnerabilities.
  * **Simplified Audits:** Easily generate detailed reports for your auditors.
  * **Cost-Effective:** Consolidate your security and compliance management.

> Ubuntu Pro: Your partner in achieving and maintaining compliance.

<!-- end_slide -->

# Thank You\!

"Compliance is like doing the dishes. Nobody wants to do it, but when you don't, it piles up."

  * Questions?
  * Find me in the networking lounge\!

<!-- end_slide -->