Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929861;
	b=EheB19ph20GM5wFVUGd9voEiJDMr7TP/83qMXyOyk15CFr2XNHsKRojp1BXKNSlYTdeg
	 wG3ZSjEYqUiCNZQWrH2RmD1LGd+YpjI5lS7hLrEcZBOBHiA7CHFqJ8d0Qj+TfYVAC2Son
	 QjP6ZxMwuahYFQf5Vo591ZrlsvEKDqWpo+CYigd+2dHsVzcEfQ3BPGuqiM0Km6Qy4+vzW
	 EuOqnAefoqmobZYhuGCQ7tlYXIGSE2QYw2P5WbaRKMPj052a3kIspdzhmadp/M3iG5QKv
	 KW9HoAY+LXacWUDsM3VNEySKnmujwefsftQNRx20C6awQOJUp3NRN2li+94rRd+KkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AQBKLC4NUetEF7Ty0iVbinFhWZrLsqe9Bi22aEbac/g=;
	b=jewKip1YK+IpewmPHbmnPmX1p+xcxvHVXvs382Sh0nRmnpaPtYmgOzyJiVr6Z9jVlJ9H
	 ctOBmaa3S/7swgRnY60S0U8laIxYvceink+T5uQtNRlhmNUBHbHVCgKYEwbvLhwRxPg3v
	 RHlCCLTBGV8t15kBE3DaMO9RZyn+LmibfeUvN8YNhC/wOMY7VL/9RCPl0T8rTqsM4J80z
	 rzjhj6AmchU0bJ7ejyFWnVJbXOGCWr02jKFmdvgc4DMCO3NFq1Ha4f5mXdkS45Mucwsrh
	 he6Jf0nb9iJFA+g5X+4YGTNyOSeyUMI0ahVQvYp2yUbpEDBPcSwJ2f5XwR2zuCUjjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y44JEMLj;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA10606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 08:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y44JEMLj
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7656669f6so3681185ad.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 00:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929860; x=1798534660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQBKLC4NUetEF7Ty0iVbinFhWZrLsqe9Bi22aEbac/g=;
        b=y44JEMLjxaeS1KX17GEcXbQjOa2bs4nCkbrWMto36xseI/yhUA9Ti8ZcMZ8BJsuD0S
         ROUdkm+0omOdtyzcLNnVq8E17hDKhZ1hc1dlHtPXCim3UaePclh9aWxquwHEERLPZXh2
         I5FaROQ2yNQSzBtxJ6j7gStWUuFjBZBohlUNvBfZu5h8cruBTXIXjmoIbwexeAPqHJcJ
         Li4EROIhCP17K/Rcz6KB1V2zdDG7U8l/UXfbFcImoQY5kYGPE08pdxObmcqsK+2spcVc
         zHHPFL9JMdlF2uTQiWNQcyLK6iQUxXN+4Tcyfn4wrFA0+GXDcflchJ/xrWv/AWfQLr1m
         an4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929860; x=1798534660;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQBKLC4NUetEF7Ty0iVbinFhWZrLsqe9Bi22aEbac/g=;
        b=bQx1bC3X8L79lbYhmNU+EQop8f7pNk3Jw9EAPahq9EoKUGopWBeeb1FbhiRmVFLfYL
         dQtzSlNlnLSUYpBng4lYkU6gau7AXXk1BFWPArZ95++68EmApEityIHZN01R07dv7fMz
         XRuG+auJz0xLcavZjOa9iA3VsUE2kJhKNVA54B0do9hVa8Jg8ak3u2wwoCFXJaEeNLgL
         z+1FWzqlwKXXTqDyCOarI/PZQU+iVyYTDPLPIdqZX4L0TRI9GKlXgIPa5tJ4696RQGbV
         sMXUZ4uE3eZWBK+CiBOOeEZfnLeU/OmL6AQylKEydg69XLI0znnWOER2U1gfa0klWJcs
         0oZg==
X-Gm-Message-State: AB4q+uHiMAgrvCfvd38pPw1l8aUP8Du/I0dDzxBm0gKN5fl/0fs9xTJo
	eUMLpfjZyVmcdG0Vy7becQLPagISINCXdLG9qWaGgX8Kt2g4yC/quHMUDzUOQ5EQTgo=
