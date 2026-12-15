Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342504;
	b=gwyuUKoXjhl/U+SHfJZkRw75mFWJt1qmQrJUsL/i8s+B1Vy3IpPVruyAJkCxblFyRPSe
	 41nbRKOuhTnE835AlAf8Wb0L0MZR9DjKtKEtqYVRfsxvXSysvPNEm+JsWZWBoGfw0FxEf
	 ma2s72I1IZ7i+cRsfOKKuRUV5ITvp+QWu1OE9LDVjrWaH0lEDjI/G186SHnYY/KyeWcyI
	 QSIpVjjaIaQRKIIIPHqe50IvDmOTcryBq+kL6XGVYd/VFytXWcLU2bGZ/v3f+J4/KamYj
	 OlPnxdzIlRAEQbT7D6PLSLxRSQzRormQVaOCgBEc1g/JZyicJQ34/cZQaJxW2j5Jj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
	b=HWX1LEFlXDay7369bRBhRGIkBb7wzSswnEBnaKd3hUoE0OClHokkKcUj7Jcp8u/5Nqs7
	 boPsFlSz+WNzIosiiQypvwyYDBSQ5Egx2QMIWUXaGc9oQr6RR60B4Ve3OzLB8YnaRZ3kX
	 fsH4E2hFp21rCikSsJ9sSsHV7HbS4WB5tUbVhaKVD+enhnDDMWcO4PZ4E+odKTUWWxUSe
	 +HfquhKx0sp+XFsvnc+GR4wZPhEO8UIVqWQPdzouYVyNN0ENq7Ssi1ZpdvQbyLdI0qgcy
	 CMxeLuWSz7NH0x1+o46CMBtFnWo2dqOfYS92Q2jUDdPP6Pz8Gf2kkPrkONxmVtVLUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC0h0anc;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8DD606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 13:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC0h0anc
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so429000a91.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 05:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342503; x=1797947303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
        b=UC0h0anc2QW2+Z+Z9iFM0F6BpiuIxs+ysFJZWCNtzbYcxSHBIarqEkitqhO8PDL0QL
         T0JHj8adw7EubbFtPwM1gtjg1G1qfq0okBDPd2O9bxJ3WrNdU/rV4Kq7PsKEiHZHgYSl
         k8JkJ0jo2H14dl5ahiSa/MQTpiwSTsbDaglasC65UJU4n94apmZE4gHB+bKNOZnMI6JY
         D0qRwOLafgz3ywwKQpPkjCSg9lh3Z8MCl5+dv25Z5J+WX+zU/lpU4r81Nhytbisi6hNi
         WSKmOkS2BWQsgTlGBCyAgoK+8CdAyHACemiSQZFgYoTkw6BrY4BMs1VlV003P/xrEe9m
         EdBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342503; x=1797947303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
        b=bmod3WFQpELp/0ZJuSPaVRry3RtU/5vzR8AHW7jvVvcBPDntuU5LJOg6K/ZR+1cayo
         fTv9b6t3dDDbECNEqmwT25A7X9/RSWK1/lwXvH2hkCqaqAYQDiTriLI3UolY3j+CQvlk
         pk6h8apW/AQebjBdJygc6ZMabVg/qHs2KpF2/egBsx2UkvYVg9Uof5XPyvKmr9ZDFZJ1
         N+OAkYTdc1V7t+ew2tSHbAnLdkBR/OBPkZmk9ggEJmxJVBxSOz7rF6+zJ1RzMvKkM5z4
         qfkZZN+HIPsWC91IzOvW+j/g82dlS+hi4p20iS7xyPld0jpNG5jEnUZq7XTfHg812qUp
         1Kog==
X-Forwarded-Encrypted: i=1; AL+hErEKGeSUlGpo4CB6VED9kk8fpi9tB2riqNH4XafCH4pHW0hFZxhko9QzFCImv8NqhBpXAfwmWoiw54eC7Xqlu0Z6IC1w@vger.kernel.org
X-Gm-Message-State: AB4q+uHHg6myJGKpto1touHd02CRSWIPXgvrA8yOyFYWYyJKY3+KSIdd
	SUtbl+hYL9NAsE4I9Ov7yicbrDSs0Aduywx9miwT4X6ON0HhVWHqkQmo
