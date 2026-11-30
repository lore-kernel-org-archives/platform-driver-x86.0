Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036755;
	b=GDlUzrXPTXM9ol7fmm2apoco6+es5zxGudA6lDfm1TKDRQFBITlOJTwfJuqp8wjRU/SK
	 /RcuQtpnS4CtZgcd2n+myLU05nx2+S9k8UyOHxFk2o7uPMPqjezlcRw/bJEdwIxw+RMWr
	 zwf3WbvbmBt2K1c3a1bsLjj+6genXFGWPDYV5gXfSM6o/yHboSu4AnX7Lu+ZOlANw6bRB
	 zzgNU278T8y/B7be9ccsIaw72wB/+KPvJzXEvxsT2huv5pIeD4dUPiAW34WOHy6I/3ydy
	 bT7y1D5UskeooHuDi4FZv9bSrILQqlfeeT1AM6X7CIwCS/OVSeA3ORcphJZjmvQ5OMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
	b=MOsunic8EPtrkWcpTzTwrGjjRChXxiTG58w9z69BXzGw6HLlRDWR7/ZrW4PYcHy5yDQn
	 DNF49YwnT0qtFpJAibWUI/XC0cuxfKRHjvs8pPobIBrsswg7zZjMy9xOGy73wHREAM07e
	 QbLXQaksnOMz5ypzQw5AlTPUKCeBFIFBLwS5nS7uKl0gyQ8/DBpDveJp5C6xN2VUk7x1m
	 Izeqrj2rTP8+cualx6D2OLU3IXbpttXPx0yafFF4ashLDRG+Y0p9Rpv868T5Lz7KPYxR7
	 Zm+vGR4FxnSCP7SMQSpcrfJDRPfm09phMaoA7pwZhjx4leXRntMz7j2GQT7oZI1Tn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNrdgUzr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E08606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 11:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E08606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNrdgUzr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso73540015e9.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 03:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036753; x=1796641553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
        b=gNrdgUzrTPyrVnP4O4Ey6AhPiBbbCdqQ2Uv8GbfP0s45cXgK+yFDmZMzRnZa9LBijX
         fZ7bv8CTWTRqXjki+ug1bflbPiL+Qx4NLhykteSpFP94GYztEaJ8qw/8Zbpu74DlzIpo
         pNjhMoKtGsqTD+eRE1i1zuanUxGnKINZWkmCnAfHwvxiYQlyAf6YYWqyizU5nZ+p8GPg
         dLZGBL2TYxhyAbZITlSOJoBcoQUkH5GYkCvSphgYPGHxHucV90j+52ln6QQJMC0mSarV
         O0i0P3O3Rf+bDCgbEc7TR9n8nIQd1hj0YNvgvaoEt+deJtJk2sXlqM3mCSy3x2JeeOHE
         BUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036753; x=1796641553;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
        b=NINFDHGUJ/OAIg7+bxzD4JprX3sQL5cjhHZ7CUutOEagMw/gqZSGZNcS4fPIX0JTfP
         DLeGflC4lHPpTLmsP53cZ+jkMjSuzRfqWe1YE0IdN1/r6AYTvRU07rtRpyLrz993D9hQ
         UL4VF3lFxgoC/nRATyLvv90VYFJIFk05ZLgyLMrIuxvJLfBKX8eNAzWcLp2Ngo8JbLXJ
         93IdNsf6fPKc5LdqugUoHHJcjEoisN64Cp6sg8hmh0EDOcQ6IZjccsNNRDU39PVfhOoV
         dd1cwnUdjefRQ1oVFLGgI7BlFvAxB1btR731rG+fNVmoHNeBbWSwWX1aDCzjMCmiBoAf
         o11A==
X-Gm-Message-State: APuU4Z+b9bA0Z1r/R9+2Pzi7qj59/mnyaIv5s+gehbTk5iSaHLbna4zd
	ny/5gBwUbFwUgGcWpSYjz53qOQTFgcAxlArOKpcHN+OX8NUzQ/Dqc4WacneDV0QaKg==
