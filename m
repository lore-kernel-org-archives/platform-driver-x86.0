Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608722;
	b=uIh7I4UKS8NrNgBXQ/xMc07KTON+S4yUNiDbIk1lda/7UgjtT17/7MVSVXw3ulAQdoyv
	 vZYwCoMTelSuCItTAQVUUgshC6n9/1mz+wra1PB5CbwztG3vcGiHWYY6GgNY3K4qTdXMM
	 DnglD/HZr10qXxsqKPtTMgWE3HIZiYjxAINdujARLFdjGfmFi8hTADWQ1PAGAksDpMHk+
	 enKCz4Yt7Ah6l80YN67WjBSDvJ5bbQ0HfY3j56Kt3MgkI8S1LJiEZDUVpOSPwNui5G2G4
	 bECxPmDxxO9ftwUpTvXNbo5sE8wWM5PDKHIQcnTGp80MvUUrqC/SMhNP5c8Ux5zcLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
	b=5U1hhDWIU4jPV6JwdG4+QZceRQFTkTVuLVQOQNT5KoWT+ljkFT2/YbisvKYJMBrSCkRq
	 Wlaz+sAQCEfaQdp1YWvJYX6Nk8hhCL8AoqzaiS7qGKehPChE+9m8uQyytnOxD6n+9z4MW
	 BzaVPCJ2GOgr/YGA5T2LyM3sWFy4XUkoiWeAE1XngRm5IzRPtCbVGTet4SxxOawu9bKxU
	 Om2Jt+ponhl0Z+Q/ScH0xjBT+uGjkICvk8gvg/aAQKSga6Jr5cEejPNIP0py0HBpZqIMf
	 j2M3+ucWdW/1vasfmrV4kbxcNOcHVe6wwrnfmC681WJeYYmcd4HIqLg6wh25DmgC7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMsxMPq5;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4D7606A32F
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMsxMPq5
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so363724066b.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 07:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608720; x=1798213520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
        b=DMsxMPq5diJMgG0ro91JYY8g3ij0ZVHVWcfRB7r+1GW0wLS/UvE8emjvf839pzTj7I
         xiU4H6YbRtMlozTQZo04O4SytnEod6yS0jboAKV07OC3hltEp9fEKm2M+MjJNnHPlpLD
         01Nz/rXK6rQOhHARIA5BdPRBEu6axNWNlj0oCfwQZZQNCUVTkB04MWP6235tFkOLB9+X
         Tv663SJMF5S/dc4yvvdsIkdEep4/cxI0qWkbO+DDFitzWgEd3XfC157D2RI+woOtTg+F
         aWebCObSFsbLKZKgZZF3MdLuVNf5UNU7d7F9DCyy/sC4UzU8Voli1eoKQtlKyYmfc+Y3
         N5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608720; x=1798213520;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
        b=T1FmwqOPLpC7u7nz1DXE1NxgRAFym18vlFFEgZAt9tOH4xJcjau2BzGrQtfifC4cwR
         q4CrikI+0Sy6Lcyb3+gGj8ToqfuNxKrrw4V1L6I5VUtO5qjFsKzNv0OCr54LTYyLLWWQ
         tSj/GdOCC7n5HgVt8hewt8NhVIw7Hn50yb6aiI2Wxh/5P10eUC4NgMuDxP/f61mVZVmQ
         jK4HQl+ZDZJQSiRxjH5USRXxlIooUgxU8/8zcUFIuirtYX+FkHdaHN8lrszmEZKSFG21
         5QugvT8J529Q3RwW+DzfkP7bNsHVpL9i/g1iCgulWcJBXv+nH9ObFLaPAHurW0Cw3qoc
         oQEg==
X-Forwarded-Encrypted: i=1; AL+hErHL0Pjlka36VYSp0cnIXh5/m0rkl1oaamGKbV4POlZCQuJ8UeYUdAkr3uIXUFSYkHRLduNF2u9tz52gR/TqmwIFFVCB@vger.kernel.org
X-Gm-Message-State: AB4q+uFuMKW4hNIAWch1mIyacsxHDVlif6/9jGJAfqV2AGsmqdXAplqE
	FDuSYDjRI/RTcRF9G423HzAU4EWa879dM6gHbAliNTKgiJgu+a1nIxyE
