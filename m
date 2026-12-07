Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664786;
	b=007OLUgccIEATHGUPvhSUMmYnOPmR1MJj0gaBzUdMplVwytxZG/ugWtew08NrwI2AxEW
	 hxf+AOkp0KQpS8HzFBk197/oOlFe630FfY0a3/FRH5t6E1MXOFx8zEBnVXbj8ubJns7zM
	 W5jmw9dIAff9mQ+Zrc2JlS15EcIvYJwQPrP5XH6PCgFGXkGHdjkOPNqE3dx67EPZHJoXO
	 QAVEUirH3WOzAiBCo0h1CBlTAU0ic3O81LcUXIeaI9bCnJ0NtR2h8lb9U396lh34OKrTz
	 K6n8kAZN82ipqWHNddNxnVeEqomq+rgWPJYMTZ0bShFxGt0YG4bYdpLzi2uW5kBzFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=xZH9yGqEyc7W3pU3JuvKg/tlRcASVY2ly60n11KR624=;
	b=oz1ZDfcylceHdCVYjpZPQKXwhcnpcUDYYK/Dh45NpfxRipTK91NYDepTofLe/2SX2wnh
	 jJmqx+mVk+eq4TudTAPAIyklirCJZ5B0zJ1/WXR3inl1N19Vz0FZzmNUGN0QpxpdnvEax
	 RGZqgaB4Gvr7oqM6F571wnWH/1KQJFL2YdNpJSjCLOrXPJfhCAVliAh2cUf941jJLOBWQ
	 Lg+f2PCeWsol0NnPeu7TeX/15QwlX9f6IOK/EhyrktvfkCLaeaWRY7n3jPfTFyMK8ij31
	 t6qkKwXr1nsjXoO5/LZb1Zdcjd16h3ynS/tmSkBmlFvqbjqueAEu7vRwjoB5VGQAx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nRh3mPh9;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0BF606A32F
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 17:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nRh3mPh9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so36318255e9.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 09:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796664784; x=1797269584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZH9yGqEyc7W3pU3JuvKg/tlRcASVY2ly60n11KR624=;
        b=nRh3mPh9MB31x5tboBEGY/Bo/hrhbV+QWY16WwZbX8OntcQE3TTpaD4jIDKuVxYTaH
         pl8Iw94LPIObD/HM3RpZh6Y0pWn445jGFODRuO6UXE6jJKGEpLCZb28UxdU+tjn4BL5a
         Xr7gEson0VIk/FgRm70OEAPY/aThUo2s6SpMJsa+P0OAsXMR+Gfmv4VRd2riMlzNf3fe
         tvSN6UVE57FT/Mf5c4qWoCnxl0PBNJ+q3/KOBmhAAjcuyykGFLLNiSI+MaX4Sc39qLh+
         IEqXK49O7PQXN4SlbVVdWHCr/4kO8pexVFvX9q6PC3AwYpB2leDr2UdO6W8xQecBcP3p
         Q54Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664784; x=1797269584;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xZH9yGqEyc7W3pU3JuvKg/tlRcASVY2ly60n11KR624=;
        b=xcDS3qR0K/n8ijtrEsr5poZ6LF8ME07El0B2TRm2nQPzlfB+DgstXbPFZCSZkJroz3
         13aU6Wpe0HU6g/t8KeMbhfMhkjHmHuJkcfKxPo3fUosJun0uiIwgfGeUT1pIg18Gx8ez
         9nJDJD/k79vl/SDbo74nRzsIlmERbXgevhd2AoDo4UjVP+VoGgBttC9Juw+6ekyst5Jr
         e7j/ozvgSJ2kN7lvgEhr9shB8m6Z7MvaORkWH4TLmFg4hs3CArs+zvUGVOLHMvA95/J2
         zCx5C8TraE28vJWKHcDuHyIQAN48qBOFI8Njarw082D7KQpwzfHH1IrA51PKtKeLrhD2
         fCPA==
X-Gm-Message-State: APuU4Z8pl7+K+Lk0WW1OxwRsLLtKAqjFrymWyapjSBtM3IIeAWu09cuv
	yrzR5Civ+mjlDOI/wmiduqia/BGZnd1/Vi29+72J30v2+jt1yL9SI7hkGuq47KNUgGU=
