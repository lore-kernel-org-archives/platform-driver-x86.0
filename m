Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668504;
	b=WXIsgfgwEO94cnHTEzdHMvWaI5qiGb3gI87cWVQaIkyMa7UBU15C3xlVKsjZ/HBtnTND
	 0auaQ46CN16kXtOl8I8kHAQc9lAx6pPUZ7Sw6vyWwETZiiK0Ylq6la770MXh2BedvMdkf
	 gl1jIkAz9s4bw0g3rIUAzXw1UtFMvmC2PgaZ8bDS1x+nKVL+MB7h8hlHkEHP5bfKwqpsb
	 bTEd14Q1FzydgUYZ7I9mlsDj8ixI6ncdOPnxZ3dETTMOItYM2n7ztEprTQs7E/dfcEa0c
	 TvYUJX6Y4OVnb+vlDYUamMUhP/Jmm24EXsYv+HTsdVP5Lnek5Ggts0jw45sDm18yB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
	b=0aYl32i/cG6Fi7b6i7SX3oXTV7pkwFtnZl6eBdKDuXvenW7oi3OSAMP8cUPZsYAOEaAS
	 Tk4DJeuumRJhqbUlnhVUTuX6yvsCxpPckj0rxHA4zs4Ve7NvP9HG1Ufm0uwDqwLLc4pxE
	 ckLb9IAw5H424j91N8q2CK2O1hq1YX4DfQPzAoAbsUkvBjfqcgJR4Cedug/FIrg3KvuQH
	 O02EGvWfiDB4U+lHSMM1EJgEZyMum4JwsMXZelNUntl/bM70/AWfzfnvFkvQGEYRou/mP
	 LiTACZYb2y54PCl+RZ6UktTfN4sEgoonzUcJiGanEeFSqVHwN7b7kfU4xMEjLJrW1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A777E606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A777E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so20747555ad.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668503; x=1798273303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=TdiCgsky6QY0s0RKTvSIzc2odpeweCXnrHCKRfMc4HO3hnRTYF9mg5Hadp9/iW/+va
         xDEUxOUYjkCNPU77YVD2HcWKO+D0kIFA12+dbo2AHR86jckxfn3a/eQZSEJqBzGN58G+
         V2RQlWy12UfWCkRi+NtshmYBVQX4BrkJt2I16xQp4xRYuT20h0jMV8UEJMx94r//wYI/
         M9B+atKEP59XI6lLBhbQwwVELIERc9CSSRCE1K3mfsuDnBja+X3s+5viHsyqpNq3vZ1e
         KPex31YA7MIKcrFdIbjjmEdszq+83uWBq4CrYw73qoSK2s8y+HqIy6MDNd/MJLzt1/ZT
         f94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668503; x=1798273303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=CkKnlWF7k6xRL6xG05P6Udokejo3rhHltD90aWd8kx0W8bXbIWCvv82pt2e/3GK0Y9
         pATcN3hxcnY3l+Ct7ymxJdpwIw28PbYzRZuq7DtwN1pzUhPD0PjlSbnao5rmWEja8OVu
         fZwP9z+ymTnB6uH/ACAW7taSXf2YYzyLbfQtMIw1U1ePCryT0O/trFAPsg7f/J98t980
         7zeGhTYYa/CZA5FO+QvIvXzYKefB+xP5rbiRLnvKNQzV14Bl8auVppFYnhl67JN6giY1
         2c2zlhc7lUAnrUDs1+wS/iFSawVlUx7zALP4h6m0ZHs8mlrGnic84/BTZkWOhiACE5Ce
         fr4Q==
X-Gm-Message-State: AB4q+uF79J3qyWT6xf1KRPW1x0uLaweXtCaTdr7ZHohfZ8ZEWe3d4PNc
	+dScDuheuZKflIj/KbYaIpzeHn/RLxAvhXpSyzT9AkDuPerxHqivOJc3G8wXTbOeSc9S035ECXh
	8AA==
X-Gm-Gg: AZFdTZcZyKr1M68Ou/Krqnl0GvPQM8yOHFRiaKMdlPMNjDYlVdNAYV1xiwAlAAJ93mt
	6fyTxn/kZhJGfOJNjP1s30oxZnh14xrFgV94WcdRYpYR6WnWcQRpoqcsLrV2nYoMFMzcteOJF/w
	y3fcgbPmTwkYUP/ILoa1wq6FTqBBfdrupC8aDe0fIvUnH9nWFD5AlO80BjsOlOGAdXokvWSiM3W
	5O1P8MCEGsySGmW3E947t+BWrdPvvS410kIrAa8Mc5NlauZ9F6ZZ0FfEE3xUFcpoEDgieXdhdah
	WjexTa+YMYizmmJ+vS3T3wjD+G7/GV/V23UD1LS1FlGG2Nj/u28KYKNxq781p/ZN1BwvtN3QBk3
	4eD2d1qXPnEA8KRGPjRzvrhx2KTTMCJX1k2c+fO2W7O+tP6b4kqOp0S20DDg5OHtq3UKdURVb02
	D4z9q6ZMelVZPeqmMlBfg9lZ8I3FH3E6q5YKn1h4QQH+5zsFe+S6bsScIwyq9I6Spx2MymehVnr
	9J7J2DugjcGTrqzp18H4/tSYuKTUP7XlIK078s5opFHPtll35FQ+M+zT5WWjsHMoYPQknvet4gY
	u5gMnN7eMd5lEVzObqhI81BBUrERqGbZM1z8CBfMrGpovCl3ttcrTU3SCIc=
X-Received: by 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr8452145ad.38.1797668502940;
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm6967465ad.55.2026.12.19.00.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
From: l1za0.sec@gmail.com
To: srinivas.pandruvada@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: ISST: validate CLOS only when setting association
Date: Sat, 19 Dec 2026 16:21:19 +0800
Message-Id: <20261219082119.729292-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The CLOS field is output for get-association requests. Checking its
incoming value rejects callers that leave the output field uninitialized.
Restrict this validation to set requests.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clos id")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
--- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
@@ -762,7 +762,7 @@
 		if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
 			return -EFAULT;
 
-		if (clos_assoc.clos > SST_MAX_CLOS)
+		if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
 			return -EINVAL;
 
 		if (clos_assoc.socket_id >= topology_max_packages())

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
