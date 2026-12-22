Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958329;
	b=dGoH5ySjiHOHHJlwy2Cl74BRa/IrDo3Qkw4MxtBULblCH8Hegaw4rOIVoWzylGWTQxL0
	 t9BkeaJnz2FYSsgHA33u6R6CoL7+JReNf5Kbn8lMbJ+Oxmv3NmWFJIN4WI9yKe+kx5hc0
	 Lq5XfIal5vAbJU4pOs0gKCyutCPmYCO9/nENiDGhnYjUwG66lp94NzrzTO3oEJEsPTcKX
	 GUi7K4qoE8jQ1tAgpvUnp57BCXwQz/S0XpHiFZbd35MPEC5vCkeL3Vy0MMD4e072utwJt
	 wGRkNKVSTRObEX8SMd1PMayQ2YF0eUXz77qCKKodGY1t8Qmy/KOVthHEWr/NMXVGnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
	b=WiyRcSTR2ij1AZGW1t0aXYhBXR4JbMXVSkdaIdtjVcap3z+iOuR6KN9w+uIlZAbVHIZP
	 Bi3Ty5s6Okq6p+DqGFmPR7WxCHGJqEcr3x0+j9ksIgck4ZgmtPMsTvaotIo1GIkyp4vrN
	 x5Eikp0nHq/K5JSUiUZPpVhAr5k1aAZP/RjCn8ZAPM/FZaYq1nNAGZl1S6jrkGgQUnR5k
	 rQ/6fbU4OkBVLswQgPqoeLmaR6ALN1dwCuv4eSUCaG1VZbXEGiz+K8DBfrpCovwTZQnhj
	 c+5XuftlCJXK2jxPRgeFTiUox7c6SeoyOGZ/IpmJ2WPhY+foPAv6SocOOhFO/yiMU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12EA606A336
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 16:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12EA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc758830601so690885a12.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 08:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958328; x=1798563128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=Yo5tVmANn/R4rjAgU++ZWfni2T8Y6o3e5l8ujEEUUSOvhkksfNDrSWf8rEVb/rXAVV
         PIw7Om6kS3THBBmk1It/cwUZG9PwD8lDSJ/+IL3mFjtrjEsV+4+bw2GIB8V+kIuRTWf6
         qdsFeqN7oTTzT3i3Ds3SwDDRiMpY8cu6bJtVbAUI1DyuScSg5tNNiQlo6wpQv7cFNGJS
         l/VOneGUhcY2Rox3LcVzkhS/NWQ8p33uh1iFUrKG5EPLkfM3RYBtP/GH2c8URZEBgOUp
         UHElNJ/eFOsYsgSsiDrffTDKFMtc1VHF3XiQO5+ldRYj1C8I4CBDcjuJEA3PQian2ksS
         KBSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958328; x=1798563128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=PojJLJ/7yOX9TUUOjxboC1DLE3YB3xsvd2EbqL8ROXAC7JKypd5TDflJ0S6gqNDeIo
         7eSwRcI2oYbVFbOsjA904aO0SM8RmF3I3cyxqGXD1AqnmdiQE8lV48XSna/LVGGqUeZK
         9ZinIXtz1MExeM5QyTBotZrOC0DR846pH6oJEzUrJEfGS2eNkzvHpmnyuZLdi6ZOZpeC
         4Vuj613qojGVktp4l41cHU0tTVuTRmG2fpbJSZpXVOxiCmXCFaJr71eNkpPBHZ/A3XMG
         UQkMbYbAEqeL2fP9s6j3d36KgVEHc6j8djcGmZCF5Nc0pDu6IS76HVKvlXz3267y2xDJ
         Oj9g==
X-Forwarded-Encrypted: i=1; AL+hErFCF3rQhE/mZVW2u+7fPImExz5ix135/XC7rlMs2cn4H+DLl0ppY65nwgnGl4uiA2sH1bt9VUUDE0zZmT3jgRo5Z3hP@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdNzEEXsDDQSjx6tecahB47+626/ZLQEne/l2BLGNmFZGNqWE
	ViE+wWPsYdHifq+AbMF7CXQvK1/RNKROuJPp0hSk4IjZvqT2xDu/7APK
