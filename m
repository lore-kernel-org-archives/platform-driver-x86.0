Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702437;
	b=KksAtqqmDwbjwY1MUikfB6akGnNUqL+VSi3/0gx8QQC0FPisiKKPj4sO2NoAI86/3jWF
	 /URgVchKiaphjFa+DsvKT6j+pnwbOemF78Zea/ASpVxXcUP7B7gS7yLrjrIzzetrO8Nsc
	 AbJeh0BLTJnr1l1Dlw3EVv5bU7zr0FmO7shAcmy/P4exWzm/lt96hAOYpkSW657HvAgOp
	 98mwcKov4Yqn1PBVnTvBbF/xhNH+DH6+GjNTNXPKaxkOL33q151eaDXUvyzy4VTEuJ5wo
	 2a9eaweFEy6Desze9gRf4/dV6MXpI5BJ1sgItKWNRt3cEuOLu49+lo4hOnutBqnJovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
	b=aIzZwPNNKyVJ/nRVapU91b3BTeQkNd9ovNGD6DHo2ahr+xS9Ux99jd+NfS57grUUOjYR
	 9POs37NbOT7AT8r2ibVwz4w9V/Hf8Tx6oktYogQi1dVb3e3GDY2rkgpftcrvAexp7QVzm
	 zrx6hURl2VQLk/U/pTI+o/GJcC/aijjEK+I6onMsBZ5jnh3AdxU/KETNdZsdYFwCF0rMf
	 2/U7i4cVVQuzHO7DV+gCOotARD+9zdHN8q6VpxA8TnneMS82BX5dNCJChj++XIMw/kT/z
	 zXhAnypZoXxkTdffCmZjz5dCyH1ksch4EHQ5PGUXIkQ+8tIHL5olyfzOXZB/SIf1eww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hkEqPVq/";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE64606A689
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 04:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE64606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkEqPVq/
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6789831c88.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702436; x=1797307236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
        b=hkEqPVq/aR+XKbfVca/ZAF97O+EwC8w4/k0FppRH9ySe+92K3X1SCrgg+ZOD7U9IFr
         vzfDhi7DEaIrIy1CSUCHZBgkoG/8D95GtT/xiu0nlhfx0V7wCSGQSOhnVxI9cdG0310U
         Y/WJH7ttX195qVRKvFYZsF2lmM1aqwg1eA6xnSlZ2vgleW73epVM1EK6Dhz2oXnuNUQ3
         4dNhQ+k7Q6bpR2RpCunkRhc0OR8EX1UiTUS+ghRrgK3jSnfAGGmdDPeU6CMnsRxxEFbl
         xuR5j6K9VDsi9EN6VAKbRY6Smw//lj9BvuZMAg3LzflQ20yOSV8LD2I2Ff0a2mMu1XpX
         1mmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702436; x=1797307236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
        b=xXZqYdBrLOzBeLttgStgfYu3DzhlJWKblgFl5fG4pggZ9hMs2frsy1QH6PuhmJkETa
         X2fabzreesTAwYos9qoAsgjBxH8r2WqlXJ/UTgSsAkzCDlyBy5esLkWHJJUMGkfuyQsg
         jxSgbPIdk+odoc7fLLbUc3c6blSDHkmMEqch7poMCX6TR2YgcIohUKmAQeUw03qR9mpj
         Ph8kOWlEGXlLexktWQJ3lbp7E1iA1K/FMlhyTMyZ9o0jpxYqu0WcROB3xod6pQbcbgls
         NjIYGY2P9gpJWQQ9ojwfOoP4XvJ2sqr6tRJlqZKK4pLpLCuSSeJ2U+sCIZZbFVkU9RQT
         WQxQ==
X-Forwarded-Encrypted: i=1; AL+hErEryUNSPqZM/eQ7VUI9mJqOOf3upe6i5Q+MoZES23ag76EpYYpqgIFvnq96Xu4y8PzWwlKY1ImZTdf7zHSYEvJFHcCd@vger.kernel.org
X-Gm-Message-State: AB4q+uFetiQJ2KOlukbMiB0iJ646jzBc7bRMcBn1S16o8asTYQap1mzf
	EofIYRGqZRDRHoGNglG/saxyWtN+TcWaEkBK46kladPW+SzHXRhY2cD9Yiv3PQ==
X-Gm-Gg: AZFdTZdzZ1qL6DO04S3FHfA4PruV8x5y6k2X/KcPoh8eYJvtz3nQAGG9/qGiA9ij8c4
	K7iCWHQRIkGVaUcuztIWE4ZagCKQ9ijLVagxjmc2ruut1f15u2/IlE9TVSKTksOVFE5ZPLyMBJ+
	4H7Rmq0Y0+b5X6AaSXeAN1+kbV2wU8yMxsmiK/TNUtcRP1kGItonyL5ERGuO+ZPLS1Xrv3zeOsa
	Cwx5d9HZpHSdt3SrVyppEP+NEJRmWfrmzX9r4CgxyIfXUqfIuynmOnhkaQkgJQP0AWxY6HHrJM0
	Jwn0/PXFFsvy+IA+Jz9rKdsKuyaUQ8skgCGlDy+8cfEj/rldLSOM2J9I3MAy/8wLIT46fx63vhI
	lXmg6rCR73ZuMLFJMfmnAf9OpZPMGXQlqdoqQWiHiinf+Li9nME2trAVU+JuLdqhWUM0d9MuguN
	+eHuswdqYE8ztAj5Xl8nn9aFfhSapsEgFT2rxSPnoI6cPsP44YfYc2Ls24RZW8bPkECyoKS+1pm
	TP6FONan2yMPtOefEGxAWUipceInDXclzZLBXZoArU4Xt1PcBNzZp1ItUK3hqNZsab1OCWBtMMN
	Udk7MeODSAkDshju53X3AhegGSfD1neg++XRVsrqjXdnbDHPnl9cvKO2G1zUUlPzDYQRvrGYB4z
	BbcmAZnaNEa9u5XggZ5zhwl+VYKIkLQ==
X-Received: by 2002:a05:7300:ce11:b0:386:a3fe:44de with SMTP id 5a478bee46e88-3875219f969mr11775707eec.28.1796702436148;
        Mon, 07 Dec 2026 20:00:36 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:35 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on resume
Date: Mon,  7 Dec 2026 20:00:32 -0800
Message-ID: <179667650888.19611.669806648057608354.wujie-hpt-v6-3@gmail.com>
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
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
Content-Transfer-Encoding: 7bit

I found that HPT firmware handles the profile across s2idle: it keeps
performance on AC and selects balanced if I unplug the charger during
sleep. I observed both cases with the resume profile writes disabled.

Add a quirk to let such models keep the firmware-selected profile.
Existing models continue to restore the saved profile.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 50369251a8c3039b2f41fece34647b8b20d646a5..5300dd1245f6fb3649676bd8b6ab0136ab2284ac 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -118,6 +118,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -586,8 +587,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	/* Skip event device, firmware-managed profiles, or missing saved state */
+	if (!data->pp_dev || data->quirks->skip_profile_restore ||
+	    !data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
