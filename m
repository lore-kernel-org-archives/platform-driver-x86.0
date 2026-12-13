Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199922;
	b=bM19+Qe6Nym1aQKmrJ3kWBtudx2uDxSBDLb6n2mbHo5CbWukYOE43tWAK+wEMc7rS1tk
	 5PJsRgGg6T/cP81dER83sGcp/hJDl1yrsNWW1+xeqc5LGm6GCLU5yxEZvaJ8IWjQZKQ/J
	 SiEwt4o93F3+EfhNaNaaOdnemovlQCzxkeKfCTDtktraPle3jQcxgNOw3q0rfTRCTe4S/
	 2dXHEFeEXk3hUtWv8RSHrp4srznAhRuW29MQOKsfo+zvebRGlXuTSJ0Y11aBOcn+QrCv6
	 A5iUUL+wcWs1sk1Tz2j0xCw4CtOs46NIF1rhIy+vqn1O9rMosVeLtNGzJZfi4KKsU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
	b=Dw+Be+pA6y4Hpc4imj4Kuj3vmSuXcCE+56m4d3j1QAFMcBdqI6UCP5jSiQo58TrxDzoI
	 Hs8c0Do9Xu6+NCIxZbvvvTl7wGY2JC1oW6Pk6zBXO/1u3aoLSNNt2x8FZzPxIw2z+jGa7
	 NFo+hOyw538qTjK+v/PPN4cVOv+/opw90kCdg8iJnlQT3w1/IAUsOafEc7ZBDykxtAs8N
	 /yllUr4gB3fAKMByvJL726ixffsB+eX568WRewnCSdIqF8S/zXXho13DPQMXOSBmGKRRa
	 LPbD++vmLM9mobzlq91HQahvVyAwkCSIH0pWmUvc3Cf9Zww+7JEPN3GqttXE/puFj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to+cUVCE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320AE606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 22:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320AE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to+cUVCE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso4027829eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 14:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199921; x=1797804721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
        b=to+cUVCEnWsItigxWylKIKCtzzkUEO1AVfMbIwZD2HJ/xs204RhAg1z8dFxnfB9C9O
         f0lwQFt7MUn8vSIiXOkNiNpX52cJls7YeUrKlvK/iOZ07RF7icD9pPqKC0ODwS2sa4EB
         mVidMvpu4RwOChpntnlSFdwr0O0qutM2r3DQ1MmfrqQvP0kXpFh8fCzZznSdFiMCNWOx
         Ko9pZ1BpOmIrwDaF67ARBKTXnTQsuYxHBj02sB5M6PJsoJ9MMNea5NvlesPI2aAFQ1Mh
         OIeJXPhzTW4eTAjsJK0cxAfehHq01QlYeOSoyakrHL9FvAS4C6w7tXtuMcflvMRfLXTV
         1e0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199921; x=1797804721;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Eor0QI687+dFwVUO8tIe5DOiUfTc4LXNpZM6A0TEDI=;
        b=00rKYjSatGAKt6eVf94QEw6Zw9e9iTYkfBw1DHxsz9/DA9uWkINKJK/X9J8hQV9UR6
         AXd5qd6FleI8vWaCiskiCccHQD11yReOJp1cFejwbnbOABIeb3GXLM6PLmt4PfSmKGV9
         11cZh7yGRR8F7D1Qbk6vrcMPd4JpiY3hKNrIDoJvgXDDAF/cPx8LDe4okGMlTzsgovDc
         j5SoWZXFm31YreJlHt5Jolo6hzahRjxLp0yQIu5baVSbDCdjXVT2RAYydjMG0LbBqqew
         gxc6htXM079z8P0mOx/fZ+TXhmExokZU8lSTFCzDLHFtsR82YFIrx972MLUYjvmCdl+j
         h7ag==
X-Forwarded-Encrypted: i=1; AL+hErE2kUygjkFQcIs/xdIl/S0UFoWBdGLHrxueSLtUlr/CiWl5ShBbz781GG9eAVZeJ7Tcz+etCCNY7ZEKQZ4FOto5urOa@vger.kernel.org
X-Gm-Message-State: AB4q+uEbeqOL29MLmJ+Ne8kalAWMekoLS9ZJTT7a6u7TcyivxeNP2em/
	RhB7dja8fzQQXiaZz9OxnrJ7KYspaQ/L1+VNqIVS0moBhdpk2R1t27oH
X-Gm-Gg: AZFdTZe6goumBvcqWke1kqvtv3BayyzxmkwaMRbZBF1zzH62Jp8FVGtAfAnB6lIpUiR
	o09w2rnt0yvu8rFG4GF7KcXB9H3BGKCtkzzKZ1CulIirXicCzF9bDzU/IAsJL1PxLZewu2vqG1l
	3BG7Zo0Bb/xOvljIF3ac3nUDSSiGc5HLTPFBsNGJJ2xBPmPzlAThZXot9iSVUUTVt3mGiU+l5hn
	1ir967LjKiIb4mOIEurKNTMUKKHyfJ2C/rNxjgxiLYR0uj2FejfUclUDo4axrfekBLTHqA6+5Od
	Uxt5k1R4MjpDl3mYgPGdQlqqfXmMFFGAGlwKpIbhuzmtE20W7SctLPPwq193mAQLYElF+JQmxOP
	Ngaj1hb8kLTcaukVQI0qFD0R2mt/QI6Rzi/NMBjWBc0SuXHrQpo1hjepAjKcMbmen14J/XUaKP3
	7EZmOQEyqz94nbgmHKLQLeEpYGNAN3JnKmwvQmbIyyPf9gW51qNeIzBbB+3UJJv5HEmwWH4Ja4p
	OK3D3AyvSnYXGJawICWhPgGpZcPRJdc98xuMu3gcp2EQaARJ7DFCcwKO4jyGH28Eaf2flSal2W7
	O72zOixeSRGfC5rjn6b/6ZtFOcj9HQ0/x57JHeAO4nO0CYc0CXCWBqLKW5AXoYxioWCzAz4bD/B
	rnaiHvVRbZoWYTWg8Hr2FsYzOUqQZ/A==
X-Received: by 2002:a05:7300:80c7:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389fc90ac61mr5185937eec.7.1797199921077;
        Sun, 13 Dec 2026 14:12:01 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:00 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 13 Dec 2026 14:11:57 -0800
Message-ID: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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

Hi Ilpo and Mingyou,

Thanks for taking a look. I went with Sashiko's suggestion to use
.is_visible() for hwmon.

On HPT, I also dropped the profile read on suspend and added a
notification on resume.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 142 +++++++++++++++++++++---
 1 file changed, 128 insertions(+), 14 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
