Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608716;
	b=uSM6TI1Xjg0nfNKSdN6pj5f80XI2VstFYk4Z3t5dU+7tBsUASh/uS3XYVirqk9C0yD1H
	 J9qgsGhLKc+vYPpbZP76bFbYjmsMrq8eKvHcFaZKmoPWPhlCtzyAQxCNYdGXCZz7+bpMv
	 wHjxPSAbeFUNSsOvsN8wThwfR5G7UYu5fXZ/CHgyZBX3wEaWGbZxeVTeYeUHUSQTf9TZk
	 ByWF+rLlckGZWmjXQhJFX7HJRUCIH0/PsaLxXcVJrL84NwOcQV8vzGYh5TwODAfkUZK3i
	 YioVHKU5S1F/831srvRVBnPqK4cwfm0labyZ0r000exMfnCxMKji6/4NmldgK/Pkpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
	b=vmrKfZhjBAuPSru7tOisRMNn59C0aKEvAUYW6QJF0PweEeuVkRzhAl63gIiDOvRPoGFr
	 2L7XCTp343us+fKX7u4h6O6jpoCkcuAM7lB2+D7+1oswmKci78eOnfwRFmn1ZNddnpjY4
	 mZ4LzZelZ9eIp3VQxneyE/rogILE0gXdutkAbyjlnLkivwWmRSTEJSapKUH9FP2nC82cC
	 l4b+oljuvLYsU/V9CpPzetkicg/sMT37/t0229xl1+bgdfdlJ5ghLKVsbW1tOXqX6JL+x
	 iPXxtWEpNOURTMo0WX9nyzcplKLBAlldjxO3chemGD1+pOgnk78iLUNbUX/L2ArJ7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFjvze6;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C3606A331
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95C3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmFjvze6
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55abbe80d3so342615366b.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 07:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608714; x=1798213514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
        b=ZmFjvze6cOqgP+eZq1qPMqo/Rdz3aktAE4WTRIDYnTM9vxYAdmSZpYyBSfj8IIlQsc
         hDJx4wh+9Cc3e17kQbnXnRrgINHO2qvGWASa0IobRP2V9s1mdyPTNO99qVdRoIc0P/3N
         0ujWO3CXlJfxm5n+5K7XbCfZmaaIZcC9SHT1XhmDiDEQXNP0GiDZRHGPgDbq8TQ6mO2b
         mMdq227Sa1hn25ZQ+nW+7cZMaCmt27T2g4I6mqBF8vrWOGtxO6MQHleLVvux+mIHvU7/
         uHeGRhV8oQP8xmxGgSHu6sFHkUHAUna2oAInQFpZM69h0hbQPDGkoUha1l62w4cU0kOv
         DmHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608714; x=1798213514;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/lxsybBQTOQvagg9P34wC/tCfXCLZFkxWWGmQBSMGo=;
        b=BIt8ZDbFtvXeV1trNCNmiF5tITWIuOw0j29LSSnmDDZm13+MoUnOclso39w3psgTKC
         M23XykBuDLPWknxh7ABOzQFS4ZR2XAX8OKePprCYn58uzDOhZ9VA8D8ieKDhnqrWXokf
         5fdaYz2y7xVrFI+OYUzoZqILcT5FSbCsZG7jAx/L25ConIMQAGy/8jPqh9kJa9Vfxv+h
         Yy2IluP2BH6WipQEMXnOag4Oywlap2G6Wyb3IA2N+GMkodan/Z6ZR9lbrSDqBsjSbI5w
         i8BqcqjNnDRJgITi9pdcJc7feHP/7BjKPSLr4ocJ/bPFtJXxnvw5S82JVi3hJn0Zf6TT
         oKDA==
X-Forwarded-Encrypted: i=1; AL+hErH6TpHnJVyGgOwPESMO35CwtbrPDjvOAfCvSk4OueM9EcfZaKWu4ew0K5V07/LZoeSZsVn+ipnvqoNf/yjiKylEDRXc@vger.kernel.org
X-Gm-Message-State: AB4q+uHEywDE8+h/lLCSCN0wfKoq9F44M+AXtlTH8Qs5yG+57WZ1Ouc5
	33SLdjCZSFv6TM81Sl8k3+Gb92p0X0R88E/yrrXBibPwNC7r2xj3RXgi
