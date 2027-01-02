Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798868451;
	b=3YZXKRIp132ZgF1u8MxhYSqAsTfS6KWoo6Gq6PTI65IY39wEq/DFFXPPZNqQHDfQclu0
	 kh14FRFBI2+TFWzDULkgrFag9gLN9ecmt3BUH9FVMWEJcssq2QGKx7yEtaP2yLG62HN6U
	 kBl02PLnb66XbZObrBUuVPpv8m3NUhy61ajgWDTJAfqo5dRSPn9ihXBklkYFSsYf9imhP
	 wk3JWjuedXp/A9Ekm2sxdnQ0FVA7X6AG91rAgQCbZITSiQxMH2SBnURwkSsrNWJR4ZesW
	 kZtyQBdlkN9180H/IDZ7FWiTnpXrPcMCEhK+JYnF09nYpRe1IoI+B5Ou+lxNoUucdbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=2JSMEIlzen4eDJB1ldGTd4Hh8p2shIHVu16lfIbQK6Q=;
	b=IP5NZcTndp+OvupbEmpJCdyUMFAcJ25Z1oQ3plLuI0AtbCcorMIHSPd4gYxSwWiuBKfD
	 Y7tpdDNUfT1xHXbztSUoMmL/+CkgaMQAjyAhjoglJrgW09xdRGgXo9NfHulb+IC++m0Sk
	 LzB8FhsbyJuy9G8BgmY/kqnFSt1pOkAagGR8HwBFHxZn8FbbyBjPAQd2wc3WuPaK7I6y+
	 sfIdzuZfY/fBd/d2kolVTkG1HGwd/zCrGJl0M3ye9AAEqhPRs6OqY42zeLtkvtQN6ck1z
	 w1Nat/KdrHO9mcjaSmo2h30gNYSi0fU6EiDD8Bh2lwBOHT1Wa1zU+XLbLAkaZqkN8aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dQewh+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F74E606A684
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 05:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F74E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dQewh+M
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5863053fbfdso5602383b6e.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 21:40:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798868450; cv=none;
        d=google.com; s=arc-20260327;
        b=Cwqy0t9KNj0dy3Elwbg8VieIPq3Ib3/okoZgejlt0GTAhwwsl7BgAsPmttt02tW1Mp
         zueIhE6sa4zgDjU23bb2CaSZAD7QZnWP0WUCvdFq2BC7393IGZSDIBq/HzQ6w13LbF3F
         lg39vD24JT7HFF46v726E+51nk9hdB7UZwfRqzNeDQHNCKHDqz+xuP8B3qpGCaxP+N2C
         K8S788vEBj2UHtmiPb0vL5K8KfsQCHGC4/dCTq1QRLi4Q8DP8eq+E4XE10lsYc1v1f5K
         ijlzfx/Pr0ZtgXFQb0kC/pP5EMk+0ZS26hOaacpVN0gNeBdGXLWieOG9tS76skIhq+9i
         5OHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=2JSMEIlzen4eDJB1ldGTd4Hh8p2shIHVu16lfIbQK6Q=;
        fh=8uwOtSJ5tm7bSTRpsf1HDcUYLlQcTAiLkAD37VtONfo=;
        b=VOXJSf9/DoWxx60VkLdj0oVsf5BlUX4+klmERdAFeLZ0DwFqqecWFvPN5Me0yL8U/E
         xQOOs5s1A59gSvCGsqFCKWwOlW2twPAPgLowwu/ZD34Rl3E89DjgYsZs6nIZv1/h3m7P
         ZgACpu3BlFetJwU/D0QBJbiU2osyIVxwHK2ecZ2sDzi/e33WLpgA3G92mFA+LkYzOYyH
         N6ycHK3Fe9Qx9q8qFHSdQpd6nT34nOmbAlwM5BCV6ovB1wYjpN8IbAn2nKfwshiiZG4E
         ArX5YKgZNJrB10Nbm36xJKLhfv9B2H1fbuzmCmFBHJ7Dw1G0RjMI9Tsosgmp7JB6SAPv
         2cSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798868450; x=1799473250; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JSMEIlzen4eDJB1ldGTd4Hh8p2shIHVu16lfIbQK6Q=;
        b=0dQewh+MdBUoleVAjvTW2ifZOSwlOzSirxJrkB2A96gcQT+vbOiWwPKip/zsuLCo+6
         6DnWSUDnHUX3+odKd2uZcOmu6PHnK3OoQRs1qd/HpumbtnTPupxBisCLyfYfbB1iqdgj
         oe+cqF2GzRyeItfLFe8qFsJdivE3JBDMOChL1kVGvdeTMI7nf6dXxtF3R046E9Mo/XEq
         m6nZVZw3/Q+YKaxwgubIRVSudzHPCGBGYNwfpewYHXH02KY0UIX/lsUVt5ThhIQvvzhG
         y4RUE2sXkw8bGN8SC16DUMC9CW0RuZJhGDAXEW+ozoDdx3caFA1hNVZ1u317BYhZLCC0
         4Kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798868450; x=1799473250;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2JSMEIlzen4eDJB1ldGTd4Hh8p2shIHVu16lfIbQK6Q=;
        b=MpbZsNLQzQGtxLbe+uwJQt/cy3nPOOkExPmVg29JnKaxxHu0/kAheF6Q7/1dra2kf5
         F1UBTJol0fIbSTfgwbXU8w38LyexA8AK1wvzkt8pzQNh8eyCHKqFzTQMzdSG3Hmp6Qlm
         WDMPpU9ZbLaxAsu+gXfmqa5DgmKYQeVDrff5KvhcjGkRDZeShOKl26ltr/YJ93aHgn2n
         YRGzz+Sx1KD6WnRM1QJ7BsY9SgGIHjoiapLL+QsPRLQSWTl5VFMMt+aUv+aU7F3/dZmi
         9hhb+CuFVy6kizoDHWc7z9A2tj1bjwjSTSPeY57VEjnOep/gQ0L8RdopV5j/ya7TBZkY
         EGlQ==
