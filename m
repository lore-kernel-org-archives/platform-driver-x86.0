Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958338;
	b=RosUNg7DcnnrB64pLztoQb1rmOGHiadUSnHkpbkjDnbb1yp8xcNoTui4Tsc9UbWBk/Ij
	 KxvNzgenDNLuo8r7mymsG+ZwP2XvaoL/a0+W0vDNhurmWo+isRmNiqDk+SXO7XCGiZDG/
	 pyvcp5IqBLerd3uj4dZK9QUKLd6nQYtNOlNKsOQIfYRVMrQCkF8V4mKpVF5/31WpgJV45
	 r8gP2dDm20HpWnlM5e7q2KrX02asVc5wnaogPDUBLueB5liHtERMeJ1zyGoiprphZk2qz
	 R2Au6IcSkx3fitZ1GJwomik99H+54JFbaVEwDYR7UX7ne4F8T2Yk8+GGA/yPZEUMFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
	b=UVMfPV3y15b+v2vsyi5+KhFLj0/4+DiL1ShIiVpePDV8ZPx7JxCl9QATwOvZS9H5Y2lX
	 X5bMDzLJe1lekZqqOWvACxxfjbZGcWhyJ9ZVBOCkQBae+ZQtKMSwaw5Kjdc0Zj6i2nu1U
	 fnV5/sl5dxHwLJITj+R1umaOdlzWMjRTdaxbu71XZEySyPcM+YwIm4TBImNPBqi40fDGY
	 zS0Nh7Ws+kFCLRqsfq3GkL5gcEWBxb+kvO3pFK6hrsCv637hDgzAvW2fCa0avXAQPj7l2
	 XHhIMnyNggXAPCm6za2T790thTpi6kqgGe+kq0zaYKWNl44u98u3B3fqTVuXn7ZJBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAF2606A336
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 16:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAF2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so327500a12.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958337; x=1798563137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=vz+P6x3yUYo+Tc07vwFWJrYobfNtIY4JOwmbnXnjM/arjBy3m5/e6pMoRYpDghx+0u
         LFQ1t0lbDzmyi5iD9j0dQrNcq2AdYadMh24OxHOHVFCf2BKvp/BpxAjPkXqj8lzUqZzw
         cFarHJ+N2Q71kKVrbc/QmtqhNdrhx69NAtEZ2cw0VOhFtICtHwvWCHnf74PFIHoAgURI
         P1zC8uPmYXNsOc19ED3tdLDraq2KIpArwVqePEz54eHuYdy9iVGs8tUG+BgqpFR4WisG
         1MwXCnEjOud2fFCIx5p5ciLxy1B5FdpD6p0j5wnR7sHoWFX73v1PshorxDpPhUWophkc
         stMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958337; x=1798563137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=HDuAJQ3cKsH7hE2rlb+ePXgVyqR173fHL8lxukYvlpkfpFhs3lh4Hmj7xadJuDy+z7
         c/U33UoGROvEys/4vuLnG4H65X64QAXnxBgIf4Q+4m6pTF6zd4bSJzbfysCdpO19o+GD
         Afb84dqvgp7w37ZBqDMtzw/wvBzNbZBcbxLBSCAgGliL1DKtfh5UGx4ZuP0blnjCj8VF
         2aQnqOKim6/pmU/nv1bdO+zHpdAgBW32KT/aU3cBNkyzkNLLJI13MvSX5+FaJnkdWSbV
         yf5D8/q7AvumWBgWu69IVbBHa2gOtDoxLMMXbhd9mqBLTQcUtSeJ/J+U9SFXZAXOC7fY
         EnEQ==
X-Forwarded-Encrypted: i=1; AL+hErFwyJi9X2LY4A75Un0uuLkWi8IHU3qCuHHahlSJGurbuOSAkPLceCs37AMHgTwauh/Wv+/XVl8IkgvXxIRe9SHWsm2P@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdLeBqvVLTTXLby/RbvphE1IlM76mtURK7HbaqCtki8J4bUWu
	kqlOhefLZIOaGH1IJbDoQkgz2LiUAUqImr5RiX/KkoghPwmefQD+KlG8
