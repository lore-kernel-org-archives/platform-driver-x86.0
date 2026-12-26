Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293403;
	b=vfg+4+Kj+EH6gO1a4I8WAQbTHUlIa/nJQXW0L6uHSSRqKf63fz90zWYJ0hrflyx5wVTT
	 ivKVe0B0i4dVlziDLcrn1QkDoGUChhEe1PDN8NMzJYOsfPzZK8KBO+MkGQwPkCc9OZ1hP
	 0jzK35Npf8L7E9Jk32glUJU9m5lXhQO704bA7os9CU16ug4QfZylVy5PAy+UMVmx6TrCP
	 9NOuSp02oNqnf3Dhh+YYwwrmC3DD7Khcn26HOvUty9frXv2EXa+w8IPpiTQkWggARB4w0
	 VhEnZ8Radh0jVeIl6D/6bBLINiRCGjqMN+c+Jh+7JPqzSS1nmSZZDSvuMJbRWN0moZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FczcCfIn1owspv5/1qraGQwGTw5CGBqThWsNP7FG8/U=;
	b=QOA/7X7uRKKE44ftIFQ+ZvztQQOtnD25h50ss9s0kW9yQWwIYrQH6ajnGmg/FSpP9se6
	 PYKZtqOhQ+LcIFCVuB2EwGo/zpg2Uv9Zw5zWBBGmVjR1VlcKGAc4UJ+WHeSDtYUgJTWfD
	 f2KHkZe8mavS+9c+hPS+nehYdhSw4/xAmO+wIYBgW3bNLgyRFDdq32Ro5uMloOXsKkhRM
	 PqL4eXcD4iMibFlFWQEyjrB1Lil3hdXdZKLkfECVfJS0loMylOanjgyFyUgfCpGtPiJBm
	 3FJh/8zCt8XBKSOj6Jgcpkl8/yPOSeTeYLWcErDx7PcKV2pXYuFtj50NfGfzRqLi1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgkCGEBg;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6507A606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 13:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6507A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgkCGEBg
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso25659825e9.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 05:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293402; x=1798898202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FczcCfIn1owspv5/1qraGQwGTw5CGBqThWsNP7FG8/U=;
        b=VgkCGEBgIZuzU4IVyQnSGrWvXV+r3BlkvsFKR+U1qt9GFfIZLS+eZDLscnMFHOj7e/
         zEjCdFFqfmFCxTg+mQZivMRRpk0ce7nXrKIFyryqbBoZHRKnI3XQAkcJzmOguXwkjx6B
         yORvMKrmXPCs+eruRGyDNP0eTssHGcvsSip/fY1p9q37VuL3GpYwlRiRKYEBqMqpMEAD
         I7zYdt7+JMquQ6015pJskcmW0dp6u9ZtzuKISfZ62mZSS5olwoAtZuvHemtl/AvGYZQI
         q5AzZAK1berrpLv7HX8YgJYBRYLT3xxLsxxfvQgPKXJ6RZDm4OdJlPhSNBwhukCcbQ4V
         uEDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293402; x=1798898202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FczcCfIn1owspv5/1qraGQwGTw5CGBqThWsNP7FG8/U=;
        b=kV9KT1v/GcWQlAy0H9D6uLP1DCqg2j2nU+qee7glsvabqixXtEm5s7yohmW6m6zYfZ
         ZOm4dN7OohymZzNpU8Vf0PGTe/vgJ7jgr4xXi0tAMwzUVPLitRWc4IjNwVqDDRU6W0lh
         P6xHJAApO5eyrBXiQUCFThWXBjEnUfwb7RHUGyRL1u0hKM3mALGl+0nF5oxLMW4YcSYQ
         glyb6LBgSrvlGr4UU+HWg/ggC2vvXJNifrVMyuCAOkiXQPlJj3SL+mQgBb9t5hJSqk5o
         DW6nuJ5+zkzqdoYBZJJT2w10PErI1EQBsZ6wYoHtIYrpjDv/2kXpGRMXQa/R6JVQn5+/
         blTQ==
