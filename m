Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172173;
	b=vNUJM4IW8jAlV8H+9eA3q+aVEOsGhSZTJXBr0gjPdo6WET30jBHnaAcGe59nyHpDhHTG
	 iTO66BFv4uPkTOVlsy9VKQUdFe4KMK2V5gYtSi/yNjuBchvhAjPUw7FcolBgAlzruysSO
	 gLx357O1Pga7dRfI+DmUuw1/HgSTduW+iZDMWxnFTUM5up44/0qQUElMdeBxTyuLPJeO0
	 lVdXgMeSc3x0eN3dNLB/Fq+2xJDgKecYlnOEaaA+QHKuSRm2V4MhwVIbpRz9FBzsogOR2
	 wy5Q/RMix7S0/pcTrk2yJAsR7pRCNtHs9ty+CGbE7QPCAKqgzpdT29zO5n5OOmi8hGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U+pb+Nx8dCD5pecyyBqrMW+ftuyEMAI08HUe65XVDac=;
	b=Ifo4Q432IX0AJlejELtv+UjS/e8sHCtBtJdNgX4nMUbigJ15nSaXX9kp3IYddEGxS9TC
	 V00O+6pevOxSHQ8r6b1icG+oZDNVswHnVxJqfnLRsGY/Lm67RUxKeiZelbq13b9u/DW09
	 TuJExVORFFg3J0DzWdSsjwdTf2TG3RRf23+vsm0lQb9smCKHnxDwl01TjRNrJjoPD8m6K
	 C/2n3uKH1qeR1apXGPXe3N3gLEvPWrwyQ6jw62caaNjrHr9L/w0R5JutZOzxxQJqmXl4c
	 7xhZDPRHiBnq/IoLqK0tY2qUrGlT+j79usqLbbNkcU+XF91E/PQ0aFsBolFokzHXYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oiZSy8Ki;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC1F606A32C
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 14:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oiZSy8Ki
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d1859e1cso1997888eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 06:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172171; x=1797776971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+pb+Nx8dCD5pecyyBqrMW+ftuyEMAI08HUe65XVDac=;
        b=oiZSy8Kiokls4YZH3QXkU9ANjiGcwh9sfWTh/effDISNFmyH4hoyd4CWx4OJVvGfGI
         p7JKlyKSKQgz1YMXZZ9xpjI+imF5h0Klv4/3p1No1Val3w2aBZU5dwHKRPVNBBeq/AdB
         hC17a13XohTcY8kWPrfu+dD0KktjY8uzXlzIQYjAxHKTm/EX185JLXZmIoXDcClDjGEs
         M4WhJ8UUJnxiYMASBQMuRhN/VzABq2312CYFOEKtsdlKVKJKJ8FpQhAqlJlOUZfpr8Yt
         0kiqJ7899CFOYtUJTtpmIpFFCs9G0jAskkTCMP6kiObiJXCxJ6vzWudpArzB4XoKD04b
         n6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172171; x=1797776971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+pb+Nx8dCD5pecyyBqrMW+ftuyEMAI08HUe65XVDac=;
        b=s7rOTnsVM9+9SCmMnCOTKh6bto/cjuWn7xHAkDCyKBzSf/onqv8oT0/pqSj+DkKq/x
         P/a0MHWcmVUILRzNrBQXVYxNhvPYqMrLH6n4hyfUdlXVMly1n5rAKIfi+vLXpy2PejHl
         +v+DF9D4KtKKxeltNrX4ubldHhcKN5XBntEuH3Mfl292ZA1jVw38VFhBoICjzm1w0Rsx
         VHKrEUfMckMQ4NUpZvhPPJ+JqA7ZnmxrjMDCAidWWcYMwoLJ8mr45/xZMEnp124ZL9be
         LMq0NI6ttc4VjvWtUjjhML6Qqzq58Znf/bmeJBJtCHtDR+uR4yM9p80hXpYyzh2jAJZ5
         bMgw==
X-Forwarded-Encrypted: i=1; AL+hErH2yUq+NNYZP3SGPyDgA8+GeH9KvQqZ4upZgFJOeZOZjZMvI1zmQmUZ55AqjNRg7IeE0QpqOua28gZsSyTu8WXhP8eP@vger.kernel.org
X-Gm-Message-State: AB4q+uE6TOGRWGWGXyZ7IsetHRWSKCxHBeBh/1+RcDcZZu4JNbHn+KBV
	hQnpEW7Qt6SNx6Wv5PlfLqmZL2H4mbq7hv0f5fEArj2u+uSY4RUsSvpe