X-Gm-Gg: AZFdTZeY66J+THDF1Td6CiGfM1TR/FjE4azflJ2XS/GmMZhb/Yewv+FbvIeL/LJCLqU
	nZPbwpGH8SulpB1j5KojOhh3/JoVYsZ5KnWFAcsJpKIvUvijhkoIb3KQXPzBJZUdDqpkuffuiLm
	tUkOD1Z3M1aGawUNUcKUMfIc6cMmvkuOIHYkGpcziUrGJaBQjk7kJ43UJqTJy2OzEt2n3qtlJDf
	N4SYJDQ1ITFmLD7Pp8g6cdi+GGSlnMDmLQiHtF7y71qpHghyCw6RHkjE9vG2CRYaPle/pEFacEx
	KO0pAm+AdKXy+YRu0r3adtyB3AxFlRgT4ZvWD2zuqv6+YbBc/zfbR2shI4akxp6yUnqFvfATooz
	vTmzisRuScKN4qxPyPeVWHxD+1ll7yJpQ47kzUGE4uJoU+3txhg9XvSPoLzgpF3eF98cpRjNJfv
	XWyYutIISCU3U867VK0mM675lTEWWFYBJkLK0p+bi+V3guVAjSs3TD+lVbzL+Xpul4E/pa9fnHY
	PYSUom+mCLpu1niCOkHbKtBS7zVmqmFdwDRO7Xk6qAXtlm2NQF3TQLQWDu6UrRKIjyd7QsAtpGj
	eSwEJISh85YRskx6tQUjUyQ6fgeYdJUafaO9Nd11WJzYoQpXb+LHs3yzYqKuZGc4iU7fa4DpBQd
	b
X-Received: by 2002:a17:907:e153:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c56b13f3f23mr281940566b.38.1797608714036;
        Fri, 18 Dec 2026 07:45:14 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:13 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: [PATCH 1/2] platform/asus: asus-wmi: Report the GPU fan as automatic after probe
Date: Fri, 18 Dec 2026 16:44:55 +0100
Message-ID: <20261218154456.1745097-2-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154456.1745097-1-lsobala1@gmail.com>
References: <20261218154456.1745097-1-lsobala1@gmail.com>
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

asus_wmi_fan_init() asks the firmware for automatic fan control with
asus_fan_set_auto(), which writes ASUS_WMI_DEVID_GPU_FAN_CTRL as well
as the CPU fan device, and then records ASUS_FAN_CTRL_AUTO for the CPU
fan only. gpu_fan_pwm_mode stays at zero, which is
ASUS_FAN_CTRL_FULLSPEED, so pwm2_enable reports full speed until
something writes it, although the fan is under automatic control.

Record automatic mode for the GPU fan too.

Found on an ASUS Zenbook S 14 (UX5406SA), where pwm2_enable read 0
after boot while both fans followed the firmware's automatic curve.
That laptop has only an integrated GPU; its firmware still provides
ASUS_WMI_DEVID_GPU_FAN_CTRL, so the driver registers the second fan
as the GPU fan.

An AI coding assistant (Claude Code, Claude Opus 5.5) found the issue
while comparing the driver with the firmware and wrote the change. I
reviewed it and tested it on that laptop: pwm2_enable read 0 with the
unpatched module and 2 with this patch.

Fixes: 12ff4c803d23 ("platform/x86: asus-wmi: Support the GPU fan on TUF laptops")
Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index eccfe23f12a1..15d2c5b7e5be 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -3519,6 +3519,7 @@ static int asus_wmi_fan_init(struct asus_wmi *asus)
 
 	asus_fan_set_auto(asus);
 	asus->fan_pwm_mode = ASUS_FAN_CTRL_AUTO;
+	asus->gpu_fan_pwm_mode = ASUS_FAN_CTRL_AUTO;
 	return 0;
 }
 
-- 
2.53.0