X-Gm-Gg: AZFdTZdqZ9gp4FxUQJFeP+cpRUQQqsc5Jj08PTvxNkLf2fr1Y7VifuBlbX/SBHbGLsq
	emkBVuH1Ce3k8nMghdv0T3zn0EoXpNDm703IlZBT//WD1oVtGGuUR0yZcFLXLLNVFOr7X+xvMhU
	ZdnrZ6Fq/c5R+PruogxecNZasShSV3cgQegaBkBfoUTCb4UkhHSJTvXhOjrJ1+hjWonhQ9WFKLm
	r01sBne2mzuSmQ01YFwtAz/SgA2rCSset4ZmeT+eyasok4FBffsUb5QC4A72p7y1XJGAe+DwwDf
	TvnHQLqZERMeyY/jjemuOOeq4pPHTuKBKP3AgHB24THJqk3Tf0tFIONOY4d/t3tRo2YOQLg9Q4y
	vBWC8FSK7H2jyMmLtbz06cIhPC4Ytc5y9Qx9zUHb7AmLdCTZ7QKnzy81YCDtK67faFuVrjO17iN
	CQ4Ycg6j1dc1if7TwqtDWSQwi7EekA1xsaq0+KToGeC+Gegoo9+N9zcHrXEG0AA0gaxK1YaNe4z
	PeBiHn6l6Q9gp2b2QfS9tKSyDH/jJnHhNUXmjzAASn3RnY1vl5az3RrDSOs+64UtazawzTAi/tf
	BgUWEU5BP0y4yRTELJp3TcW4rNkHjrM0IE0fdsQvHTb3TBozLiutMJWBFBbWDlGxVHeQgwGON2W
	K/dvCG7aV6Kpb0RtR
X-Received: by 2002:a05:6372:45b0:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-430dd41b7a7mr2916386637.32.1797958328049;
        Tue, 22 Dec 2026 08:52:08 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:07 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] platform/x86: hp-bioscfg: Fix races on auth token and password
Date: Tue, 22 Dec 2026 22:20:38 +0530
Message-ID: <20261222165040.276740-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

hp_set_attribute() uses the token or the password under bioscfg_drv.mutex,
but the code that changes them does not take it. So one write can free the
token while another one is still using it. The password can also get
longer after its length was read, and then it overflows the buffer.

Take the mutex there too. Module unload no longer holds it while it waits
for writes, so rmmod does not hang.

One rare hang is left. If creating a sysfs file fails during module load,
the driver waits for running writes with the mutex held. Writes to
current_value can already hang this way, and now password writes can too.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c    |  6 ++++++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c       | 17 ++++++-----------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8246cd..02c1f7bc9d5e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -6,6 +6,8 @@
  * Copyright (c) 2022 HP Development Company, L.P.
  */
 
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 GET_INSTANCE_ID(password);
@@ -37,6 +39,8 @@ int hp_clear_all_credentials(void)
 	int count = bioscfg_drv.password_instances_count;
 	int instance;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* clear all passwords */
 	for (instance = 0; instance < count; instance++)
 		clear_passwords(instance);
@@ -108,6 +112,8 @@ static int store_password_instance(struct kobject *kobj, const char *buf,
 	if (ret)
 		return ret;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	if (is_current)
 		strscpy(bioscfg_drv.password_data[id].current_password, buf_cp);
 	else
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 721185714ecb..80cca4eb3b4e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -7,6 +7,8 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 static const char * const spm_state_types[] = {
@@ -306,27 +308,20 @@ static ssize_t auth_token_store(struct kobject *kobj,
 				struct kobj_attribute *attr,
 				const char *buf, size_t count)
 {
-	int ret = 0;
 	int length;
 
 	length = count;
 	if (buf[length - 1] == '\n')
 		length--;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* allocate space and copy current auth token */
 	bioscfg_drv.spm_data.auth_token = kstrndup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.auth_token) {
-		ret = -ENOMEM;
-		goto exit_token;
-	}
+	if (!bioscfg_drv.spm_data.auth_token)
+		return -ENOMEM;
 
 	return count;
-
-exit_token:
-	kfree(bioscfg_drv.spm_data.auth_token);
-	bioscfg_drv.spm_data.auth_token = NULL;
-
-	return ret;
 }
 
 static struct kobj_attribute password_spm_auth_token = __ATTR_WO(auth_token);
-- 
2.56.1

