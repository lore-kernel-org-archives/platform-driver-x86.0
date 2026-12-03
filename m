Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300050;
	b=wTljks66zdZS5P8hLVtNQOEEPt9w5CzJQBhX7SdfcJ156ugGf93ktK6qnlB3NT3mKpCC
	 E5CuLRXHujoD6ZjNhQVhNAL5yz1CkIR1V06cJOnIRrDsvgGalxEK02lVGm6JSGWIuIFB6
	 Ohz920YAUt++uhG7DUjd/yIEDi+1Gac6Kav7DZtU01wShzuc2m9YFwKBUUBK3pzKShtAQ
	 v70ZG0vcN+cxts0ghZn13QWI5CCdBiKgDqsdo5d07/+p4UuUjw4MMagU7ud9D32UNvMwP
	 3OrqyNlvYYPpbc3UpI6AkeN4Ivr0/coumTD08iJSwHcvNeBkJ0NXxjgD8H4kRkNKinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
	b=SufkMkihVYwHJYFdkbgW4nyknspPfa+gCs8Vq8zyD6XZP7DzUrA/tnAJHQPHK/03zU+M
	 UiQ7T2Wf4fIQJ2rKxcANjkt1/H+IhIeVmfr7R0hcL0c5Q8VywSPUTlTPEXrGVIrKODNf4
	 s3Bj6IZ3EU0xZv1XS2YvaZTldd0tbjDkhrYV1AbrJT1I0UxWpSw88Yb7e/L0+MR3g2SGi
	 2ry/gvwjgbArvI59N6WZSqzoPs4Zr/EpYWPzKIJSRHep07bcZvM12e8iVCKL38PsTsBJU
	 rWLKNu1/ofQK6P7H5f1WaK6DYkJJFyNWbh800hKBAjqPK5G7KOufN9bPizGI5sWNImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7susgoQ;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7029A606BEA6
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 12:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7029A606BEA6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7susgoQ
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so2715256c88.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 04:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300047; x=1796904847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
        b=H7susgoQxxsoK+5r08RW8eT0cONaSD9zT3GjACwARD38rwF5eRV+l//tW9DSpx+Wxu
         9PU7HavplADoBCToh6j0ZOnuFcmp3WJxhAQzWzZAhpD22cCnDkR/44d2oaECot5PTe0k
         f6aUCpdoPP8SSSDpvFi314VGk+fL1CH/oZE1l0NNHYyNTLrEqLm4dkCAluCb4sRTef11
         cVIO8GPTZ+mr7ELSGl9NzCUsPllP9alWczmjlu2D8QWV4/hqM/0EYhY5OfTkKDSme1IW
         q6XJ1PMCIo0XpO4iabd9LyZ8f3/omZKgGHqEomey0bOu2m912F6w6Cit33L6twepxqzf
         hHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300047; x=1796904847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xfd9Gr1joJd0xe37dIhalAr/HWlJM3IFC96zY2Afx0c=;
        b=g2+KX4SEnvOzD4utowFdoZcg368lg3ycSRmLfBphtwdqlj9ftjUe+iu1VsxOIKwFoF
         0zNgwQ4NraLWLqQH0Xwu9utXXm+mxng0IChyN1/xFXWvhaKdgqRkblNOi5axd23Ik4jj
         OzuowB1i+3I7tNUQyVvJszDFQpLA2Y1ACxeZxWat0sX/I8duMU8LccG2qvPtAreTlbl1
         MfpdReQzgt3lHmvCk7fMWQJRmlsC2XR1rw4/tK3d4mmawAbhvlzxz5AGwWjZf/7fIODc
         hAnjmPUUZQhVyjhnQI/9ntVT+jym6K8dxp8qjD6nyF2jbd065+h1XERJ/1kIba8CEoKR
         5gQg==
X-Gm-Message-State: APuU4Z81ifWi1zL3GHnbznpk/yFJRVeibSfg2XuJsAsqF7TgqUIozUqO
	ghpR+B9Uz7DUynzh73q0KmAUyXbu/c7wng6NMcZevolfquD7bcp6NPFn
X-Gm-Gg: AZFdTZfiKTkWL3gVkeDBfvNmKOOMlLMayApTo7b/L3iDrJJWGoctZhesv1RXvEE/DIr
	OJtPAmjjPsCoh4H50peRZDOZJ9kFxrJp6mpoxAhkxll76YxrP2EJasiCplA4kZ7OQxxO/diJrjt
	zI7jeEfzkWQXt/1YADFuH75+gtl3SKaxi87foVOgzGQOYZaosMtqOBFIRIA/QDw1HWrIpJVLJzJ
	qSPwtlCSE6de9MhN2BAUWqJvbuvZhKpJsp71W3rgprGYuChS6TAWd1QHNsVRircdNX9NqxJe7QP
	Jv+VStho/SXeDEhqBPFeYuKNxcFjAMIeFeTSCVtz3d41txPA0s/gCO+m2GQwZIlTO60JPabspKN
	sdKEpGwNnwKq1WAO8ukdeviFuH6CaRFepAQQRxO+a6fNOukF8hQ/mQPSxE+JGk06FhOyAVPr9W6
	dv8j21IkVA3j9My/DtTXG5HC2t7ZV28wteLPCP8cSoXMfzLjcFrN0ptq7kBBdCJuLLw6hT+W/ne
	YqQbBhgEr2RpsATrcttmd/1ysWyT4b5Z4bvFSDpSXRCihwBqjpMxAPH7OBHh5xpgDjcK7Axi6Cy
	+lP9AQoJYcs6fC7LOfynruUjWnDd+w==
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr35845528c88.13.1796300046484;
        Thu, 03 Dec 2026 04:14:06 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:14:06 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v6 5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
Date: Thu,  3 Dec 2026 20:07:03 +0800
Message-ID: <20261203120704.41431-6-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

MLCG bit 20 indicates whether the EC supports the auto mode of the
keyboard backlight (0 = manual levels only, 1 = auto mode available), as
defined by the firmware.

Record it in tp_features.kbdlight_auto, for use when registering the
auto-mode trigger in a subsequent change.

Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 764b1efa6..8f73f87e9 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -363,6 +363,7 @@ static struct {
 		TP_HOTKEY_TABLET_USES_GMMS,
 	} hotkey_tablet;
 	u32 kbdlight:1;
+	u32 kbdlight_auto:1;
 	u32 light:1;
 	u32 light_status:1;
 	u32 bright_acpimode:1;
@@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
+/* MLCG bit that indicates whether the EC supports the auto mode */
+#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT BIT(20)
+
 /*
  * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
  * tracking compares EC levels; the auto mode is translated to a
@@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
 	}
 
 	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
+
+	tp_features.kbdlight_auto = !!(status & TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT);
+
 	/*
 	 * Guessed test for keyboard backlight:
 	 *
-- 
2.56.1