X-Gm-Message-State: AB4q+uElTK9v1JIyc6/NZ/bUppP0YQlrq9ae9PV70nPAd5k4czjp8rP+
	HtyQoh3nlcHNKP8WOyZZjmkeu7JPQcowJOE/VJVio8N6bT4oghYBUoYO/H+hNxSoi7ZgFg==
X-Gm-Gg: AZFdTZe+0sZ4wrMh5gtI4fJ6AQvIzJP5YeC7xGjqCzHmv7vqhP668vGca5j0QVZpfej
	iiv8eKhZDbgiHdt74HtxSS9QCXugeucXH8JHUBdf8v/M3+g42BHRbtH/NjrI9TA6zOx3PYkRV9b
	8xeRfI0Up+M+8twQhsmTEJiIFkCvlGKURTLhprnyBAIQ2wATTfHRQNFc7QNpa5iG43ejJnZpU8p
	ZKUz4LmIPGpqteG81wG3ItQTNM06AKzfedgRQ+l5GyRB2ntY5a0lcgaPf1TVvMxIrR8QeHnvkJq
	yPvTlIrOKW81PQiet0wZC6WqMvWDNsqve9zQx3vqfoGB5LKvXftiKUKANY2xIbT9zwXfRQ0/gxD
	ZrTrQT+/tyiqmeJqd5dCoP747NYyFKiD2SYtioxNM2wLqHYAF/tCLsSE+FkGWi2+hdYZ/6zz2FI
	g7eM5g9VRMXcJj1sbLkFIMOTmadkpxajVOOkuSOZrEMddI940oE6xDijt5i435kHhON8QJwZTZJ
	GEFvy2mLQK4NTwamrAzpeTLCTtHMDLsdmHioLhEJPhNEHpSq/yqJugZS2eP+Z9WecCN8y/BZ6Tr
	mGWSgnP3zbDv2EHJ3MUTCY5MqiaLWx5tBGuag12xnFDD7qC+OUy1F8x+2mwsgjrYPKO77b7Ph84
	LjPcKHlMTa/EMZgINSR8jktQigiTbsbO/m+2rFmQ7/o40s2FDfA==
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdcf8ba123mr240683955e9.5.1798293401633;
        Sat, 26 Dec 2026 05:56:41 -0800 (PST)
Received: from cachyos-x8664 ([2a00:1370:8198:310c:2a79:8cef:70ba:95b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm154630085e9.0.2026.12.26.05.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:56:41 -0800 (PST)
From: Daniil Emelianov <emelianov.daniil.2010@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi-battery: Add Nitro ANV17-41 to health mode table
Date: Sat, 26 Dec 2026 16:55:05 +0300
Message-ID: <20261226135505.90850-1-emelianov.daniil.2010@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the Acer Nitro ANV17-41 to the DMI table to expose charge_types
without the force module parameter. Match the product name exactly
to avoid enabling health mode on untested variants.

Tested on a Nitro ANV17-41 with BIOS V1.15 running 7.4.0-4-cachyos.
With the stock driver and force=1 at 88%, Long_Life stopped charging
and Standard resumed charging at about 3.3 A.

With the same DMI entry backported to the v7.4 driver, charge_types
was available without force. With AC connected at 90%, Long_Life
stopped charging (Not charging, 0 A) and Standard resumed charging
at about 2.3 A. Battery temperature remained readable throughout

Signed-off-by: Daniil Emelianov <emelianov.daniil.2010@gmail.com>
---
OpenAI Codex helped adapt the proposed DMI entry, prepare the hardware
test scripts, verify the builds and draft the commit message.

 drivers/platform/x86/acer-wmi-battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index ecdd7a347203..8560886a5622 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -375,6 +375,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Nitro ANV17-41"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

