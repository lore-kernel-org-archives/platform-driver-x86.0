Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723053;
	b=YvqW3+zNYWt2Ae58b7m6zYeVcl7LA4dnQNopwkxe4QYPCXWXCknNJ5MVA0wfKC71T0gH
	 sBRY+TVnQYBLF+XgPpwgxNpqDN61t1n0Zfn1sTKJjXHQ/QbfBt/vEQurCZwW4fvLFlPjU
	 UTMomWtlIupNQMBonK9yuHEWYc3QA+38HJb1FBcoCPKfU1hmGcpA9dpGnMnoG2P1qXeUp
	 nYidFPxfY41lIQa1aOzIdSMRduSSuWL/EBqmNYIbVxTwT//PfXPt+X0DJmx06+mtqg1mW
	 tSMvGpYUw1i21eMlieDyTAUgb1nx89OxdQx30ffrABfwlIuYwwvp37dafBw6vKe7ZTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
	b=4qAW3l/Dzbp3kMnfLt54xANK9CXzaBRc2yu0h38ow47tIaxI2CxA+aH5f9pggGipX/9e
	 0CS4cGABHTlCaA40FWwHDpZ8GgruRITib8jVKMF4IF1GhMzO/sHhO4obmWsk2WqFhq9H4
	 77AG6U/WQF/t803sCSxBKDVe9WfCy9cTikkuGznEzxpGdBddVMyZVyAZlklHJfyK90ISz
	 YgZY9CX4MDddLMRREBbAf1DYHUnJ6rFVUIUlE29hmdGZ9bvgH2c2JXrszYBVI0OwUaKyX
	 466VOiIHDzL7E+WzSXs/hs4QGGJ/x9yOcg85Ml89h70eRhyYaat8EJhimHOc9vwrD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zG21Ca/T";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F7B606A333
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 23:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG21Ca/T
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so301678f8f.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 15:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723052; x=1798327852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=zG21Ca/T8rzinAyWAcrJ4er7xSa6sczO4kwbmprzgZTuPL9l9ZgtJNJ6KX0NzLKJXS
         Bqpo2gdCUADlWlfUDvjssNMX4x5Hi4/5ieuUwJ7tJNiTDuZn4UdjJZTUVFMABHb7NElu
         dZwJlLjEwNDBqZLSTjoxZamUZCZvWyGCqQgEe8rYcn5IKVBLPZsy4BlJ36uzewEHi/vb
         ZN5GUTxRCdVjDJpdzgxw0DQZpLnXX2DivvvwyNX7wsqj15VrIiouhjFwdG2U6X8VYiDs
         X/t1BQPy7OUobGFNXAk8K5QUEfGQD07BD2/eDpmbOP36ZlytnmkhPOgu1MgFLz4F3Owm
         ccEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723052; x=1798327852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=g7vvhAOF0cbyVHjPiKT4XkLb8p8gSXiT07MtWdN6tpppptQq8F588a6VkskleSMJpX
         iptS887mNDh7WUhvkN2Rk4EOqKbKxa1NZ27WBggeO7nDBGXRoVUCjXY4s13t1t7n6tRD
         0gxyQbmd9qTukdGMCmeLyklfPKrwmpf/RG42zSyx80otM+rMA+pOsfuytsBdPW1tUMKF
         5DO3XP8bBMDTh4brKtxUKGS4fCSfAfYgzutS0yuSmDBSo6ngGlzSMJ1kPFUAMw7lIxQg
         oYxqglV9wbar8XLLi2APLDvv+DxgYgO1cQEvxxgJ45Yq0ar2DtsolNAUlKwzXW5QJ6Rs
         wrOQ==
X-Gm-Message-State: AB4q+uGv5HMK+f6HzWLgWdoCMNCSKa4QMebcRZ4maIqkSb8MHWJ1Gja8
	2D+MwNmCiPIF+GMkC2YQoXgkyllLUkEQ4ZibsijcdfNVXIdX0Q6tBa3J
X-Gm-Gg: AZFdTZcg7Cn9+yfWxARJZ/Pvc2/36zR2niIgH3Ik54NzaicCn31sly15ZG/o5ICtZ+M
	JADFzddzFoP045zWmXeBrIt4tkrcSgagXoBc1dcdMNCz1VSW9tv/s7tRUjk8VGD/zKVNhKsWUsu
	alv39jsltkAdcZPODZon47WwGMjY10Bq6bZQJFlJCMsiMIRVBqDhpzNV0LJ4f4572xlfP9pCCrC
	2izSal38uEOOSCRVYQ1ayOk8lCy3fzbFzjf5rXO5dURIy4/OY/oAJuxFpbaQbePxUS44+fmfCmv
	/NQAHGBqkI5fkz+KHVDFUG9H20FkzN4SFxLwBoQtyQLhPEvGJbMQAj8UEHfDHriH+8zh9rLcTpV
	QNcJA7wdxzIQJuHbqKQ3zFJc6PO1OfJiGz04auFAPRDCCdU29tZ6+tcvzMsXApkdd04v6ajw/tI
	XC+KTwV37xxT+9Ej6qUvjkRudX/acz5Jx2nAwqTRJwGi6t9H5kePe/4ROmxmr/GftEND8FkVCGC
	6iyEBuvSyRwuJ9IcxknO6pyPjQiLPq9ylNQsFYCWJVuuyzGjEq+7btkq5ic5mwYFKBRkq88366Z
	NYo2IQUK2QoGocB1hWkyqGtLPiM5dSDiiHfNhhsearKIsmEUJTdBzChzf7xGOtye1xttIJuc7QK
	sdQ3lUz8og3Kq202i5jnI
X-Received: by 2002:a05:600c:5397:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bdb256894fmr49864305e9.21.1797723051802;
        Sat, 19 Dec 2026 15:30:51 -0800 (PST)
Received: from localhost.localdomain ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm102155875e9.0.2026.12.19.15.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:30:51 -0800 (PST)
From: Luc Bertho <luc.bertho.kernel@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wsa+renesas@sang-engineering.com,
	Luc Bertho <luc.bertho.kernel@gmail.com>
Subject: [PATCH] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Date: Sun, 20 Dec 2026 00:30:47 +0100
Message-Id: <20261219233047.38564-1-luc.bertho.kernel@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
the LIS3LV02D accelerometer. This enables proper sensor initialization
and functionality on this model.

Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>
---
--- a/drivers/platform/x86/dell/dell-lis3lv02d.c
+++ b/drivers/platform/x86/dell/dell-lis3lv02d.c
@@ -37,6 +37,7 @@
 	 */
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5250",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5450",     0x29),
+	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5510",     0x1d),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5550",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440 ATG", 0x29),

