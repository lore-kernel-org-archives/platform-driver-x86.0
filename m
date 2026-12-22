Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935188;
	b=OcOISkdFniMMIV2GBTFnH9o91FqraMRfILyruphOMIkCTKscSw8MpGKlKAAV7MCDRKnc
	 H+D92Vc6g+ZaBUuot3jVqhfmvNmt7ArBbxlBQDVVEmI59W7CxFMl+RSVLJ7ERowOrShEF
	 G0pcMvBaPLv5VJmnQQ1UDjtZvv5cO9+ccZDgEfhljjiu0hDAzLtH8ttGFD3ECIval/wcL
	 nFJFupZMp8037n6diQMkQ89IPuagQu2MPX+rspCC8VPeBCojSQxY/3IkwX6GFVHUN5avS
	 KTdnB31QXdGmLqhF4QTXoez8DVigiHkPuzBOnoGwiyR0xCsy6mbm21+A8Zkb9BZpxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
	b=OkGQHyIDSem0aysDB3LWPrLhMrt/piNXmnIT9kSmFJGb8M6pbq9wrRMXdEIdqvQl9lFk
	 17I2CPNTkDvGiSRO0JDr/75DRo1PAPhkaGHJK5Y8XvU2vIb8WSAyJPoC1hw1diHtnXEWg
	 IgqtV4Wt0K28/a1RXBKvd2iic9ROf4pA/h9fx4PyvmUdTzkppvdEBejX/L590/KmFtXWK
	 EFDIi6+QX/LyWH3ONhhj+UwMoKqFn5dMfybuTKTbbYuE36fhLouRbr2FPq6liYy/COASf
	 9pFq7UCB2EgWgh+FRWCk+4EKlUcAm/l6qqkk2u0PGe851YIKEL5O2nOpADOMaG/8CCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21AA606A334
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 10:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21AA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso390195a12.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 02:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935187; x=1798539987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=UoO8HqVWXeNFKf5UDLnghVvqMSUKFCuSfyfi020gVRTXIU+AscFrfQJYj3vAbg5wFW
         gWJIPnKf8HEiq/uNI/II/rLBiNceFFDfcdz19OPnpbERWk3VE5awoI8OAqVwd1cWwQRc
         Fq6SW2hG7yuV8YkqWJMw/1SwlQmAIVz1NK9/E59629NosyGcDl3Nne8TMpa6so2rjrYv
         kCGaA2JMo6Eb9SxYoYwDXfgsrq8GSmfyuIL9nINT0bQiBzQc5V6HrRGx9y55ghf/OR69
         qfQ+MkRo5KbqIun9hUWueHUctL3peDFeoYDL8Isrq6DPvTCo72QcM/5PSHVTbZGGf1ZK
         4ejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935187; x=1798539987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=IyKHN3fqwqrt2KWxjbXjEtlkod+HdW64nUWGmP7vtrpaJAhqD7pmD+4HaOCesQYDvJ
         ETjs01A1rrONWxKx+z9NyaZH8hZ/eJgI2+2odozc3vMQrFIG0nZr+crGKMyBo+BF40ej
         Kf+DJRhZhBx4YnUohIwi+cmG1j0KwyXXZYGCD7n47Ta5kRcX6+Z4QSekqMY5tT/tBv1V
         1kqKx6q9RiU3cqXuFCeGYs8T66K47ZUe6yxEU+RLWQORRJa/NLD4omQ8Qveh6eED53jm
         6jLufiX9y5anVWdcfeBbtcWfGebupOfOBx+T1Ifki9S54vOJg1P5hx/C61385ixXlECT
         n3Ag==
X-Forwarded-Encrypted: i=1; AL+hErEJGYfGPLJXOZ5gJIp4d28b8kmU7EZEw3Tdqx1JFJ5cr88EzyUiXFxWibqsNB6jYOYQ/ct7rMdVtEMATVPlCyAarE73@vger.kernel.org
X-Gm-Message-State: AB4q+uEzCrkjDyOL6pcaWPUIKiw+rTcp9ZR5m80FLOULt4dczcSgCzho
	BIBaT7vZq66r/fgbqiBFtzROF9TzghGsVhmiO/afgg+t/S1+X6Bl890=
