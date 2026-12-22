Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958324;
	b=0JQqpD/28Pj9JJTON+idaSmSEQcWJuSeltR79YxWIFzobYtv2ZLBC84L4wak0MOCiWMA
	 ceNX49DBiE/RnyqyZkhtpInTJi9YcKI1ajTK1HQ5+2pREbVSMc+YbSCPuPFaXLyZcVOVN
	 2OWhgwdPN8KuL6GFXmxuAX8zyscw2zTKfDYHAgYlLlsc14tgqCC6ucxxyGS9r1C33oKrd
	 ECgvNMl2Un/Z2oIVSmUrDM+hhOi73CrE0Bo1pASAd6LE5XNqKRGwZF18eLENz7lxT7pBG
	 Pao47PCffiaDcwP76DEAz+0eZkpHaLxa4DWGVEx0hAVc+rxTmldIe0J4BuIv6Wkvv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
	b=U0QdSQLnxXB0FnuOsS1CVd1jW2CIGnP+jamoA9XeOssNE1Sv+IlQShpLeFs6y3816x3T
	 KTA+r51BN3jYeYgWQM1Masdc0frysFM0QY68UhQEDKLuQJemrv/5G8MpDX5NuGDWC3YRF
	 BJugtrkT4PmSXUnwWsTSBYmUhSWGgHeBK2XQS90X4iExDb3pfxcuz2DcOcEG8xufrF3dd
	 fpsN4unSPruwH5Cbk06cYh3oBLvoE3t219r0rI6RmD6HWbvT/d3oU0jnk69HElQu8cAUR
	 5x5UUmkCX5G/rET3bUro4TtzIGAlxdoDqJLfXkyMvxOwfjoruv5At0/HSCGUcl3GNCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79424606A333
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 16:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79424606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3cb325425so503615a12.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 08:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958324; x=1798563124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=YsksP7NPN4Un5wuui7fPLgahRhZm2z/xmSwNumpkppqzzq+2S/Ubt/PgVf7b2m192k
         oqwP7cacyVgAVg6osYIE+sEc3hWpto93UtKpJdxcFwTOWthEvHq40LddkKR+0kwbtBsz
         7kpNpX4wk4P+lwhLyfItjIw7CdPSap4LdrzFT+VuexCIJMCfU7cRkB7+/bx+9isjzscZ
         XTtCvtvgyVF9O1kaDaz5lCc8meWFcFaiEHA0DNlTeBF8vSRd6C95gySnkaigptThurZH
         6sAcG/jC2sJxeVNaclF4Kg9u42PzDZTawAYq+qBTO6w+4yHfMvZdC9jOw/i4C01G4Eo1
         EmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958324; x=1798563124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=uYOU+kpc2oITxYvCkh7GSpFj8MNigT2pQGB2JlgPSN5mbca6h8n7c+o7+gYSrbLozh
         GV7irDjFh891XvSt/gmHKwi02vAt82eEPzU93/bRETRp7HJV/035ugpz51bvna+4gDwB
         CBnKY2Sq8iiZkC+c8C11RCdeFSRVDB6xcDPKNZA7SNYVU4e15Ivff/xt6Z3yII34SGba
         KFOy5u0aJeqr9cO891DvJbisEy+gJadsfL6EDtzntRfhSoE6YsAXpu2U8WTomzZqaht7
         B/6LIerz1R1qXEbtLyvctnj383/aOmsPQoIZZC69te1sJj6OLVbX0/6LjIsX3nzVp+Hp
         HMOw==
X-Forwarded-Encrypted: i=1; AL+hErFgr4AdPXspLXgQUI18/+mQhyi8bqPvD6GT9pQas3V4ajSQA1Q2OTiuHjzUFwkgG4tsNKhtQ27npWyBLHyH0BwzYp/D@vger.kernel.org
X-Gm-Message-State: AB4q+uH5kTezCcJD4lTda+6aLT/xo+Qmxcgu1o1jiSY4wu+SpQ6U2rrn
	H3QkeMyAKxVWDfKZ4TmW5tjfifudLnk3KAF1FitXIAdGJHluvC7BEx0g
X-Gm-Gg: AZFdTZfFHzEQhrzCHYcRauoEWnbkfOqF0nM+fMFmL+hBeZvHiYuLVj5s5QOHTevf6tE
	0Iq1XULgOml2lyD5nEvEC6mSekasFzx9vpfZ6W6WakAWWb/dlOfyLO9s3nJPnoYzc11zii+O0x7
	IbADJyKPA/dx0Hw0C/e3yvhh1uh+LgP8BGDXfa9jRk6zckdNxQCmAELK2jjKYqmDIakeg3wwPEO
	zoSR+gcIT4OVhADGMYrU7z7YJCuXLb3T/WYOZEXu6QJ52vvTF0RvV9ir7d2GbfYSIWobMO77pkL
	9mNv+/QzREvPaxhe3s4IrI+iteYoRjXUyBxr0vCEdsh7aNVRHio1CbbBO/uoMutlNbqRYQVXwiw
	C06lEnBPZfVryI3ggSx8E8AuklCWsyjYj71XCiEKW+5SysU5BrYgbCo4QTnRAyF5JdRTrBzIrrf
	LNCR/dSRsnSaeIkGhLyWrweIm4hUjVLhIHG0KrNNE8nxxiszr09i6ilPozTGkr+gol7O2Tq5Iw2
	11pzauZmZHbc7UnmCLTQJNu9z5T2PHo0MnQhWICIq4Uy5fon75cgUefu/FfB7bIBbk3ggeHGZKo
	DUvlIna/YqRarqOeevBekUYHA+UqXBDOYR4P7yhpupVhucEG0VL4EZG2yzl0hLF5wBS81yKnMDn
	Z5Us7+SxcWF9kUm7Q
X-Received: by 2002:a05:6a20:2588:b0:41d:4e19:4575 with SMTP id adf61e73a8af0-430ddc0c863mr2660174637.38.1797958323655;
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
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
Subject: [PATCH 1/4] platform/x86: hp-bioscfg: Fix deadlock on module unload
Date: Tue, 22 Dec 2026 22:20:37 +0530
Message-ID: <20261222165040.276740-2-punnaysharma805@gmail.com>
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

release_attributes_data() holds bioscfg_drv.mutex while it removes the
sysfs files. The removal waits for running writes to finish, but a write
to current_value needs the same mutex. So both wait for each other and
rmmod hangs.

Do not take the mutex there. The files are removed before the data that
current_value uses is freed, so the mutex is not needed.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14683b0..2e0d8f180903 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -614,8 +614,6 @@ static void destroy_attribute_objs(struct kset *kset)
  */
 static void release_attributes_data(void)
 {
-	mutex_lock(&bioscfg_drv.mutex);
-
 	hp_exit_string_attributes();
 	hp_exit_integer_attributes();
 	hp_exit_enumeration_attributes();
@@ -635,7 +633,6 @@ static void release_attributes_data(void)
 		kset_unregister(bioscfg_drv.main_dir_kset);
 		bioscfg_drv.main_dir_kset = NULL;
 	}
-	mutex_unlock(&bioscfg_drv.mutex);
 }
 
 /**
-- 
2.56.1