X-Gm-Gg: AZFdTZcaNyA6bBr5mWMPAL14F4hH4sS0f6aFQ09V1jtL/mLMNbpixZMJx/9C2KcMTzb
	xe3P/9E7y4mbY6I8WggN5pK/I8hz/E62Dn29sEdj6ofEBB2Ollrgvuc59txl9pzcHlEYB5ajtMd
	+AOpjm2VBjQVgOu/4J+Zg2A9XcYezcTcwv99cLBlTvqO/EFL3qGdEmCp02C80yr5dAurdUzegcw
	HxrlJ7F8s1E+kAILsdNmGIzIUAAD+SZk8mp+YjK2NLWb/BYwtU1sb84xw92wnYxmDzavdJTxtHE
	3xz5EUMAzQQ0uDUmiyK/VnlLKAzITubSwGocnlcW++y3TlzxOb7wFJEpAFRzo6eMERHFXdLDX1l
	YxNn8fhXTyp9mHgxZgIgthpYQqIvYV2JU5fTDr8fH6CEHnp1HldJj9fWeOTe7VCbdsoxfBBuiO+
	PG6b4qOAHxs50Aok8/83IlCmkXrwO/UtAKW2hLyq/8eqOT/c29pmjQEavnUJotFg64k5sPaAAgn
	Y0acxa+1rnrI1ffz/B60zcQ6ZI49K0XDTR8jKwneqwkSxal82mk75VSQyXGPR99Uy5138dHwr8t
	MWLYbm1RJnV/MY1S0WneUhFxM8r3gIn0v3pc1Ba/NiQlYqDClcYb7Cp54IVSHljAmWayGzthIOU
	ifuN3z0yzogxBBdOvC2ArOmNKkauCtAfwTzy8c/rEI31Cczn5x2GdhpZKw+JtzoPvHcpwVvp0Ww
	6Zqu7HaQ==
X-Received: by 2002:a05:693c:2a18:b0:389:e08c:d4db with SMTP id 5a478bee46e88-389f493c297mr3871915eec.22.1797172170739;
        Sun, 13 Dec 2026 06:29:30 -0800 (PST)
Received: from lenovo (r186-48-169-199.dialup.adsl.anteldata.net.uy. [186.48.169.199])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm20535596eec.3.2026.12.13.06.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:29:29 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
Date: Sun, 13 Dec 2026 11:29:24 -0300
Message-ID: <20261213142924.1736593-1-ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213014233.901273-1-ldominguezvega@gmail.com>
References: <20261213014233.901273-1-ldominguezvega@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo ThinkBook 16p Gen 2 (AMD) uses an ITE embedded controller
running Bitland firmware. Its fan and battery charge control state lives
in EC RAM outside the ACPI EC address space: ACPI only exposes a fixed
60/55 conservation mode (through ideapad-laptop) and the platform
profile, with no fan speed reporting and no way to choose a charge
limit.

The EC firmware implements two vendor commands on the ACPI EC ports
that read (0x92) and write (0x93) a byte of EC RAM. Use them, through
ec_transaction(), to provide:

 - hwmon fan[1-2]_input (RPM) and pwm[1-2] (current duty),
 - hwmon pwm[1-2]_enable to switch each fan between the EC fan curve (2)
   and full speed (0). A lower manual duty is deliberately not offered:
   once the duty override is set, the EC firmware has no thermal
   fallback and only sleep or power-off clears it. Suspend, shutdown and
   unloading the driver return both fans to the EC curve.
 - the power supply charge_control_{start,end}_threshold properties on
   the ACPI battery, through the EC command mailbox (group 0x10;
   sub-command 0x0D sets a limit, 0x0F clears it), which the firmware
   also uses for its own charge limit presets. Values are rounded into
   what the EC supports (end 50-100, start 40 to end - 5, the gap the
   firmware presets use); end 100 removes the limit. A limit set this
   way takes precedence over the conservation mode while it is set, and
   stays in the EC after the driver is unloaded. The driver clears the
   mailbox status byte before each command and confirms the result by
   reading back the stored thresholds and the limit flags.

No ACPI table accesses the mailbox: AML reaches EC RAM only through the
0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8400 and 0x8A00
onwards), while the mailbox is at 0x8150-0x8154. SMM code was not
analysed.

The EC RAM addresses and the mailbox protocol were found by static
analysis of the EC firmware contained in Lenovo's BIOS update GXCN50WW
(the final BIOS release for this machine) and checked on hardware. The
driver binds only to that BIOS and EC firmware release, and at probe
checks read-only that the EC answers and reports plausible fan state.

Tested on a ThinkBook 16p G2 ACH (20YM) with BIOS GXCN50WW: switching a
fan to full speed raises its duty to 255 and its reading to the
firmware's 4000 RPM cap, and switching back returns it to the EC curve;
an 80/75 limit starts charging from 60% and stops at 80%; threshold
writes round into range, out-of-range values are rejected, and end 100
clears the limit, after which conservation mode applies its 60/55
again; unloading restores the EC fan curve. The suspend and shutdown
fan reset was not tested on hardware. Built with W=1 and checked with
sparse and checkpatch --strict.

