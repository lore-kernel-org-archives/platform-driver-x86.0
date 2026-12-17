Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542202;
	b=tvDEzOREU6W/wTFFbL12nL2nxLMPG1CX9ab4Cql+CYKERpE6++QTEBlrdR9epzBLx6MC
	 sFHCud1CSKhL6QkjjPyAOc164ldc0uNmtGv7LH++ItV9W1Z3x1c9hSuE/BT0VwgDChDlY
	 bbQrEeDNSEgRNTKKSZ7y4fuO/HViHes8kQCCkt6tn8cb0lqZD3z2wOtVogdRenOX65pK5
	 zw+tAVB7Eq+BX0fujuOmxtDG9FtRswqrjVfK6Grh168L95ul0wlq9mMqTAfkLe95a4IRR
	 mrz2otKTsLBseHLvoQMnKh64VA0BHFWjDqp7hl/tge8bs6BPrm+zt7guFx7C1nq+HWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
	b=uCoCqNB1b/XMO3bqX/HKouJnUEU1MbV+ULZgCnPC5+l4z8L8uoJKcuGB/ACXCI5jymai
	 yzOqPjSzFO3o2AeJL273KX/ezQg59uL9EEYp1Az/EQaK05jp671dkAaXpL4296OUCbX+Q
	 J6KY8C5cEG8MjTFGd/wDoGa+O6R2dbp21xVgONvgDfTL6snqgCdrxc+10apPPtWRmD+0+
	 7w/ZxefD5e3R2ZBOMgrIdLkdHawKtGEw1F/5+THcCIHJIGOINpsYaVzYw/BHPUQeIBS4/
	 GzbXxgMmOexgzqlM6XxbsaqtJ9/8e19yuU1faKAwRVlYJhsjM5We9zTKxhVJewtNkBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMz1rnAF;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72A3606A31D
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMz1rnAF
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so772330a91.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 13:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542201; x=1798147001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
        b=QMz1rnAFi7+uAyanvn7EqPbMdqd2LyngXoiaEbV38EegiEeyUAknNxabcF7wfaD7VY
         PLATSowHhXTJb7NGPSzi+CCtLmmXz3sx7GA3U13/SHyqMd0ymdVOwXy95XvKcDdDSSGA
         XoPZHoLGlRnvzw3tULLmxJFjHiQ2juCzdVqPhQRRTEIuWdkOSRGqO25F+ctu4gRbLDW6
         hcCzjjng40S5vMDaYTOeiHqt3muPShreg8/ZeN0l6fhb/GRSNl81RJl0EHLXSazmf+rx
         DNbLLtE0ye7s1HUpGOkZerz+Uaf7Yi3S1+JAg0OasfzM3g0rfW/+VVVG6x4A+rE3CENX
         F13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542201; x=1798147001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
        b=jXF/6oxtFqk7reYf+L9cGFNBOfZK92szK+57lCWipf/WtXP5T+LjSFbr51tKdu2knx
         RU86qXT1MKN5reXJtTOqqm0/ggsJrNAOz9p9TLwoNTotXomZA8BCctkzttugKznzUXll
         1CTmP4jsWAnUuX4CFHdteoJzdgb3jdgiNGzjbk8QKHUFVPP15N8kN6Qr8CpEZ5KwBUt2
         Bg1FYJrSKbsjd5z2ecEkc1IUi+nGeRVyyjPSbXvA3f77n7pGTDDXoAIhghtWDPh4mJ6U
         Fv4FpLuHKwljdo5KrUtOBGx7GaYyusH1koLN57SWcryYWhnjcUAdFLYnHtbHA16OEopZ
         JWjg==
X-Forwarded-Encrypted: i=1; AL+hErEdcl4W8shjWTyTf9K/lnCLydvTLnEWkTVl8EppIqplBM0NUoUhnf0zjYXjwyDIplAruf9KzkdmHtrGYrqDGKA5pI0R@vger.kernel.org
X-Gm-Message-State: AB4q+uGj4RomQKYX+BJsDWSI/swuoQjRA3NyoZCCGHthH8go2c2/2/Kw
	PsAAXbp49N0CzazSe1Cam1KXu4KKNmURtdwM6D0W5tbzCaB1Q+YyepHM
X-Gm-Gg: AZFdTZdAWzN5pZtmfm+F72RD0eOTZcfMjFpvfGbqn8drUxhhI1sUcQJ4Npn5MCaEtwG
	579dlyrHHRFHcsR03N1HHBlSs/CB+5fZCPG9BacjCdrNm2s8fpp/F+rref0m0E03vh6QbR9rChc
	pPq5W6d6sp3TY9/7/dwtjzioP9dRzbHKUoaeX0A3kzIp9coto7yZLeaUwXTw9JjGBGirapUYLGf
	0J3soP/Bm8lCbEPxkhADOkbNYD1pvVV5mAhmfNPTSJRr1INdPn0Qt9B2rV+mQlvcA9QDQEoKRLC
	yYadtYTDiBPIKfE/nGtUOaV9kkIIMa1WFH4vIdPzukXdbvtBIQW1/3bLVf/EIg0ZCRlGytz3qr1
	+rqD9vACkHVYj/sq4/mNvzLCx2PGKovWWLM0/cpjeHWR5aziYMU560disssqAvV+j79F3vi1veK
	E0+Kg+d36wpbIuwLZQrHV43Cp4wbShEVwlvKL/L9YFG7gN/vP9VRxCUXisuaR+FUNwwa1Y5JG4/
	uFVYpcSYRYxzQli5op+hw/6yqLzz2IpetX7Za+qnfZ71uAyCQ3/pqiK5TVmFvr0DHtaniXz/16k
	ORpR092Ufq5wEw8dWsTsryhyEvzU7BKL9HZxoUFWz2DPC+FXktdKSRoVM9K7A6rjvAeLOEFk
X-Received: by 2002:a17:90a:e7cd:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b96f55b4f5mr2442178a91.3.1797542200816;
        Thu, 17 Dec 2026 13:16:40 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:40 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 0/2] platform/x86: hp-wmi: fix power limit failure and introduce board specific quirks Victus 15-fb0xxx (8A3D)
Date: Fri, 18 Dec 2026 02:46:00 +0530
Message-ID: <20261217211602.24441-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261025073406.10085-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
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

v2 changes:
- drop dedicated victus_s_set_ec handoff and switch to flag 
  ("platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
  (8A3D)")
- introduce a dedicated quirk table 'hp_wmi_board_quirk_params'
  ("platform/x86: hp-wmi: introduce board specific quirk params")
- rebase to review-ilpo-next '14d4d49ed486' ("platform/asus: asus-wmi:
  Cycle platform profile on Fn+F (0x9d)")

Sourav Nayak (2):
  platform/x86: hp-wmi: introduce board specific quirk params
  platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
    (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 71 +++++++++++++++++++++-----------
 1 file changed, 47 insertions(+), 24 deletions(-)

-- 
2.56.1