X-Gm-Gg: AZFdTZeDNZiubxKlmrOaXGTNmtUT/amjqMJxI+Ou9S/v0QBymhFuFzbPPkVxQdM4BcC
	9Psi8NspTpGOovPhpAvZ9PN0uK/rTbP/+K+8uLNDpROKWaZmDUbK8NXmSNd2Tv4/DWektcrYEeB
	q/cO6zgOqh0bsmd6sytLGX2YeTCjeDOOOzvRqltrMf+dN+Jn0xqZxlNHYP7zS7gybD+bSXRJTGi
	QdAbXhJV1Ngtk/gCnz9d6KmmdV8fJ2CG0UMxWlPknoIPvrFSkZEdaMzIS28sZj3pWmLrT4RI0t8
	QEKwNxT2prwPAQ3wmE8WaRGAeJWkohOTU88OSiX7Q8rXAbH9THAi5dx9NvprXJKC5ULTO+uox31
	KuchGUOhJrNA5rU5VA2cesrrGWMpjH0Dmhv4JClqLNO37GTup2a7puj3ycaXT8z0/lhE3gBvwgL
	APB3Z1rNWw9kF41m9q+XLj/Uw/Z8BWU+S+pBouUhe3acOqzNwreBziCURdGeVIFyyuswp7Ypnru
	EArDPelToLasZkHPPtTgJbTl3KtF+8q4QCGknzPwCf/O8e1pU7PGPljjA/9oqcRlUfavPOrEgQ7
	8rE31iyxJ89bcPWC/voseyN6uMMbp/2DDaBz1a+H/DbUXwpR50XM80xkqvX14ZfdCWVcN+zmpj8
	5Ga9pfwodmAu6MRUd
X-Received: by 2002:a05:6a20:7344:b0:42e:d66b:b1dd with SMTP id adf61e73a8af0-430dce38d75mr2760463637.18.1797958336858;
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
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
Subject: [PATCH 4/4] platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and kek_store()
Date: Tue, 22 Dec 2026 22:20:40 +0530
Message-ID: <20261222165040.276740-5-punnaysharma805@gmail.com>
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

sk_store() and kek_store() keep a temporary copy of the key in a global
pointer, but nothing stops two writes from running at the same time. So
one write can free the key while the other is still reading it, and a key
can also be leaked.

Each copy is only needed during one write, so keep it in a local variable
and drop the global pointers. For a single write, the data sent to the
BIOS is the same.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Reported-by: Zhenwen Liang <zhenwenliang@google.com>
Closes: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 --
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 33 +++++--------------
 2 files changed, 8 insertions(+), 27 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c7d483..d6251bb739bb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -196,8 +196,6 @@ struct password_data {
 struct secure_platform_data {
 	struct kobject *attr_name_kobj;
 	u8 attribute_name[MAX_BUFF_SIZE];
-	u8 *endorsement_key;
-	u8 *signing_key;
 	u8 *auth_token;
 	bool is_enabled;
 	u32 mechanism;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 09d92369a056..7d5274e518e9 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -237,14 +237,14 @@ static ssize_t sk_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.signing_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.signing_key)
+	u8 *signing_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!signing_key)
 		return -ENOMEM;
 
 	/* submit signing key payload */
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_SK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.signing_key,
+				   signing_key,
 				   length, 0);
 
 	if (!ret) {
@@ -252,9 +252,6 @@ static ssize_t sk_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -272,15 +269,13 @@ static ssize_t kek_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.endorsement_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.endorsement_key) {
-		ret = -ENOMEM;
-		goto exit_kek;
-	}
+	u8 *endorsement_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!endorsement_key)
+		return -ENOMEM;
 
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_KEK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.endorsement_key,
+				   endorsement_key,
 				   length, 0);
 
 	if (!ret) {
@@ -288,10 +283,6 @@ static ssize_t kek_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-exit_kek:
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -347,13 +338,7 @@ static const struct attribute_group secure_platform_attr_group = {
 
 void hp_exit_secure_platform_attributes(void)
 {
-	/* remove secure platform sysfs entry and free key data*/
-
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
+	/* remove secure platform sysfs entry */
 
 	if (bioscfg_drv.spm_data.attr_name_kobj)
 		sysfs_remove_group(bioscfg_drv.spm_data.attr_name_kobj,
@@ -376,8 +361,6 @@ int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
 	bioscfg_drv.pending_reboot = false;
 	update_spm_state();
 
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-	bioscfg_drv.spm_data.signing_key = NULL;
 	bioscfg_drv.spm_data.auth_token = NULL;
 
 	ret = sysfs_create_group(attr_name_kobj, &secure_platform_attr_group);
-- 
2.56.1