X-Gm-Gg: AZFdTZcYCyUrybU2FV7wnP5SmdGXkSW4TBjKkwCTNAL4w4+ktTejPXjTHEKPd0wFUN4
	brD8MHwdkhI1Fh1RHC7/OHL1g3+mxWTSGObEEZfVFzSo0gwlP9NlMYXdGqrb3nKmljzYBnBcPXo
	YTk6ZTgI//ZQ+gc4NPsaQ2MNqeBL/sdPw4DYAojLxVd6z/iUwdufnj8MYpDUNE+SgjXc5ZmrsC4
	nYb25csPD6i+W9muaeIyZ4JDwsB8lwR7Y95Gjia2YjvntaPrdcdxZlTeuxWQ7rC75+12Do3eZik
	2WbBpeVbl7JP2mlq6liY6v+Gh3kvSS+hWobV5ZIxILOT/pA04KhzYwkAvnlE34IWE3p5LMujVlr
	zQiN5euzsWx8faJ3QTGHLLlcwQe6tYzOIKAXiDz0L4sqeRxxBXdi0MU3YiW3ihBKKmxNBQKMSfd
	CRhEGo1gm32M0tGs7yo15RPBy+yUw8+h3gMmOgxeYhN97M5jQ9PW2LzRBO2lc1wSRPt3kVrEU+M
	d3Yv9dmWBywAPQR0YwHx8MbsUv2GrcCV+AZvMH3zSpw69F+IZvQXcGktgPjfGCCZilQcT1LE/au
	R9/dgaxMoI+U2VDBvPoOEH1RbR0yMfAq0BrMfFLEWAoeZzx9yeXA6f6m4spAgVA0SXPqJQRETW8
	7pgcj94XZ+s8wJiF/ubsattvnj7UIsVtffStai7Eq73QqRXHH6D/mfQiHCdrrTZPBUoM=
X-Received: by 2002:a17:90a:c10f:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b93135c497mr2085927a91.14.1797342503160;
        Tue, 15 Dec 2026 05:48:23 -0800 (PST)
Received: from pico-cachyos ([2401:4900:1c38:c2e:9f5:3d2c:3f24:5271])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4332683a91.10.2026.12.15.05.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:48:22 -0800 (PST)
From: Radhey Kalra <radheykalra901@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Krishna Chomal <krishna.chomal108@gmail.com>,
	Suryansh Singh <technosfan14@gmail.com>,
	Emre Cecanpunar <emreleno@gmail.com>,
	Shang En Sim <sim@shangen.org>,
	=?UTF-8?q?K=C3=BCr=C5=9Fat=20Abayl=C4=B1?= <hello@kursatabayli.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-wmi: Hide gpu_mux_mode when the MUX query fails
Date: Tue, 15 Dec 2026 19:18:16 +0530
Message-ID: <20261215134816.1707473-1-radheykalra901@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The gpu_mux_mode attribute is part of the static hp-wmi attribute
group, so it is created even on systems where the firmware does not
support reading the graphics MUX mode.

On an HP Victus 15-fb0xxx (board 8A3D), reading the attribute fails
with -EINVAL:

  $ cat /sys/devices/platform/hp-wmi/gpu_mux_mode
  cat: /sys/devices/platform/hp-wmi/gpu_mux_mode: Invalid argument

Add an is_visible() callback that hides gpu_mux_mode when the
HPWMI_GRAPHICS_MUX_QUERY read used by gpu_mux_mode_show() fails.
Other attributes keep their current visibility. With this change
gpu_mux_mode is no longer created on the 8A3D.

Fixes: 59f586eb9394 ("platform/x86: hp-wmi: Add GPU MUX switch support")
Signed-off-by: Radhey Kalra <radheykalra901@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index c15fd9218d2..238d2f120e2 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -1643,7 +1643,23 @@ static struct attribute *hp_wmi_attrs[] = {
 	&dev_attr_gpu_mux_mode.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(hp_wmi);
+
+static umode_t hp_wmi_attr_is_visible(struct kobject *kobj,
+				      struct attribute *attr, int n)
+{
+	u8 mode;
+
+	if (attr == &dev_attr_gpu_mux_mode.attr && hp_wmi_get_mux_mode(&mode))
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group hp_wmi_group = {
+	.attrs = hp_wmi_attrs,
+	.is_visible = hp_wmi_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(hp_wmi);
 
 static void hp_wmi_notify(union acpi_object *obj, void *context)
 {

base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
-- 
2.56.1