X-Gm-Gg: AZFdTZezQCxVxRtOIbSkPwfLh8Yo45R/e3QlzrjWHIXhWDb3n/VpY3wipJe/Sf72Rx/
	EfdIBvWfiN2jLLol5ArgZBOEx1pycZ+Gow8GaPJ5t06rOa2cmP+aMNdcxqo4OihXELKYp42CboD
	OyHE2NL3D2HUXcNR+5Wl2AOW31LEHoUDt+OY4rJIpIYdRhDrXGqfNjaDd4uvziYG0jnVyDmb2vJ
	RIgz5S3u09j8MHDwfDKPnNIlFWqIbOaRUwSOLanUmOlpMaoZgmyDRBN3q9dlRbXj5HJh1tSZFnj
	1Y/jOn5zv63/gVvueA+Q7dYLnWnMiFKWQcruw2Yn9e/Iu0mD5ccrTexY7aB59MyaiKyTefFuqNg
	vA1wRRo0qceigVE7FROWL6pQmP17dbE1SsZq9oHLvDnBq9mBOZdF95MfnL+dCeRi+rEaA/FP7SY
	8OXgEBQHkwnz18tl0YG70WwNPZ5IAydB/tO4s+K00w2ElpdIfKz9Wm82Hm1Qq79+jRm7LWQSS1/
	hFjMcsYGTrDc4wx+rQZjR12Ninx3C8PtiRHn2TAHRQH8oyVyiY/1Gwp6UsvoZNwpR68sksr8XBr
	V+NB2Bzg53Y6tq4kdkCav501Wc1w4s7nFvsHF2elLZiH6QMqATTWYaW+y0UDNWW9dD4V6C+tMWv
	PYZbVTbkDzFXzPxemSoTvUHbu0I45EGLN
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr1358991a91.60.1797935187105;
        Tue, 22 Dec 2026 02:26:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm14927042a91.12.2026.12.22.02.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:26:26 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: Unregister platform hub device on remove
Date: Tue, 22 Dec 2026 18:26:21 +0800
Message-ID: <rc-900-20261201-vc-479-3e62a7b3ea7c@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On DT systems, ssam_serial_hub_probe() registers the
"surface_aggregator_platform_hub" platform device but does not keep a
pointer to it, and neither ssam_serial_hub_remove() nor the module exit
path unregisters it. The device stays registered after the serdev is
unbound, so when root rebinds the serdev or reloads the module, the next
probe fails to register the same device name with -EEXIST, and the
driver cannot bind again until reboot.

Keep the pointer in a static variable, as only one controller can be set
up at a time, and unregister the hub device in ssam_serial_hub_remove().

Fixes: b27622f13172 ("platform/surface: Add OF support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ACPI=y, CONFIG_OF=y, CONFIG_SERIAL_DEV_BUS=y, CONFIG_SURFACE_AGGREGATOR=y (object only, no new warnings).
Not runtime-tested.
Trigger: on a DT-booted Surface, root unbinds and rebinds the surface_serial_hub serdev or reloads surface_aggregator.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/surface/aggregator/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/surface/aggregator/core.c b/drivers/platform/surface/aggregator/core.c
index 43d5988fb964..69b516312e25 100644
--- a/drivers/platform/surface/aggregator/core.c
+++ b/drivers/platform/surface/aggregator/core.c
@@ -634,6 +634,9 @@ static const struct acpi_gpio_mapping ssam_acpi_gpios[] = {
 	{ },
 };
 
+/* Platform hub device registered by probe on DT systems. */
+static struct platform_device *ssam_platform_hub_pdev;
+
 static int ssam_serial_hub_probe(struct serdev_device *serdev)
 {
 	struct device *dev = &serdev->dev;
@@ -749,6 +752,8 @@ static int ssam_serial_hub_probe(struct serdev_device *serdev)
 		if (IS_ERR(ph_pdev))
 			return dev_err_probe(dev, PTR_ERR(ph_pdev),
 					     "Failed to register the platform hub driver\n");
+
+		ssam_platform_hub_pdev = ph_pdev;
 	}
 
 	if (ssh)
@@ -778,6 +783,10 @@ static void ssam_serial_hub_remove(struct serdev_device *serdev)
 	struct ssam_controller *ctrl = serdev_device_get_drvdata(serdev);
 	int status;
 
+	/* Remove the platform hub device registered by probe on DT systems. */
+	platform_device_unregister(ssam_platform_hub_pdev);
+	ssam_platform_hub_pdev = NULL;
+
 	/* Clear static reference so that no one else can get a new one. */
 	ssam_clear_controller();
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