X-Gm-Gg: AZFdTZeeUEiLwuGZeLFjqE+HyUr10RLk6+eIK4fCAaR3cKv7IG3yVawiob/I/qUBENt
	+hB2f+a8KfotIXZvX4HiclU2e6lmRyJiHQxZbiy5C+g6MODMxwf3WXwJPiu2Bxw47O+M5BkzJok
	3wjU2nfTYBj28m+DxKdKzGgmpFkUi5jOy1UI0HNTaEorbva7OwSB0XAt86Vou2jRrKVCwfOpH+c
	hYsz7iLZb52uHcQZxiySp8Mwsa2rQWx8q5fJxCwVFJiH4ljbKvxs0SWvtj7dedy2u0+yl/SJOlA
	FbScAvfYTWLi74aX9epQTYTbNaWUhvQkLrIxnCE5MIGRJ3ZHozheW82/+uKyBxW4oCHYaixWrok
	h+GzD2hACktkYjhuuu9rw6EEO2Ug/GTyFx3cd8IKj8RcwMzuRLeDDDtZKtmLDGTzKpit4q9Dn0+
	F3M3EWDw1fOHQG5E+QHLssCF6g8WUDjYyXYGegxzTVa/0Iijn+VADkvNwzNOpSMFs3Hr2fd5N7S
	eKaQY0PQHKj04oDslEL3MI81U+r43AGV2ugIFt8HwW5BvuiyCCOSpptoAOKl3VNnJUCSowY/kca
	SweoOFlqPd0TQ7w/ua6RihpR/F/hwmC6i503dGvlkUsS2SttHWCk9Qu+wblSUqsP8Cg+YQBR0i0
	a
X-Received: by 2002:a17:907:8908:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c56bfbc6ac1mr225244566b.14.1797608720390;
        Fri, 18 Dec 2026 07:45:20 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:19 -0800 (PST)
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
Subject: [PATCH 2/2] platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to KEY_SLEEP
Date: Fri, 18 Dec 2026 16:44:56 +0100
Message-ID: <20261218154456.1745097-3-lsobala1@gmail.com>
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

On the ASUS Zenbook S 14 (UX5406SA), the embedded controller switches
the laptop off when the lid is closed and the CPU stays at or above
75 C (70 C in the silent profile) for about five minutes. Two minutes
in, the firmware sends ATK event 0x6D as a warning. The DSDT sends the
same event on battery over-temperature and on a temperature sensor
alert. ASUS's Windows service handles 0x6D as "Request Hibernate".

asus-nb-wmi has no entry for 0x6D, so Linux only logs "Unknown key
code 0x6d" and keeps running. If the desktop does nothing on lid
close, as is common on AC power, the power is cut three minutes later.
That happened to me. The event was logged about 2 min after the lid was
closed, and afterwards the EC reported its lid-closed overheat code
(0xB3) as the reason for the shutdown.

Map 0x6D to KEY_SLEEP, as asus-laptop already does, so that userspace
suspends the laptop. Suspend is enough to stop the heat and, unlike
hibernation, does not depend on swap being set up.

An AI coding assistant (Claude Code, Claude Opus 5.5) did most of the
firmware analysis (EC firmware, DSDT, and a decompile of the ASUS
service) and wrote the change. I reviewed it and tested it on the
UX5406SA (BIOS 309): injecting the event through the ACPI debugger
logged "Unknown key code 0x6d" without the patch. With it,
systemd-logind reports "Suspend key pressed short." and the laptop
suspends.

Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
---
 drivers/platform/asus/asus-nb-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index 756e3ab23d3a..cdbb4c0fbd17 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -685,6 +685,7 @@ static const struct key_entry asus_nb_wmi_keymap[] = {
 	{ KE_KEY, 0x66, { KEY_SWITCHVIDEOMODE } }, /* SDSP CRT + TV */
 	{ KE_KEY, 0x67, { KEY_SWITCHVIDEOMODE } }, /* SDSP LCD + CRT + TV */
 	{ KE_KEY, 0x6B, { KEY_TOUCHPAD_TOGGLE } },
+	{ KE_KEY, 0x6D, { KEY_SLEEP } }, /* Hibernate request, e.g. hot with lid closed */
 	{ KE_IGNORE, 0x6E, },  /* Low Battery notification */
 	{ KE_KEY, 0x71, { KEY_F13 } }, /* General-purpose button */
 	{ KE_IGNORE, 0x79, },  /* Charger type dectection notification */
-- 
2.53.0