X-Gm-Gg: AZFdTZcbBCbLYBtuMzgLA9J4aNSTQ0dhF5uNGo3jKXvVVW53M0e/qECXSPOf2mMj8Qi
	Hz4pOVYpHzte5c3xmCnX42vvWmOjo/yOul3+3AN0usJoeBhJxDVTHw8MnrZk3DXkBQWTVKNUzw6
	SU/YRyjZxts1vCF2JHRkxgjQk4XEJhqReQ7ReYcjEDTiEGhyS2LkZ9Rk4OtIH7a+X8JwikBX1i4
	pmxPsxCn1LTQMzGu4FpD43vqS82NNcdTXNISJJWSEPFxx+MC/kkNbhRPewgKQSmUk/aJFMMeuDa
	uKHUohCLPXBuxyHexjSjTAjf9VlG+r6IQU55M5LAMOk8ngUxmhvUYA7C0m2XdmrNMtirCr2UUHE
	1/BmCrQ79v3JcCm7F6qkT/yU10d4YsGK+4W3kEcduKYmgvjeBD96qXygx3GnxZcXUXnAIWaap34
	/7qt4ZxwN8AsZpUDE5CC5sXdHya9uNWuSWZYQ0A+sZoCluOokwT1LH9mYhl76H8H4ObxnodCykn
	6ZOgrXvakFYBWUMgZmc3UEydJA5xmMLb6/DIdfmonRYs4fcGdIpaCrYB3PRymQNmfP+AXRWdkSw
	0nEAKCK4cHsEUEn3DeZrW79Ga0VOBfIIPok41g8g9Ch8NQF1/iduXgS43MF6JNQSEDziqSx7Mvh
	HHA==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bbeb850fa7mr227220795e9.6.1796664784233;
        Mon, 07 Dec 2026 09:33:04 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06c30220sm3469545e9.7.2026.12.07.09.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:33:03 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Hans de Goede <hansg@kernel.org>,
	=?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: dell-smo8800: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 18:32:55 +0100
Message-ID: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=DyG56GrH5ll+MnzRN27B80/00q5BB0UbBeNofDUhTLM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFu3I+j89LxJxfclNUWqyiqPCv7Sg6EgXCTA22 XjMFfCCJ2iJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbtyAAKCRCPgPtYfRL+ TkASCACqlT1XcqG9FWqrDb/663JLEly4HRj9p3y0+B0XdXf0Gkiq9cYiFHl3RkF+y1S6ozpfSfQ n7A4tXJW5lcJTBLEBmdugj8mc6U89ocUxcy17XnCEpipS/dcibukbb55OgLq4qf0pjlnItcWCGK CdsQlT1mQ+pC5yzA8kb14KwNGmpQygm6Y22EpfZJG1WLE7pO/w2b/A8Bqz89S8t0jyQO3F3L5/k xH+TcFPhjP9gjxeCd7vx87QvbbwijowCUf+lRrX/xAnGeP4IcMv1DSuahWWv63NnX5QOFi7Hxv9 DtzqIzl/fiSSOnbb2ktsSYocdvH7HpsrgQoMpnmjBsxBCwNE
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

The consumers of drivers/platform/x86/dell/dell-smo8800-ids.h only need
two of the various *_device_id struct provided by
<linux/mod_devicetable.h>:

	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" $(git grep -l dell-smo8800-ids.h) driver=
s/platform/x86/dell/dell-smo8800-ids.h | sort -u
	drivers/platform/x86/dell/dell-lis3lv02d.c:dmi_system_id
	drivers/platform/x86/dell/dell-smo8800-ids.h:acpi_device_id

The first file also includes <linux/dmi.h>, so it's enough to replace
<linux/mod_devicetable.h> by <linux/device-id/acpi.h>.

This changes brins us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
 drivers/platform/x86/dell/dell-smo8800-ids.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/dell/dell-smo8800-ids.h b/drivers/platfor=
m/x86/dell/dell-smo8800-ids.h
index ec58e229ba7a..b09f856b45c3 100644
--- a/drivers/platform/x86/dell/dell-smo8800-ids.h
+++ b/drivers/platform/x86/dell/dell-smo8800-ids.h
@@ -8,7 +8,7 @@
 #ifndef _DELL_SMO8800_IDS_H_
 #define _DELL_SMO8800_IDS_H_
=20
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/acpi.h>
 #include <linux/module.h>
=20
 static const struct acpi_device_id smo8800_ids[] =3D {

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
--=20
2.56.0.rc1