X-Gm-Gg: AZFdTZehhfigjMFSYOqH3TJJ6/dAVmnxCqY14aY9hklHX2Rd1cERIM1vD7UAJOzmLni
	mr+oXX9sS7vtAzQnBGJ3bezDxGJK1ymV+1ZIoSLcueGvRf5SM0ooMVkC3ua9zF1rNx5v6AxMc9r
	59wXiKQGkWPOVWWWqYe2CALWwf1RWoe3fh4Ojr1+ls1Mp0SCMR+dwMzOxD2CEdPEwwEvbKK5Oxk
	2lOKYnweo7tSSoto2EkID8KSM2m+4lAjjlaaXMqb3HvXLNYPp4E+heSsY8XqPgvYCB1qNOwbRCI
	oA5Kk0vdD0AtSVufwr6/O/7tqX5/JpBy09uiz0omiSsDUHQZ5c1XPGbQQ0p0oQd9ZO1yQsuEy9u
	+QI0IXjPW17YAEfZ32wgcUh2n144xf2osmeMoT60of0VyqzVOKu0haZYyRimLTKlupDtDfPS1QX
	7N9fdOOeP+yqj7OwsuT3dqT7+YOjnEg0RFEM+DFWtEgg5WxuRX2VGuQNfJTf8phunoPqBGp5VcA
	LKiQgjFWzwB+JrG87quRy03yxHxfUp/etl45L3P1LLVk5kH94jFVWo7Qpd55uweousXJRT1nhIT
	Houj2FvN1jTaplXUF4SdAZ+jJ3ISudGgzDXt9SszPjWPVZdCzNxnvmC4Rms2+p2uLLl3H1AWIPY
	TyR52q3bl
X-Received: by 2002:a17:902:cec9:b0:2f7:2c99:a248 with SMTP id d9443c01a7336-2f772395ec2mr12127845ad.39.1797929860130;
        Tue, 22 Dec 2026 00:57:40 -0800 (PST)
Received: from oslab.. ([101.6.42.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm46384965ad.48.2026.12.22.00.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
From: Tuo Li <islituo@gmail.com>
To: corentin.chary@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	Tuo Li <islituo@gmail.com>
Subject: [PATCH v2] platform/x86: samsung-laptop: Fix NULL pointer dereference in samsung_sabi_init()
Date: Tue, 22 Dec 2026 16:57:17 +0800
Message-ID: <20261222085718.1591844-1-islituo@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When ioremap() fails to map the SABI interface, samsung_sabi_exit() may
call sabi_set_commandb() to disable Linux mode in the BIOS, resulting in a
NULL pointer dereference.

Introduce dedicated error handling paths in samsung_sabi_init() to unwind
the initialization steps in reverse order and avoid accessing the unmapped
SABI interface.

Fixes: 5dea7a2094d5 ("samsung-laptop: move code into init/exit functions")
Signed-off-by: Tuo Li <islituo@gmail.com>
---
v2:
* Use internal rollback paths in samsung_sabi_init() instead of adding a
  NULL check in samsung_sabi_exit().
  Thanks to Ilpo Järvinen for the helpful suggestion.
* Add the Fixes tag.
---
 drivers/platform/x86/samsung-laptop.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/samsung-laptop.c b/drivers/platform/x86/samsung-laptop.c
index 2c9f9b19c219..34f02c9dfea8 100644
--- a/drivers/platform/x86/samsung-laptop.c
+++ b/drivers/platform/x86/samsung-laptop.c
@@ -1483,8 +1483,7 @@ static int __init samsung_sabi_init(struct samsung_laptop *samsung)
 	if (!samsung->f0000_segment) {
 		if (debug || force)
 			pr_err("Can't map the segment at 0xf0000\n");
-		ret = -EINVAL;
-		goto exit;
+		return -EINVAL;
 	}
 
 	samsung_sabi_diag(samsung);
@@ -1502,7 +1501,7 @@ static int __init samsung_sabi_init(struct samsung_laptop *samsung)
 		if (debug || force)
 			pr_err("This computer does not support SABI\n");
 		ret = -ENODEV;
-		goto exit;
+		goto err_unmap_segment;
 	}
 
 	config = samsung->config;
@@ -1523,7 +1522,7 @@ static int __init samsung_sabi_init(struct samsung_laptop *samsung)
 	if (!samsung->sabi_iface) {
 		pr_err("Can't remap %x\n", ifaceP);
 		ret = -EINVAL;
-		goto exit;
+		goto err_unmap_segment;
 	}
 
 	/* Turn on "Linux" mode in the BIOS */
@@ -1533,7 +1532,7 @@ static int __init samsung_sabi_init(struct samsung_laptop *samsung)
 		if (retval) {
 			pr_warn("Linux mode was not set!\n");
 			ret = -ENODEV;
-			goto exit;
+			goto err_disable_linux;
 		}
 	}
 
@@ -1544,10 +1543,13 @@ static int __init samsung_sabi_init(struct samsung_laptop *samsung)
 	pr_info("detected SABI interface: %s\n",
 		samsung->config->test_string);
 
-exit:
-	if (ret)
-		samsung_sabi_exit(samsung);
+	return 0;
 
+err_disable_linux:
+	sabi_set_commandb(samsung, commands->set_linux, 0x80);
+	iounmap(samsung->sabi_iface);
+err_unmap_segment:
+	iounmap(samsung->f0000_segment);
 	return ret;
 }
 
-- 
2.43.0