X-Gm-Gg: AZFdTZdcgatGeDiIwROOHvaY6wFEHyqzOa5oSk3RikUjXfGkdkPVIIwJfcRtKhIInNJ
	6O45XPkpXpmX2hDcPwIJhYLfA5lfSdH6cv2H7hp7Uiwpa+I3iph40vtULQa5vAkF86v51xwJ0NW
	6R1WK2lMo4oMx4DUZjv/11qQvTr7pfe5VdydDsk2pxzyqRXgONhddlLvcYmDJsFcFJioBCgMx5s
	mRKQKiVAx9rFhrrVS+wqVblpNkfAANKnao4IpxOL1HkaMk1d/70Cy6O6Vw4AWcgYUI3DkJM22RY
	LEbd0ce0Jj4mEbkZDDNOYOvExqL1/aaqWfsR0DF0IsImsFmhzA/c5MsSqA1GrnocS7LEWrQVwws
	CMIuw/Kbv9uzXdGNR/mGizdgnYGlfjeZ394fXASxIhWrE85xL5vIjuXQgwi9yrJxJcv6Vl0ikKP
	hD3ZmBYHgy+6mozXP4vp/8bNdP7ww5cyStHVJTwSjmJeO5OdD0Z/1hI1qx0nD6Oa93hdLtdHGfk
	yUv5Hd53A0ghCE/6EAl3ubckU6jFisF6mJ7uH/lIX+yX+fVPZ9i3ReYbdFsFZwGu2tu7InHsPri
	4YXc9SZAyLfqrZU5h56bu9dOAZgGfSWj8U+4V4D625/TYZC4l186wbFqPQH/ZvApHcuhNg==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id 5b1f17b1804b1-4bb88826c1fmr637577935e9.32.1796036753433;
        Mon, 30 Nov 2026 03:05:53 -0800 (PST)
Received: from otos.tail123bf0.ts.net ([2a00:11b1:10e0:eaa9:1d8b:b513:4246:d7c8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm468535695e9.3.2026.11.30.03.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:05:53 -0800 (PST)
From: =?UTF-8?q?Oto=20Sk=C3=BDpala?= <otoskypala0@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: wireless-hotkey: Re-enable HP 14s radios on resume
Date: Mon, 30 Nov 2026 12:05:41 +0100
Message-ID: <20261130110542.808136-1-otoskypala0@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On the HP Laptop 14s-dq1xxx (board 86C8, BIOS F.42, Intel AX201), Wi-Fi is
hard-blocked and Bluetooth drops off USB after every resume from S3:

  iwlwifi 0000:00:14.3: RF_KILL bit toggled to disable radio.
  iwlwifi 0000:00:14.3: reporting RF_KILL (radio disabled)
  usb 1-10: USB disconnect, device number 124

The radios are enabled by two GPIOs, which the DSDT sets in the _STA method
of the HPQ6001 device. Linux does not evaluate _STA again on resume, and
both GPIOs read 0 after S3. The firmware saves the GPIOs before S3 and
restores them in _WAK only if OSYS < 0x07DC, i.e. for OSes older than
Windows 8.

Evaluate _STA again in the resume callback on this board. Other machines
are not changed, as the other HPQ6001 devices' _STA may behave differently.

Tested on the HP Laptop 14s-dq1xxx with this driver built as a module for
Ubuntu's 7.0.0-43 kernel, with Secure Boot. With the stock driver, both
GPIOs are 0 and Wi-Fi is hard-blocked after resume. With this patch, both
are 1, Wi-Fi is not blocked and Bluetooth stays on the bus (2 of 2
resumes). Not tested on a mainline kernel.

An AI assistant (Claude Code, Claude Opus 5.5) analysed the ACPI tables and
logs, and wrote the patch, the test script and this changelog.

Signed-off-by: Oto Skýpala <otoskypala0@gmail.com>
---
 drivers/platform/x86/wireless-hotkey.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/wireless-hotkey.c b/drivers/platform/x86/wireless-hotkey.c
index cbe92c967..d64bd9d36 100644
--- a/drivers/platform/x86/wireless-hotkey.c
+++ b/drivers/platform/x86/wireless-hotkey.c
@@ -9,6 +9,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
+#include <linux/dmi.h>
 #include <linux/input.h>
 #include <linux/leds.h>
 #include <linux/platform_device.h>
@@ -176,10 +177,31 @@ static void wl_remove(struct platform_device *pdev)
 	wireless_input_destroy(&pdev->dev);
 }
 
-/* The firmware does not keep the LED state across suspend. */
+/*
+ * On these models _STA also sets the GPIOs that enable the Wi-Fi and Bluetooth
+ * radios. They are off after S3 and the firmware's _WAK only restores them for
+ * OSes older than Windows 8, so _STA has to be evaluated again on resume.
+ */
+static const struct dmi_system_id wl_sta_on_resume[] = {
+	{
+		/* HP Laptop 14s-dq1xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "86C8"),
+		},
+	},
+	{ }
+};
+
+/* The firmware does not keep the LED and radio state across suspend. */
 static int wl_resume(struct device *dev)
 {
 	struct wl_button *button = dev_get_drvdata(dev);
+	unsigned long long sta;
+
+	if (dmi_check_system(wl_sta_on_resume) &&
+	    ACPI_FAILURE(acpi_evaluate_integer(button->handle, "_STA", NULL, &sta)))
+		dev_warn(dev, "Failed to re-enable the radios\n");
 
 	if (button->has_led)
 		wireless_led_set(&button->led, button->led.brightness);
-- 
2.53.0