Tool use: the EC firmware analysis (radare2 disassembly of the 8051 EC
image, cross-checked against the DSDT), the driver and this changelog
were produced by an AI coding assistant, Claude Opus 5.5 through Claude
Code, working interactively with the submitter, who directed the work,
ran every hardware test above, reviewed the code and is responsible for
it. The patch was then reviewed for correctness and for security by
Claude Fable 5.2; its findings (a swallowed EC error in the mailbox
poll, an unverified mailbox status, an unlocked threshold read-modify-
write, threshold ABI range handling, missing suspend and shutdown
handling, the EC firmware release match and the probe check) are
addressed in this version, as are the valid findings of the Sashiko AI
review of v1.

Signed-off-by: Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
---

Notes:
    Changes in v2:
    - Clear the mailbox status byte before each command and verify the limit
      flags as well as the thresholds after setting a limit (Sashiko)
    - Only clear a user limit, and verify the clear; writing only the start
      threshold without an active limit no longer touches the EC (Sashiko)
    - Clamp the end threshold to 50 before deriving the start threshold, so
      end=49 gives 45/50 instead of 44/50 (Sashiko)
    - Block pwm_enable writes from shutdown onwards under the hwmon lock, so
      a racing write cannot leave a fan at full speed across a reboot (Sashiko)
    - Move the Makefile entry out of the WMI drivers section (Sashiko)
    
    Not changed: devm_battery_hook_register() exists in
    include/acpi/battery.h (pdx86 for-next) and is used by ayaneo-ec.c; the
    v1 build was clean. The hwmon device stays in this driver, as in
    ayaneo-ec, msi-ec and oxpec; happy to split it if the hwmon maintainers
    prefer.
    
    v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

 .../admin-guide/laptops/bitland-ec.rst        |  66 ++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 MAINTAINERS                                   |   7 +
 drivers/platform/x86/Kconfig                  |  16 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 656 ++++++++++++++++++
 6 files changed, 749 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 drivers/platform/x86/bitland-ec.c

diff --git a/Documentation/admin-guide/laptops/bitland-ec.rst b/Documentation/admin-guide/laptops/bitland-ec.rst
new file mode 100644
index 000000000..2b2510877
--- /dev/null
+++ b/Documentation/admin-guide/laptops/bitland-ec.rst
@@ -0,0 +1,66 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Bitland embedded controller on the Lenovo ThinkBook 16p Gen 2
+=============================================================
+
+The Lenovo ThinkBook 16p Gen 2 (AMD, "ThinkBook 16p G2 ACH") uses an
+embedded controller running Bitland firmware. Its fan and charge control
+state lives outside the ACPI EC address space, so neither ACPI nor the
+``ideapad-laptop`` driver exposes it. The ``bitland-ec`` driver reaches it
+through two vendor EC commands that read and write the controller's RAM.
+
+Module loading
+--------------
+
+The driver loads automatically through a DMI table. It only binds to BIOS
+version GXCN50WW (EC firmware release 1.50), the final BIOS release for
+this machine, whose EC firmware was analysed. The EC firmware ships inside
+the BIOS update and other BIOS versions were not analysed. At load the
+driver also checks, read-only, that the EC answers and reports plausible
+fan state, and refuses to bind otherwise.
+
+Fans
+----
+
+The driver registers a hwmon device named ``bitland_ec`` with two fans:
+
+``fan[1-2]_input``
+  Fan speed in RPM. The EC firmware clamps the reading at 4000 RPM, so
+  any higher speed reads as 4000.
+
+``pwm[1-2]``
+  Current PWM duty, 0-255 (read only).
+
+``pwm[1-2]_enable``
+  ``2`` lets the EC fan curve drive the fan (default), ``0`` runs the fan
+  at full speed. No other value is accepted: once a manual duty is set the
+  EC has no thermal fallback, so a lower manual speed is deliberately not
+  supported. After switching back to ``2`` the EC lowers the duty one step
+  at a time, which takes about 40 seconds. Suspend, shutdown and unloading
+  the driver return both fans to the EC curve; set ``0`` again after resume
+  if needed.
+
+Battery charge limit
+--------------------
+
+The driver adds the standard ``charge_control_start_threshold`` and
+``charge_control_end_threshold`` attributes to the ACPI battery. The EC
+stops charging at the end threshold and resumes below the start
+threshold. Both attributes accept 0-100 and round into what the EC
+supports: the end threshold to 50-100, the start threshold to 40 up to
+end - 5. Writing only the end threshold keeps the current start threshold
+when that leaves a 5 point gap, otherwise it sets start to end - 5. When
+raising both, write the end threshold first.
+
+Writing 100 to the end threshold removes the limit. Without an active
+limit the attributes read 0 and 100, and writing only the start threshold
+changes nothing.
+
+A limit set here takes precedence over the conservation mode exposed by
+``ideapad-laptop`` (the ``Long_Life`` charge type, a fixed 60/55 limit):
+while it is set, conservation mode neither overrides nor clears it. After
+removing the limit, conservation mode applies again if it is enabled, and
+the attributes then show its 60/55 limit.
+
+The limit stays in the EC when the driver is unloaded. The EC may lose it
+when it loses power completely, so userspace should set it at every boot.
diff --git a/Documentation/admin-guide/laptops/index.rst b/Documentation/admin-guide/laptops/index.rst
index c0b911d05..e6324db71 100644
--- a/Documentation/admin-guide/laptops/index.rst
+++ b/Documentation/admin-guide/laptops/index.rst
@@ -9,6 +9,7 @@ Laptop Drivers
 
    alienware-wmi
    asus-laptop
