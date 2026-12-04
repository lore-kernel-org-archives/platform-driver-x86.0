Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386183;
	b=f/eOyN/G2ho1E9e93hVw65yFKEULGae7GmcuXHjkh5ArDY8/jZweKFDbK8F+oUcjg9tG
	 YxpiSH7cEKkqxGPheccpmIu9drUCiYcclGzByWK01mIUwG61g3TnpmQruZ6RS41HrpT4K
	 KlmM96GdR3gN4VTdorU/ShDruaV/qFL5N+CbfO1gCR13XqFeGdEG4V/aAuDVO24comUCf
	 UhJrEdCCFkxOD+os6qtN5r0DM8fj1YuF5Tf73jVc2xvYqyx6Xvf+NIS7ADHsELZEY0Syb
	 HP7uifzBeSuf+cgrAJaka4yHuiK6ttcTMLWAAtEV13402IfFI8kwFsiWIkOtME7bLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2KO2I2ptXpC0P+C8+E1sriWFY9UpE/LnAfCDBBsW1PY=;
	b=Yoiv+eDmcQDweD8M2P1cUlTQfbBg5NIussrSvtKBrnBKJcXmlYkLqrevr4RlAPzpFXaq
	 mSMYuLQBa9Vlm/dGmjmZf2j/kXFvelkOTqlAcvRbfzi9REa1iTj6QR8HHgHxlvgMknDQh
	 B0ijCH4KaRGv8DlWb1472DGlW13jxrQivufK7OTDagXwgwHykK21/eOtQeUzi0TVLiCXF
	 lxevk6ptZsbVlrfsKTX0PBTKz0GFy9em/c+KlULRKq+s7Xl/zMZHKl/GAu4BufZzXKevx
	 IIP/68Wq6laWFN7MXjli0G1rtcGTbXk3nUzaeL91a7KKx2y953QZwS7nxfDJqcNHIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCi0eHg3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6298606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 12:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6298606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCi0eHg3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so4186475e9.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 04:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796386181; x=1796990981; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2KO2I2ptXpC0P+C8+E1sriWFY9UpE/LnAfCDBBsW1PY=;
        b=XCi0eHg3IdU/inpUr/uClkE2Us9ShkdJtgpA2zRhycilSBw+lwuJewtZqGZcRJH4Sd
         y/SrRN2WlljPn3kxGrDbHQ3UstuWM1TR1ROUVznlrvWpKCtuXcaHndmrNYSjC9+V9mGp
         +GiLx4MP6+9+YzWSVmnsAENraZa8eziLaDprCN6Kao1Fz8h7nDNfXWox6bwDVaP8I1/9
         3EWmjeFqdVgy4uyyByq/ysTJ3+Y1TUf7qPW8TwQ6Pw8avvAB6QDwAVGWhsYBPpSVHPkW
         czXvx7PEsldwenu7j1FAeD8s2xmmVj5aKP+DmXqcKiPZiFW3v5RrNZKlcUJMuJXK0IPO
         iIXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386181; x=1796990981;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2KO2I2ptXpC0P+C8+E1sriWFY9UpE/LnAfCDBBsW1PY=;
        b=gt4ZwXVPDSPmFLltBJSRZNFQr4Zd7iUce+4biQyUaemQFnVT41WWSmcrd/94uRqBtw
         ilqniQCWVhy0WlleZ6jRj/hj+8KDwITsB3/tJ67axP145FMrg/P+CQHYM5p5lZz5zOIg
         LPD8aRnO7z4WXQgYUEAzRXfLCEx1Wsp/YJxqrYSRpogGt0d38FQwbJLAOom5y2P0+K3O
         AzBzf2uvAxWwnElRTSHUVPXGbsty7dWkhQoGI+1r9SjbyOhaeZI7tc4BzkBXjpwxvRmZ
         KUn08E7ZHMM9KDVJ+LlqA2gsGuiDDyiSWfFg9lwiowzE0ROcQ+gnssqZ+p1zqK4j95Ry
         40Mg==
X-Gm-Message-State: APuU4Z+gKtTIAnQUbVIgDcDBXnpe+88jITHoY6iOK73V8VLDJ0yHbhBO
	sueAyxXuaduiwvjw1fNW+xcuFVenjQdJYcc8eh5GPZxxA9NItD98aWbyTOYAeDlCl4Q=
X-Gm-Gg: AZFdTZfnHNm80sLRmGsxBM0qwytGpZq9WOztXzy0BUhVnXmGe1sXFyppX8AtTkqzRO5
	21rcSPxNLGd2smKaJE+adSqRNf4qdIQfvnwwQRQ+UfCxOUEXmw4K3ybvpZ1RulZjumw2EN4Lahx
	W1lAul822EPE/RWHcOvaJQcUD75mtyGK+S/DZIOD5yXg4LOzOfXAu5bCfChSEOF5Nl02nHjA4w7
	H96+6cbxC1M21/VKb8bVmxhKtwimOY0H9JIpTOwW20WfZtJL2b2SMqhluG0JRO26KVVHyCxJoSS
	8cVoCvxWRYJuAuoodANulZ33+IT296e8C1m2euR6jHdYRhkESQVPb9/AGLRY3wYhK7QfYGsrGHU
	Yqq9uBFCBPToU93OwhEiuXmXrZZrTFKRaiYsWHoYIWcLejk75UcHsn/ms3AyWyCck08/i3yZjrz
	LeimK9cu9kViMfvI29vLLRww4K4xOc7NDMEkZj/TN2df5IRBwtB4USMTTyV5e8TylYVGl3my760
	Q7pT4CREuxSiuhVlyL7XK6kr7vSEsry0NT8tGKaH18Ei0LbJrZMp6ZGTpsOjb+I6M1wSQxS3EJj
	hVRLrPXQVWwkHRNzm91xgVfQmSeo7EiaGzsg24gXnkHplWyjpxQM1b1y3BTdGjX58HVBfa7nnZt
	1Os0RzcCN
