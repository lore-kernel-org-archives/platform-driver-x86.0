Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763466;
	b=teVv5sC1cak2Id0HjIfp0T/crc2G5cU7SG6983JfppTNLqEL/UD5QmPUlbkZbNHm8wYZ
	 GaAfLqPKm0votGcNWMoXpTEhvWuekcCdTrcQ7I+NLmOIq87OcTWxzEHdlebl7WkkG23CG
	 38SSgo0ks/0oJHuyWvUzdAe6askcbW0sQuUOYn1Qb/Glwoo3uM+alAnHvA1Sx2jgoPhWY
	 52tCwp9zJQMLqGTguvBkGaxeeDOnq5Q24ewVC3IgHeisGD7htAdykR66aVwmxBdbqSfQE
	 Vy780wImw2rHmjnoi2qnwsgP9gtIl6A0Dn992EwIQAMNv/+X9D2EtOS3qImq/kEotkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
	b=jHy7OwFG4pDDIBQGDbgG4w0CNY1DzyXuDS2DnufgIS3wVxnSGxeTEirmK1AfXNdNJcZQ
	 o2WdrfSfGUtbJgRyCF2VfhQibI7G36EZ+IQNqkDIR21TcKlotm9oU1Bh5GxVi+X9t9VCi
	 nZFRsrwxG9fzKpMxEl4s+V9+N+Q/4Nrx8bdsBMfdjtuBj6MHRGS4iKvTlqX0TB3tNNmwJ
	 F/UMvOXaYtJWXFQnRmETO/Th5RN5Twl14W9x5aMO9vtIUnxgJ8YaPF+9WsN3uXOgbqufx
	 B09sXgdn49b/eOM7+l4URnXqnYcwF1dc3KJPi9/TZgLEmmqZC7mtPGEnHBR8NXEQhKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7lrgc+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91EA606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 20:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7lrgc+X
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c553fbacdfbso6185966b.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 12:57:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763464; cv=none;
        d=google.com; s=arc-20260327;
        b=Ft8Ct+VkO0fDo2QlVfM9xdm+3LRL++e3WbKRMRG/9VL8OM1lB+cwCmSFCei/C0gKSs
         kDzuYffGTjOnivI1eop7lLslOM47ij8XlWvTOdRuEi0MZnB9GTl6k1PRXb2BUF+yCSNY
         wk41sgXNrbvJjUXuuKqRXtSMhRKEqdxZVQM0wmkzBJBFnhG+qtKCP81GMxOMD1340mWc
         f/QOJhgsVeRHWpsTfMsgvTG8aKBcTv7yUqrl5boxUPKl2EDdC+Rj2Xj2QJGSeqMvdL6N
         EXfe0ogSspJ3/oWx5M9CSrRbDDnwnY+C1nbBMeP3C9bia/vMvMBb3sT6a2maP4I18K7U
         giIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        fh=V1ItYJ8PmMz3wcepUFfVoYfEUnYHf/DyTBrJOMHnccc=;
        b=gNT06iLDotfw6Xan5OLuLS3oSTy5UF9QY7ywZ5KKKWXOEUzt+q6txBMHXZbt9nsswJ
         /34XRob2vqqID/zs+tpmpxVtuy2GiDSD3a+iGDTo2tbGk+itxT8fwrormzAglHHpM+BK
         ORPfxQJYIxUUMEVDuY+gZG6uHVcNXt2P7ktSAedz1KsWwplR157tcf//Ryd9WjtCYnDl
         VUavODLMq6HoPvWh5iUiYOirmlZ6YXVnWk+S1cdtcwOsZNUNx99WQvOeypk6Je/kqtYN
         mkXODDjsUUE7uOOoBefy9G5zojCuVxrA4YPErmPysY6QgJ3CcCkiZv7hselFXO/5EJ1+
         SH+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763464; x=1797368264; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        b=D7lrgc+X2iUGkfOawhj6zPDue/TMoiGrGwOhfPEidcmCE1/L/ZAzoO7Sxu6DmUcgmf
         5W9XXJ5WkvkGkMO09IBAE78h6LT9uWrli8/jF3vK6WI0r9TuZ50E6KAageClJij81Cvz
         SNnpgy519JUtDgW1tt3i+XDP9X68ef46K13BR8tzu14+diNeYn/oK5yr6pxtRoUNweVt
         0uZkglWQJt34GNcGs8jzARXWK+0xK0qZERySYGl+lW/0RzPSmh0Tqw0u5Cwzy52LhnyT
         1yZgE7aDkIb4/Z2zOT6CbEvk5jiON9ZeVxlnfDr1S3+0DdSNmwUwy2jkVtdAz5HNXlqH
         v4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763464; x=1797368264;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        b=FrP5zvh2BnFJ/Tm/T4LJbnIcWViYYrrJbZcjjgQMFffDqAoEFgUBHtsRmDY7NmAsKx
         xf+eLCJ/lONfJ9rgGPICsU42edOULj0YCr6eskuF4y3Ery//x8i1+m0RdSxooRa3SqRY
         IAXp0/gkdP2QLXY9rxXlXXrLHi/scUggQuEm4rav1jztRP3aeu5gAN9gfou/rQoERd+3
         0Gs3Kv4Vcw9fr8f46Z7fF8d4ucqJp75TUSoGbb1Bh7Sa+8EzRaH09EnreLHLFn2WL226
         Zv+bvTqR0cK0Bp1kqku9ZZL2WFbnGTxRJiCnQZGzkCfuZrkqIgBjzLkc2b6ZCQqH6hmC
         ul5Q==
