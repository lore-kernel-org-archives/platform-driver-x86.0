Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199925;
	b=u0CNkOyEVq9k+PF7np+hhBCKA5/tW2uOJ9BkAiZjX4ip+qj3uVnXL5+4FAROCsc+1qUW
	 XO9NJYwWF5k/U00BVijv7Z0w8hCEyqB3T4GD3+6/lHxlMYABmw18NI9X4EKmzisdImrr2
	 698IZUWqss69J0ngVC8Lx/eYw8rM8mWN351NIUaJlHZN2Dx2Hd1n7St1cL7tMCeZuh/+o
	 qp3BOHc4v3wHaZ7tqIDSkRlyi84r7EMVumalJjwsqFX88HT+BXtexpFTdAAKHj9BdBBxK
	 /KdezRdOrQ9QSyrT7kpAUfofiZiAhNyV+HSzsxEpiZoXBfZ1NwSy0MOHmP6MBnvTGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
	b=UzraFmVqo5LBByOJ+QCJhmcAP7PTACBhVSswjQ2vR+Lk0RIDWEAzbCq6QxkLoELeDjwq
	 CDp2WeDHhzcxoskNxdH7H2p8Drh736ewhZ/1FwfkqvcMRLVgTg+vLHBCcqYdtQzKneBH5
	 JtjM7LzhUOLti2sa9M5kDLHO6jqWntTTEiSwyoedzk/f5/rJvZ/7EjHTdprfevDcGSWfz
	 FsbCZR4vyM8bkfNRnW64396GtLzNPl5jxWRg8zi/sGeimVTNNk9bYUpWlBMkl/3KTeZ70
	 WIUiQRPiO54kYscoB1guJiEWMTT/9pvLNVocuoi5k3T/HEjodBN2mr21wXiTh611aJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riLlxsq1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6158606A32E
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 22:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6158606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riLlxsq1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so2439731eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 14:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199924; x=1797804724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
        b=riLlxsq1AHexJfgx7if4nQThhpGnmCx7bhnZMvZJIz18KDZlks0fpoePBYHhvNBl5l
         ZQrFJRHaJTFs650IqyAlQV2B8/Le4qoFmcj4B/Mz27MlQRepsACYv8lawZmX2p+zFDGL
         hF/lDuX9oR0GhX/xfpx5lh2XpMgxubEGMuwC6LgIw4+EpAM6+dZMxbcNzCqcBci3QYcw
         PTod282raAQqAZJXAOcNCpa54851E/ihxHGiNxI0Ih+Myn8WqEdcX88B6C/aJUxwhaKm
         n9lvSszGfwr0vi30agwazloc4ArDe0UYWPQcglv3OfIgoFWLoS44oR6mRuOd7HQIk2RF
         hieQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199924; x=1797804724;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
        b=KhmvEAY0FJYBeiFwlqvpYSAMN/vz97Xi8VnoCYktNdrSViuwW9OxfuX//Una4EozT7
         SiNbFCblWZDnJJSQ8CGFVEcU9zMdOMt0/XYQUpD8B0U5kG38B+xz2aEdwuTKnhPBtCEj
         1Gpp/U0dACEb60BJHezquZQCVI3ymq3BHlgyKlaoJyZfpsa5mVj2PS563HNx1DgrWgWw
         PfLJ5XL6lvli53LM8qNJ9pEgNTHr1SihhlGDXedpt+IKODPxCQK9cE1AmHhAsGiaLrWV
         AFFssIBfjit2Qf005UBXLtQWZUtXY0Iwpk6Cn2gZq6tABs0NFTEIw27Lb8CZ7Ff3wmOK
         sLAg==
X-Forwarded-Encrypted: i=1; AL+hErF0BfXfstVUehOEDtxacr4gZ9hpxz/WL50JoE5s99wDG81BheozmAacuuFS5NcNJpnHkChUogIa+Z7DqQ8MjMbgCaHH@vger.kernel.org
X-Gm-Message-State: AB4q+uEytX+JAFPew31MFK5SobRYSCFehXG0Z24NDvawE5Xn088L0tCo
	tlXp/UQb8ja5joy0SOfiKViJ6YPovJ2CpghX7wBIXx8f42U+Qw53tDj1
X-Gm-Gg: AZFdTZfQK5ytDVziO9lTqGLZofk5gUDKf30Zdsz3g9qz0h6674iZybYQSIJe7o1G537
	DEoNnikyJFfypIlR2OCvcb2NfS6wnqKdLIuZaeJCucSJiHrksr3Z3LAwB050mCZ+EO7/cZBJC5t
	dT4TVRyoUrZ1/1SthmBIf3iYDWu1XiXaNXDOUdfHfdyBliDzdmNjQmV4VyJ5ycovmvRhc5FkipA
	ha2cqaZGG5TxBkk+wUqfOLltxVIVmPu6aN/Ip68FL91dU3a8QkpFXuWP2dtkk6bF3kldbpXb8X/
	4NXEfY8fZkrPMA5g/rjVe7e/pz8RJDuDv0re2oo8iCQm9pB18CIWM2Ra2lMr2EJ3Ixk0OPa0py9
	DAvOV15UDE9Hp3kdRkTTX1Ub1772UvGU19JjFKEp1iwFIP/L4Gjjkw7/Ky1+Kz1LHmMwqYyxo3p
	ZnQA7rIPFzm2ZNlgCwpqPXj1UhDIMTFx2xAWNzHQrnQbKC0lXuaNdcG8j4N18R1c3a+3XT9w69A
	5qlQfKU1mjXTGZp4h7LCqqA5u7AGePRe6h1tVpCk50LUTQApOgYCfLjPvBpghg+DAutrFxgMm8v
	tflrbwKo7H9modYFSiH/zG6m46hn3VX3vQot5RMAEXYwNacSfhAXJQ5p315/duJq9a9TLlL7P9d
	2+BD1ficNUAuT2YU4ZwlSS9kPyNFChQ==
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr7704405eec.4.1797199923952;
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on resume
Date: Sun, 13 Dec 2026 14:12:00 -0800
Message-ID: <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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

I tested s2idle on my WUJIE15 PRO with profile restoration disabled.
The firmware kept the laptop in performance mode when I left the
charger plugged in. When I unplugged it during sleep, the firmware
switched to balanced.

Restoring the old profile could undo that switch. Add a quirk to
leave the choice to the firmware and notify userspace on resume
even if there's no WMI event.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 3b62b8d4d949ec4d30ff3a9d79dcae8d9116a397..a524bdbb95ad6f96f2f815e0fef7cc492956ccfe 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -116,6 +116,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -563,8 +564,7 @@ static int bitland_mifs_wmi_suspend(struct device *dev)
 	enum platform_profile_option profile;
 	int ret;
 
-	/* Skip event device */
-	if (!data->pp_dev)
+	if (!data->pp_dev || data->quirks->skip_profile_restore)
 		return 0;
 
 	ret = laptop_profile_get(data->pp_dev, &profile);
@@ -584,8 +584,16 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	if (!data->pp_dev)
+		return 0;
+
+	if (data->quirks->skip_profile_restore) {
+		/* The firmware may have changed the profile during sleep. */
+		platform_profile_notify(data->pp_dev);
+		return 0;
+	}
+
+	if (!data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