+   bitland-ec
    disk-shock-protection
    lg-laptop
    samsung-galaxybook
diff --git a/MAINTAINERS b/MAINTAINERS
index ba7650cb8..6f11876ba 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4781,6 +4781,13 @@ S:	Odd Fixes
 F:	Documentation/block/bfq-iosched.rst
 F:	block/bfq-*
 
+BITLAND EC DRIVER
+M:	Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/admin-guide/laptops/bitland-ec.rst
+F:	drivers/platform/x86/bitland-ec.c
+
 BITMAP API
 M:	Yury Norov <yury.norov@gmail.com>
 R:	Rasmus Villemoes <linux@rasmusvillemoes.dk>
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39cafe..6c68c3d2e 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -129,6 +129,22 @@ config BITLAND_MIFS_WMI
 	  To compile this driver as a module, choose M here: the module will
           be called bitland-mifs-wmi.
 
+config BITLAND_EC
+	tristate "Bitland EC driver for Lenovo ThinkBook 16p Gen 2"
+	depends on DMI
+	depends on ACPI_EC
+	depends on ACPI_BATTERY
+	depends on HWMON
+	help
+	  This driver supports the Bitland embedded controller of the
+	  Lenovo ThinkBook 16p Gen 2 (AMD). It reports the speed and duty
+	  of both fans and allows switching each fan between full speed
+	  and the EC fan curve via hwmon, and sets the battery charge
+	  thresholds via the power supply class.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called bitland-ec.
+
 config ACERHDF
 	tristate "Acer Aspire One temperature and fan driver"
 	depends on ACPI_EC && THERMAL
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index 405e487a4..4ebbf581f 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -31,6 +31,9 @@ obj-$(CONFIG_APPLE_GMUX)	+= apple-gmux.o
 # Ayaneo
 obj-$(CONFIG_AYANEO_EC)		+= ayaneo-ec.o
 
+# Bitland
+obj-$(CONFIG_BITLAND_EC)		+= bitland-ec.o
+
 # Cisco/Meraki
 obj-$(CONFIG_MERAKI_MX100)	+= meraki-mx100.o
 
diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bitland-ec.c
new file mode 100644
index 000000000..5e475ea8f
--- /dev/null
+++ b/drivers/platform/x86/bitland-ec.c
@@ -0,0 +1,656 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Bitland embedded controller driver for the Lenovo ThinkBook 16p Gen 2
+ *
+ * The embedded controller (ITE, Bitland firmware) keeps its fan and charge
+ * control state in internal RAM outside the ACPI EC address space. Its
+ * ports 0x62/0x66 command handler implements two vendor commands:
+ *
+ *   0x92 hi lo       -> returns the EC RAM byte at hi:lo
+ *   0x93 hi lo data  -> writes data to EC RAM hi:lo
+ *
+ * Fans:
+ *   0x8830-31 / 0x8832-33  fan 1 / fan 2 speed in RPM, big-endian. The
+ *                          firmware clamps the reading at 4000.
+ *   0x883E / 0x883F        fan 1 / fan 2 duty override. 0 selects the EC
+ *                          fan curve; any other value makes the EC drive
+ *                          the PWM at min(value, cycle).
+ *   0x1805 / 0x1804        fan 1 / fan 2 PWM duty, 0x1841 PWM cycle.
+ *
+ * Only full speed (0xFF) or the EC curve (0x00) is ever written to the
+ * overrides. A lower manual duty is deliberately not supported: once an
+ * override is set the EC firmware has no thermal fallback, and only sleep
+ * or power-off clears it.
+ *
+ * Battery charge thresholds go through a command mailbox polled by the EC
+ * main loop: group 0x8150, sub-command 0x8151, status 0x8152 (0x55 = done),
+ * arguments 0x8153-0x8154. Group 0x10 sub-command 0x0D stores stop/start
+ * percentages at 0x83A9/0x83AB and sets the "limit active" (0x83C0 bit 3)
+ * and "user limit" (bit 6) flags; sub-command 0x0F clears the flags. While
+ * the user limit flag is set, the fixed 60/55 Lenovo conservation mode does
+ * not override it. No ACPI table accesses the mailbox: AML reaches EC RAM
+ * only through the 0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8400
+ * and 0x8A00 onwards).
+ *
+ * The addresses were found by static analysis of the EC firmware contained
+ * in Lenovo's BIOS update GXCN50WW, the last release for this machine, and
+ * verified on hardware. The driver only binds to that BIOS version.
+ */
+
+#include <acpi/battery.h>
+#include <linux/acpi.h>
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/hwmon.h>
+#include <linux/init.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/power_supply.h>
+#include <linux/types.h>
+
+#define BITLAND_EC_CMD_RAM_READ		0x92
+#define BITLAND_EC_CMD_RAM_WRITE	0x93
+
+#define BITLAND_EC_FAN_OVERRIDE_FULL	0xFF
+#define BITLAND_EC_FAN_OVERRIDE_AUTO	0x00
+#define BITLAND_EC_PWM_ENABLE_FULL	0
+#define BITLAND_EC_PWM_ENABLE_AUTO	2
+#define BITLAND_EC_PWM_CYCLE		0x1841
+
+#define BITLAND_EC_MB_GROUP		0x8150
+#define BITLAND_EC_MB_SUB		0x8151
+#define BITLAND_EC_MB_STATUS		0x8152
+#define BITLAND_EC_MB_ARG0		0x8153
+#define BITLAND_EC_MB_ARG1		0x8154
+#define BITLAND_EC_MB_GROUP_BATTERY	0x10
+#define BITLAND_EC_MB_SUB_SET_LIMIT	0x0D
+#define BITLAND_EC_MB_SUB_CLEAR_LIMIT	0x0F
+#define BITLAND_EC_MB_STATUS_OK		0x55
+#define BITLAND_EC_MB_POLL_US		20000
+#define BITLAND_EC_MB_TIMEOUT_US	2000000
+
+#define BITLAND_EC_LIMIT_FLAGS		0x83C0
+#define BITLAND_EC_LIMIT_ACTIVE		BIT(3)
+#define BITLAND_EC_LIMIT_USER		BIT(6)
+#define BITLAND_EC_LIMIT_STOP		0x83A9
+#define BITLAND_EC_LIMIT_START		0x83AB
+
+#define BITLAND_EC_CHARGE_END_MIN	50
+#define BITLAND_EC_CHARGE_START_MIN	40
+#define BITLAND_EC_CHARGE_HYSTERESIS	5	/* as in the firmware's own presets */
+
+#define BITLAND_EC_RPM_MAX		4000
+
+static const u16 bitland_ec_fan_rpm[] = { 0x8830, 0x8832 };
+static const u16 bitland_ec_fan_override[] = { 0x883E, 0x883F };
+static const u16 bitland_ec_fan_duty[] = { 0x1805, 0x1804 };
+
+struct bitland_ec {
+	struct device *dev;
+	struct device *hwmon;
+	bool shutdown;		/* set under the hwmon lock; no more fan writes */
+	struct mutex mb_lock;	/* serializes the EC command mailbox */
+	struct acpi_battery_hook hook;
+};
+
+static int bitland_ec_read(u16 addr, u8 *val)
+{
+	const u8 wdata[] = { addr >> 8, addr & 0xff };
+
+	return ec_transaction(BITLAND_EC_CMD_RAM_READ, wdata, sizeof(wdata), val, 1);
+}
+
+static int bitland_ec_write(u16 addr, u8 val)
+{
+	const u8 wdata[] = { addr >> 8, addr & 0xff, val };
+
+	return ec_transaction(BITLAND_EC_CMD_RAM_WRITE, wdata, sizeof(wdata), NULL, 0);
+}
+
+static int bitland_ec_set_fan_override(int channel, u8 val)
+{
+	u16 addr = bitland_ec_fan_override[channel];
+	u8 back;
+	int ret;
+
+	ret = bitland_ec_write(addr, val);
+	if (ret)
+		return ret;
+
+	ret = bitland_ec_read(addr, &back);
+	if (ret)
+		return ret;
+
+	return back == val ? 0 : -EIO;
+}
+
+/* The EC updates the two bytes separately; re-read until the high byte is stable. */
+static int bitland_ec_read_rpm(int channel, long *val)
+{
+	u16 addr = bitland_ec_fan_rpm[channel];
+	unsigned int tries = 3;
+	u8 hi, lo, hi2;
+	int ret;
+
+	do {
+		ret = bitland_ec_read(addr, &hi);
+		if (ret)
+			return ret;
+		ret = bitland_ec_read(addr + 1, &lo);
+		if (ret)
+			return ret;
+		ret = bitland_ec_read(addr, &hi2);
+		if (ret)
+			return ret;
+	} while (hi != hi2 && --tries);
+
+	if (hi != hi2)
+		return -EIO;
+
+	*val = (hi2 << 8) | lo;
+	return 0;
+}
+
+/* Current PWM duty scaled to the hwmon 0-255 range. */
+static int bitland_ec_read_pwm(int channel, long *val)
+{
+	u8 duty, cycle;
+	int ret;
+
+	ret = bitland_ec_read(bitland_ec_fan_duty[channel], &duty);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_PWM_CYCLE, &cycle);
+	if (ret)
+		return ret;
+
+	*val = cycle ? min(255, duty * 255 / cycle) : 0;
+	return 0;
+}
+
+static umode_t bitland_ec_hwmon_is_visible(const void *drvdata,
+					   enum hwmon_sensor_types type,
+					   u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_fan:
+		return attr == hwmon_fan_input ? 0444 : 0;
+	case hwmon_pwm:
+		if (attr == hwmon_pwm_input)
+			return 0444;
+		if (attr == hwmon_pwm_enable)
+			return 0644;
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+static int bitland_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long *val)
+{
+	u8 override;
+	int ret;
+
+	switch (type) {
+	case hwmon_fan:
+		if (attr == hwmon_fan_input)
+			return bitland_ec_read_rpm(channel, val);
+		break;
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			return bitland_ec_read_pwm(channel, val);
+		case hwmon_pwm_enable:
+			/* Report the EC state: resume clears the override. */
+			ret = bitland_ec_read(bitland_ec_fan_override[channel], &override);
+			if (ret)
+				return ret;
+			*val = override ? BITLAND_EC_PWM_ENABLE_FULL : BITLAND_EC_PWM_ENABLE_AUTO;
+			return 0;
+		default:
+			break;
+		}
+		break;
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int bitland_ec_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+				  u32 attr, int channel, long val)
+{
+	struct bitland_ec *ec = dev_get_drvdata(dev);
+
+	if (type != hwmon_pwm || attr != hwmon_pwm_enable)
+		return -EOPNOTSUPP;
+
+	/* The hwmon core holds the hwmon lock, which shutdown also takes. */
+	if (ec->shutdown)
+		return -ESHUTDOWN;
+
+	switch (val) {
+	case BITLAND_EC_PWM_ENABLE_FULL:
+		return bitland_ec_set_fan_override(channel, BITLAND_EC_FAN_OVERRIDE_FULL);
+	case BITLAND_EC_PWM_ENABLE_AUTO:
+		return bitland_ec_set_fan_override(channel, BITLAND_EC_FAN_OVERRIDE_AUTO);
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct hwmon_ops bitland_ec_hwmon_ops = {
+	.is_visible = bitland_ec_hwmon_is_visible,
+	.read = bitland_ec_hwmon_read,
+	.write = bitland_ec_hwmon_write,
+};
+
+static const struct hwmon_channel_info *const bitland_ec_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(pwm,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
+	NULL
+};
+
+static const struct hwmon_chip_info bitland_ec_chip_info = {
+	.ops = &bitland_ec_hwmon_ops,
+	.info = bitland_ec_hwmon_info,
+};
+
+/* Run one EC mailbox command. Caller holds mb_lock. */
+static int bitland_ec_mb_command(struct bitland_ec *ec, u8 sub, u8 arg0, u8 arg1)
+{
+	int ret, err;
+	u8 val;
+
+	lockdep_assert_held(&ec->mb_lock);
+
+	ret = bitland_ec_read(BITLAND_EC_MB_GROUP, &val);
+	if (ret)
+		return ret;
+	if (val)
+		return -EBUSY;
+
+	/* The EC sets the status on completion; clear any earlier result. */
+	ret = bitland_ec_write(BITLAND_EC_MB_STATUS, 0);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_SUB, sub);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_ARG0, arg0);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_ARG1, arg1);
+	if (ret)
+		return ret;
+	/* Written last: the EC acts on a non-zero group. */
+	ret = bitland_ec_write(BITLAND_EC_MB_GROUP, BITLAND_EC_MB_GROUP_BATTERY);
+	if (ret)
+		return ret;
+
+	err = read_poll_timeout(bitland_ec_read, ret, ret || !val,
+				BITLAND_EC_MB_POLL_US, BITLAND_EC_MB_TIMEOUT_US,
+				true, BITLAND_EC_MB_GROUP, &val);
+	if (ret)
+		return ret;
+	if (err) {
+		dev_warn(ec->dev, "EC mailbox command %#x timed out\n", sub);
+		return err;
+	}
+
+	ret = bitland_ec_read(BITLAND_EC_MB_STATUS, &val);
+	if (ret)
+		return ret;
+
+	return val == BITLAND_EC_MB_STATUS_OK ? 0 : -EIO;
+}
+
+/* Without an active limit the battery charges to 100%, reported as 0/100. */
+static int bitland_ec_get_charge_limit(u8 *flags, int *start, int *end)
+{
+	u8 stop, resume;
+	int ret;
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, flags);
+	if (ret)
+		return ret;
+	if (!(*flags & BITLAND_EC_LIMIT_ACTIVE)) {
+		*start = 0;
+		*end = 100;
+		return 0;
+	}
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
+	if (ret)
+		return ret;
+
+	*start = resume;
+	*end = stop;
+	return 0;
+}
+
+/* Caller holds mb_lock and passes a validated pair. */
+static int bitland_ec_set_charge_limit(struct bitland_ec *ec, int start, int end)
+{
+	const u8 want = BITLAND_EC_LIMIT_ACTIVE | BITLAND_EC_LIMIT_USER;
+	u8 flags, stop, resume;
+	int ret;
+
+	ret = bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_SET_LIMIT, end, start);
+	if (ret)
+		return ret;
+
+	/* Confirm the EC stored the pair and enabled the limit. */
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
+	if (ret)
+		return ret;
+
+	if ((flags & want) != want || stop != end || resume != start)
+		return -EIO;
+
+	return 0;
+}
+
+/*
+ * Caller holds mb_lock. Only a user limit is cleared; conservation mode,
+ * when enabled, re-applies its own limit afterwards.
+ */
+static int bitland_ec_clear_charge_limit(struct bitland_ec *ec, u8 flags)
+{
+	int ret;
+
+	if (!(flags & BITLAND_EC_LIMIT_USER))
+		return 0;
+
+	ret = bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_CLEAR_LIMIT, 0, 0);
+	if (ret)
+		return ret;
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
+	if (ret)
+		return ret;
+
+	return flags & BITLAND_EC_LIMIT_USER ? -EIO : 0;
+}
+
+static const enum power_supply_property bitland_ec_battery_props[] = {
+	POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD,
+	POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD,
+};
+
+static int bitland_ec_battery_get(struct power_supply *psy,
+				  const struct power_supply_ext *ext,
+				  void *data, enum power_supply_property psp,
+				  union power_supply_propval *val)
+{
+	struct bitland_ec *ec = data;
+	int start, end, ret;
+	u8 flags;
+
+	guard(mutex)(&ec->mb_lock);
+
+	ret = bitland_ec_get_charge_limit(&flags, &start, &end);
+	if (ret)
+		return ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
+		val->intval = start;
+		return 0;
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
+		val->intval = end;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * The EC takes both thresholds at once, so the other one is kept. Values are
+ * rounded into what the EC supports: end 50-100, start 40 to end - 5. End 100
+ * removes the limit; while no limit is active, start alone changes nothing.
+ */
+static int bitland_ec_battery_set(struct power_supply *psy,
+				  const struct power_supply_ext *ext,
+				  void *data, enum power_supply_property psp,
+				  const union power_supply_propval *val)
+{
+	struct bitland_ec *ec = data;
+	int start, end, ret;
+	u8 flags;
+
+	if (val->intval < 0 || val->intval > 100)
+		return -EINVAL;
+
+	guard(mutex)(&ec->mb_lock);
+
+	ret = bitland_ec_get_charge_limit(&flags, &start, &end);
+	if (ret)
+		return ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
+		if (end == 100)
+			return 0;	/* no active limit: nothing to adjust */
+		start = val->intval;
+		break;
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
+		if (val->intval == 100)
+			return bitland_ec_clear_charge_limit(ec, flags);
+		end = max(val->intval, BITLAND_EC_CHARGE_END_MIN);
+		if (!start || start > end - BITLAND_EC_CHARGE_HYSTERESIS)
+			start = end - BITLAND_EC_CHARGE_HYSTERESIS;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	start = clamp(start, BITLAND_EC_CHARGE_START_MIN,
+		      end - BITLAND_EC_CHARGE_HYSTERESIS);
+
+	return bitland_ec_set_charge_limit(ec, start, end);
+}
+
+static int bitland_ec_battery_writeable(struct power_supply *psy,
+					const struct power_supply_ext *ext,
+					void *data, enum power_supply_property psp)
+{
+	return true;
+}
+
+static const struct power_supply_ext bitland_ec_battery_ext = {
+	.name = "bitland_ec",
+	.properties = bitland_ec_battery_props,
+	.num_properties = ARRAY_SIZE(bitland_ec_battery_props),
+	.get_property = bitland_ec_battery_get,
+	.set_property = bitland_ec_battery_set,
+	.property_is_writeable = bitland_ec_battery_writeable,
+};
+
+static int bitland_ec_battery_add(struct power_supply *battery,
+				  struct acpi_battery_hook *hook)
+{
+	struct bitland_ec *ec = container_of(hook, struct bitland_ec, hook);
+
+	return power_supply_register_extension(battery, &bitland_ec_battery_ext,
+					       ec->dev, ec);
+}
+
+static int bitland_ec_battery_remove(struct power_supply *battery,
+				     struct acpi_battery_hook *hook)
+{
+	power_supply_unregister_extension(battery, &bitland_ec_battery_ext);
+	return 0;
+}
+
+static void bitland_ec_fans_auto(struct device *dev)
+{
+	unsigned int ch;
+
+	for (ch = 0; ch < ARRAY_SIZE(bitland_ec_fan_override); ch++)
+		if (bitland_ec_set_fan_override(ch, BITLAND_EC_FAN_OVERRIDE_AUTO))
+			dev_warn(dev, "fan %u left at full speed\n", ch + 1);
+}
+
+static void bitland_ec_fans_auto_action(void *data)
+{
+	bitland_ec_fans_auto(data);
+}
+
+/* Read-only check that the EC answers and its fan state looks as expected. */
+static int __init bitland_ec_check(void)
+{
+	unsigned int ch;
+	long rpm;
+	u8 val;
+	int ret;
+
+	ret = bitland_ec_read(BITLAND_EC_PWM_CYCLE, &val);
+	if (ret)
+		return ret;
+	if (!val)
+		return -ENODEV;
+
+	for (ch = 0; ch < ARRAY_SIZE(bitland_ec_fan_rpm); ch++) {
+		ret = bitland_ec_read_rpm(ch, &rpm);
+		if (ret)
+			return ret;
+		if (rpm > BITLAND_EC_RPM_MAX)
+			return -ENODEV;
+	}
+
+	return 0;
+}
+
+static int __init bitland_ec_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device *hwmon;
+	struct bitland_ec *ec;
+	int ret;
+
+	ret = bitland_ec_check();
+	if (ret)
+		return dev_err_probe(dev, ret, "unexpected EC state\n");
+
+	ec = devm_kzalloc_obj(dev, *ec);
+	if (!ec)
+		return -ENOMEM;
+
+	ec->dev = dev;
+	ret = devm_mutex_init(dev, &ec->mb_lock);
+	if (ret)
+		return ret;
+
+	/* Registered first so it runs after the hwmon device is gone. */
+	ret = devm_add_action_or_reset(dev, bitland_ec_fans_auto_action, dev);
+	if (ret)
+		return ret;
+
+	hwmon = devm_hwmon_device_register_with_info(dev, "bitland_ec", ec,
+						     &bitland_ec_chip_info, NULL);
+	if (IS_ERR(hwmon))
+		return PTR_ERR(hwmon);
+	ec->hwmon = hwmon;
+	platform_set_drvdata(pdev, ec);
+
+	ec->hook.name = "bitland_ec";
+	ec->hook.add_battery = bitland_ec_battery_add;
+	ec->hook.remove_battery = bitland_ec_battery_remove;
+
+	return devm_battery_hook_register(dev, &ec->hook);
+}
+
+/* The firmware clears the overrides on S3; do it for every sleep state. */
+static int bitland_ec_suspend(struct device *dev)
+{
+	bitland_ec_fans_auto(dev);
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(bitland_ec_pm_ops, bitland_ec_suspend, NULL);
+
+/* Block further fan writes, then restore the EC curve, under the hwmon lock. */
+static void bitland_ec_shutdown(struct platform_device *pdev)
+{
+	struct bitland_ec *ec = platform_get_drvdata(pdev);
+
+	guard(hwmon_lock)(ec->hwmon);
+	ec->shutdown = true;
+	bitland_ec_fans_auto(&pdev->dev);
+}
+
+/*
+ * Only the firmware whose EC was analysed; GXCN50WW is the final release.
+ * The EC firmware ships inside the BIOS update and SMBIOS reports its
+ * release separately.
+ */
+static const struct dmi_system_id bitland_ec_dmi_table[] __initconst = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_FAMILY, "ThinkBook 16p G2 ACH"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "GXCN50WW"),
+			DMI_EXACT_MATCH(DMI_EC_FIRMWARE_RELEASE, "1.50"),
+		},
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(dmi, bitland_ec_dmi_table);
+
+static struct platform_driver bitland_ec_driver = {
+	.driver = {
+		.name = "bitland_ec",
+		.pm = pm_sleep_ptr(&bitland_ec_pm_ops),
+	},
+	.shutdown = bitland_ec_shutdown,
+};
+
+static struct platform_device *bitland_ec_pdev;
+
+static int __init bitland_ec_init(void)
+{
+	if (!dmi_check_system(bitland_ec_dmi_table))
+		return -ENODEV;
+
+	bitland_ec_pdev = platform_create_bundle(&bitland_ec_driver, bitland_ec_probe,
+						 NULL, 0, NULL, 0);
+
+	return PTR_ERR_OR_ZERO(bitland_ec_pdev);
+}
+module_init(bitland_ec_init);
+
+static void __exit bitland_ec_exit(void)
+{
+	platform_device_unregister(bitland_ec_pdev);
+	platform_driver_unregister(&bitland_ec_driver);
+}
+module_exit(bitland_ec_exit);
+
+MODULE_AUTHOR("Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>");
+MODULE_DESCRIPTION("Bitland EC driver for the Lenovo ThinkBook 16p Gen 2");
+MODULE_LICENSE("GPL");
-- 
2.56.1

