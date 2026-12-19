Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640283;
	b=baBwpgFsK3gaTha1iYWvu2Q8N7N2oonRo6VwCc7nbqQIhsDGn8ZRulMWVv0ZpirPIsWS
	 Yfh1M9SqsXwyfLb63RLGUYTMUXBMJ3sUgsxzpH/G1LPOIhC1cZ/uccqtmJ2SxbsXmdeZG
	 04i5acKJ4rHBz3C52R+PoZAk6iaH0hIlGWnI2ltgtnPAOesGFAXPZp4xor2e9fGOnZ8hT
	 DWlyc8KtzzIicDpPK9S76QdWidTRRNubz470KIozLpZeZKv2mhE895aTXNMIVi7zt8KyM
	 KZsnAe8eGRSHVbJaaLTjyXm5lvK89cLzp2k0ALuQbRbF1gDaBHCPoeRGM+H8ySteMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
	b=CVycYeWCg/+5266B8+xZP8e5gpikcsiKjQHJk4Froh/N8qNx3SPN1OIUy5ImvoWp7mOn
	 uYvJPmSRP9IGOABeaE5TJ82mpQnjnaCTSfkTa2TzpGwmzN1qlGe1RxiL0d0/ZCmRIMt5A
	 3bDlrAhhCrPKpT/pa9pLwKJMC4tFU6NaeTCmB2rgGFqcaiK2g1pzaqfKqEJBr6DH1r+sb
	 PjTub6plTK7tJWelfcfNpA8uKBjCa3PoyFzwYLHE5HXva6I8S0T3erIlkADVGqcRfVA6S
	 IBWMJv4z06wFrBNlfXL1GZDftpx9BKylAoHAnyJmepdi4Q5up0LoCV2bWpiYb00wGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kra5LLar;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4E8606A334
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 00:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kra5LLar
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so4077270eec.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 16:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640282; x=1798245082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
        b=Kra5LLarTuy16wZ0x6aR5iERC97+C0fEDGUITcRz2fAUDwZRmBG15Pcu6wlVFf0KaW
         M/kapDzTJtCnLmzOyixZ4C9xPs5czdVIUdAWvgJILoBdoX/uEsTnYhiOicFBz5DuFDtP
         QeEwEdvJSqbp4jwCeRMkA4aFyQ9OGZKHXom2FzNozEWAft7cRDKc5XmOcvYDIHTMoiXe
         gz8iBip65MGAQDwjgyWcZW1SPboHXGgt/ugHb7a2TwRvn618FAb89Eh4d1cqqjT0hwZb
         WVFDK2/0Lp2PuW48PL8jexbnujzBUkYzQRYCKhV3rx8EO2laymxA8bxKvPxfHSi+XJhi
         FLng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640282; x=1798245082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
        b=1lPdF2IiJG3hV2GvgEP11dH6KstaZC21X6m4kW++a+AbxS3nq56bBl+tZyzuZaCT//
         NTJu0wNjXYAKg14VlcscYLlJWChJDJ8lL/Cu7E30cLIulDgZ4hgTP5xz+IZ/cPc6O5yZ
         OgHe4OvcIPSpuAyByWDA9rxrBel6V6OClqUTHei9dIZfNVRVOelxmjk4G1qtHbcs7nU5
         9qmyNPrNTmAoqqVV5D/zIzUlFqAv23ldQ7s2ItAhPdjdFzJxtK93+GKl8gg+tOmxRHTo
         kqW4Uu74B5aSXWtRT3S8b7KTt1kn6QO6kh/Ni1ecxaA3YtbWR3gY34cwb19tyTjIodpd
         kAXA==
X-Forwarded-Encrypted: i=1; AL+hErHSEEd+DGFG06qeVh8aHK7sD908nOkj4vBFIWKEqjBs3RP14sznFfCS+oM4CcpsPb/claGHCe/G9jUtjU4LQ+3+VrCA@vger.kernel.org
X-Gm-Message-State: AB4q+uF4JQoIQhl93p4gVCsv20scGVAXnGZ/k80/PFmIbrecUOT44Dq5
	+He8+iqNbXpPMTL5RS3HewO25zHgKLpw3NZHKfZOSOWcjxsH5NrENE4B4OpUNA==
X-Gm-Gg: AZFdTZdVnBA9kDhAy9o1I+ttRnLvvrcPhumM7VOsJ4AGDhxpd9ggJSIyIsrgX23ZyWa
	eVX+y0VyAmQuBj6Ga+FNg5L/kgrAW7P+jWWC9vMMJ+DcEt61zZAB9rznKCc7mvjDu3Yb+YaVLbR
	64jC1cOymlLY4pzMwTrhR41IXNeYHdROGrz6+YyYkKeDbWbLNC06jqLefepgnADRK7WZ7jAR2vj
	/Rs7kc/sypibeGtiR2psExjUqOatfFYn3KWbabYmYfpNfzZ+UrmSkTr1gqVNGrAGys+0YnUJLv8
	e+iDZD7Xq3NhnmJ8xOlSBJ+FKE96sqvC84WN80ylz2IJZGPFg4r8F16JtPN9A2QoEnHG/TfQ3ZO
	ddOQmZRXVe4XUyonzMSpFyKQWp1VyyHpPLl9ClU2rMyDJtdvJsJYHhBEBBhoDXFNVJ0HM76vcIq
	LCBDTvxmPrQaoXvaLdPhIzrP7xGW/TQx6O7LFgKkAhNnuomCWiejUZ9Zg9UFJyRpj12meEn4WGI
	4PqQxwt6dSgQ073aqbdLwBFZ++M8tyV4OBzCJKx01SEh2ZUk2tbICx2OqLuYnzKJKEVmSiJOgOb
	K74+FqdBItR/bLt+GzaHLMat8Aa77ZNmxdLmYhJhZ8QBd89LB4njuZOHgVO8BArIJBjH4BoNodX
	+iwcGkf0nuItq95PD2xRU
X-Received: by 2002:a05:7301:608:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a9a3a7586mr259412eec.24.1797640281758;
        Fri, 18 Dec 2026 16:31:21 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:21 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx (8A3D)
Date: Sat, 19 Dec 2026 05:59:04 +0530
Message-ID: <20261219002904.13466-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219002904.13466-1-nonameblank007@gmail.com>
References: <20261217211602.24441-1-nonameblank007@gmail.com>
 <20261219002904.13466-1-nonameblank007@gmail.com>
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

Victus 15-fb0xxx (8A3D) does not support the 0x29 query, causing severe
CPU power limiting after disconnecting and reconnecting the charger.

When this happens, the driver logs the following error:

[ +14.861905] hp_wmi: query 0x29 returned error 0x29
[  +0.000036] hp_wmi: Failed to actualize power limits: 41

On further investigation the firmware is managing power according to the
platform profile state. Fix this by adding 'no_power_limit_reset' to
victus_s_ec_board_quirks.

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 5fc6820c3cab..982cfae7f255 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -189,6 +189,7 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 
 static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
 	.fan_speed_auto_reapply	= true,
+	.no_power_limit_reset	= true,
 	.restore_on_resume	= true,
 };
 
-- 
2.56.1