X-Gm-Message-State: APuU4Z9W7PZ3cacB4HGGVip9t0AtYqySEmNpI8vqWtD2OPpxC00j4s0c
	1WB9eHvvQCNlwsurQs3DpmqHk63VZwPdjmf8IbpYHzn31fmMAJ3zbJ3kA/4azTehocSy1SI7tpI
	8eGCfToBVEdBVkdDc0Aei8kbpw9XzAKs=
X-Gm-Gg: AZFdTZet63a4s4kFC6r/YLvFhEqy2swSiLUlYTlKSk66trxDlBztzb61ULLGfZ0LBjR
	iIjVJ/g+xrGGJvp/qNl11D8uZN3Tqe6Hj1/nlsBeBUAvxurXS3hIzbuaxdAFCHV+LuhiUNih5vG
	9sT1AiTAREwEewFZ9KIbj06Cs4k/KoNxwPMwjZK1791VOlwiWQ79fEkpgYSh+2cOoTM3sBUYL8B
	QzG8V637THsqZVfFslIWo8ECi439aqBoHhZ67WGZ8J/c4UQ3ZL1LL3bOEOSjeKSb6YY0H4mwvMz
	B5jh4NN0JqPsDqoFLgidlTXTBE1aNyOkv9CI1+wkioFcWog2EnslsaTxtNh9N5dprho8ArONT7f
	/uL2pHjFs9IhIefn5qVVE4RxkCfXq4Ohe9TUWKkn0To0X4g6/SgBEqh7/pqjC4PRoHqixyFXCkQ
	/H4fongkmXe1BIV9qCTdNrgwnDNTfh3rIhbXHV+AzTdBXbarQK3x3Vpyo6Pl+Jhw==
X-Received: by 2002:a17:906:9f8e:b0:c55:84b3:c731 with SMTP id
 a640c23a62f3a-c5595f7b18bmr55799666b.17.1796763463872; Tue, 08 Dec 2026
 12:57:43 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 12:57:43 -0800
In-Reply-To: <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info> <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info> <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com> <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Radhey Kalra <radheykalra901@gmail.com>
Date: Tue, 8 Dec 2026 12:57:43 -0800
X-Gm-Features: Aa3M54rwujBImpksuEn5PwKnBeWPZQD9m0FDTYXP-48carRHsa3kgXSoakaxuFM
Message-ID: <CAJ5VyXKg=pxR=vDPZJhPMpTmZY47ec8tD+_4=Ku3XyZ7vqVneA@mail.gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: nonameblank007@gmail.com, alex22_7@hotmail.com, regressions@leemhuis.info, 
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 01:23:24 +0530, Sourav Nayak wrote:
> Could you and Radhey test this change on your setups and confirm if
> it preserves the existing profile across module load?

Tested, and moving thermal_profile_setup() before hp_wmi_hwmon_init()
preserves the profile on my 8A3D.

Setup: Victus 15-fb0xxx (8A3D), BIOS F.22, Ryzen 5 5600H,
7.3.8 (CachyOS), AC only (no battery). Built v7.3.8 hp-wmi.c
out-of-tree with v4 1/2, v4 2/2, and the 2026-10-25 power-limit
patch, loaded via rmmod/insmod. power-profiles-daemon was stopped
and TLP is not in use.

For each row I set the profile via platform_profile, reloaded the
module, and read platform_profile and EC 0x95 two seconds after load.
Each row was run for two loads; both loads gave the same result:

  Before load          without reorder      with reorder
  performance (0x01)   low-power (0x03)     performance (0x01)
  balanced    (0x00)   low-power (0x03)     balanced    (0x00)
  low-power   (0x03)   low-power (0x03)     low-power   (0x03)

For comparison, unpatched v7.3.8 logs "Unknown EC layout for board
8A3D. Thermal profile readback will be disabled" and sets 0x95 to
0x00 on load, even from performance (0x01).

Suspend/resume was not tested. For the reordered patch in v5:

Tested-by: Radhey Kalra <radheykalra901@gmail.com>

Thanks,
Radhey