X-Received: by 2002:a05:600c:4746:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbeb8f8a2emr34972675e9.33.1796386180816;
        Fri, 04 Dec 2026 04:09:40 -0800 (PST)
Received: from [127.0.1.1] ([88.255.172.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm4055132f8f.4.2026.12.04.04.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:09:40 -0800 (PST)
From: Ahmed Efe =?utf-8?b?w5xubMO8dMO8cms=?= <ahmedefe2004@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: xi.pardee@linux.intel.com, irenic.rajneesh@gmail.com
Subject: intel_pmc_core: ADL/RPL PCH-S (0x7a0c) S0i2.0 blocked by CLKPART2_OFF
 and unnamed LPM_STATUS_0 bit 9
Date: Fri, 04 Dec 2026 15:09:39 +0300
Message-ID: <179638617961.45100.14640607005452275998@gmail.com>
In-Reply-To:
 <CAAH6nj4hWgrfS-uVhiyAqBVPbSC3-tsBaOTEPc6udCMy2ZUZWw@mail.gmail.com>
References:
 <CAAH6nj4hWgrfS-uVhiyAqBVPbSC3-tsBaOTEPc6udCMy2ZUZWw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

On a Raptor Lake HX laptop, s2idle never reaches SLP_S0. Two clock
requirements are never met, and I can't find what they depend on. I'd be
grateful for any pointer.

Platform
- HP OMEN 16-wf0xxx, i7-13700HX (06-bf-02), PCH device 0x7a0c (ADL/RPL PCH-S),
  Insyde BIOS F.30 (2026-03-30)
- Kernel 7.0.0-44-generic (Ubuntu), intel_pmc_core, s2idle (FADT LPS0=1)
- Only LPM mode 0 (S0i2.0) is enabled in the PEPD _DSM requirement buffer

Observation (60 s s2idle, RTC wake; Package C10 residency ~49 s of 60 s)
- slp_s0_residency_usec stays 0; S0i2.0 residency stays 0
- LPM_STATUS_0 = 0xf57dfdf4. The mode-0 required bits that are not met:
  - bit 1, CLKPART2_OFF_STS
  - bit 9, which has no name in adl_clocksource_status_map (bits 8 and 9
    are absent from the map)
- On MTL/ARL (mtl.c, arl.c) the same two bit positions of the clocksource
  status register are named AON3_OFF_STS (bit 1) and AON3_SPL_OFF_STS (bit 9).
  If the layout carried over, both blockers would be the same clock
  partition, which matches what I see: the two are always unmet together.
- All other mode-0 requirements are met. SPF_PGD0 was the last other
  missing bit; it is fixed by enabling PCI-PM L1.1/L1.2 on the r8169 link
  (see below).

Already ruled out (each in a separate s2idle measurement; CLKPART2 and
bit 9 were still unmet every time)
- All 19 PCH SRC clock outputs gated during LPS0 via the BIOS \SPCO method.
  Each output was also gated individually at boot; the devices on the
  output disappeared, but CLKPART2 still read 0.
- Both NVMe drives (PCIe L1.2 enabled at both ends of both links), and the
  dGPU in D3cold with its PEG clock gated
- Thunderbolt controller (its SRC clock output gated; no change)
- Ethernet unbound with the link disabled, CNVi Wi-Fi/BT with the BT core
  off via SBTE, CSME HECI unbound, GNA in D3, all radios blocked
- 8254 clock gating (ITSS PRC CGE8254 already 1)
- AC vs battery, display off/D3, PM timer, LTR ignore on all IPs
- Intel SoC Watch 2026.5 pch-slps0-dbg reports
  "Unsupported PCH Specifier (TGPLP-TGPH-ADPS-RPPS)" for this PCH and cannot
  sample during suspend, so it gave no further detail.

Questions
1. On ADL/RPL PCH-S, which clock domains or IPs must be quiescent for
   CLKPART2_OFF_STS to assert?
2. What is LPM_STATUS_0 bit 9 on this PCH, and could it be added to
   adl_clocksource_status_map?
3. Is a BIOS (FSP/PCH policy) setting known to keep CLKPART2 running?

Side note for others with r8169 on RPL-HX: SPF_PGD0 is reached only when
PCI-PM L1.1/L1.2 (not only ASPM L1.x) is enabled on the r8169 link. The
kernel silently ignores writes to link/l1_x_pcipm while the endpoint or
root port is in D3hot (both ports must be in D0). Setting power/control=on
before the write makes the write stick.

I can run any read-only diagnostics or test patches.

Thanks.