X-Forwarded-Encrypted: i=1; AL+hErGoaWprpzMfLcEXQmB1HmKDoG7QpdNq9VIwdD9ISIkyEAqRt6T+jqNjsX0Bujpo/B+YFB+UO4AjUU8haAfIbnfS/7mI@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ2rB9/V251G+KsAx8ITzOZFSt7KF4xUDdmSoXb3ktSo1E7PPM
	lBKsQa7APgmGvS2eEHXKe6DZ0wN4hRupVX24w5oCQd7MJLJAeLr+Rr+vjwE1jTm6ycATu6fXEEO
	xaw7vxKw6OP+/A3y3cfe4suYsOrRZBJY=
X-Gm-Gg: AZFdTZeOMncl9JYYfl8/NPAMssXzQXFGNdgpA6zzRCBmg+uMALFvkFj4aje6gBJvxY+
	Qm96ubvHPWN45c0XGqsKELmgKV5SDP57ZSMbP2H1y4GmbBtk3oPDMuAyBaxp7o8hMst7kCpvGKz
	eykcKJDYGPuGbFmRX9ugvPl2wOdEJYQ4IGCzu3Uk9OPkeRgKgIJgvC8jdVp/+Js+nP7BDbY43YC
	cn/iL7paIP/W6NA8X4ncd2Mp5RCOCsGqHoorLFU+q9zRrvXosbs9Lkp/OSD5p77Rj/LRgCga9Z8
	TkA/pf70uhB9Hy9EerHFb31qfOmA/QZ3DYRXWI2VRQdRLLnI+qJapkZm4xIcKUOct9o8pDdEekq
	s5gO+bKKFAONuCb6EuAHn7BfL9lONB5phGVZRY+CzVveXq/umWQISnmopu0n/dPN1vliuoF1swJ
	2NKw==
X-Received: by 2002:a05:6808:6714:b0:595:7102:f471 with SMTP id
 5614622812f47-5957102f7e8mr12364579b6e.0.1798868449893; Fri, 01 Jan 2027
 21:40:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 21:40:49 -0800
In-Reply-To: <azgnVQS7oO7Pz-p_@qby-laptop>
References: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
 <20270101-b4-tm2107-v2-v2-2-61f924defe97@gmail.com> <azgnVQS7oO7Pz-p_@qby-laptop>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiatao Shen <qq2524715857@gmail.com>
Date: Fri, 1 Jan 2027 21:40:49 -0800
X-Gm-Features: Aa3M54oaXnHknrdftKZsiRqXZ8L2u9cGbWUKi7Xu5giUebg7UZxL5xfZ_l1LaTg
Message-ID: <CABSrMegEEqR9pD2i6Yb-CW7qtrOiRALjD53wnaH8gFGSUu-L=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] platform/x86: bitland-mifs-wmi: use EC/ACPI
 thermal profile backend on TM2107
To: Mingyou Chen <qby140326@gmail.com>, qq2524715857@gmail.com, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Matias Civadda <matias.civadda2342001@gmail.com>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> The driver is designed to be general, you said ec_acpi_profile here
> but hardcoded TM2107 paths in the subsequent logic.

Good point. I've refactored this locally for v3 to use a data-driven
`struct bitland_ec_profile_config` in `bitland_mifs_quirks` (and the
same `struct bitland_ec_kbd_config` pattern for patch 3/3), resolving
the ACPI methods/field relative to `ec_get_handle()` so there are no
hardcoded TM2107 paths in the helpers and the handles are guaranteed to
belong to `first_ec`.

I'll also fix two other bugs in v3: keeping the EC write after
`bitland_pp_check_capability()` in `bitland_profile_set()` so the AC
check stays intact, and rolling back the EC register if `set_method`
fails. Will wait a bit for any comments from Ilpo/Hans/Matias before
sending v3.
