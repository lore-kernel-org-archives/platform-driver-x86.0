Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267071;
	b=Ne+h+DY1cMI9oKviWMwvDrIaqcn7RcraI/i1nEGYj6lcwFZRB7J9KYkEw3g5eIc8Hb1L
	 2gx6f0c5Lk505dx3KVJVd3l4BfVJWCIBh63ehgngiuzvKHoyW/LXrA/x50MuFg2J8ODYd
	 QgtevMTWCFADQOlP669su3rFQnbw2xxD4TIQ6xRZxR9CmA4oMeGYPAl88uDjBtYo9AhvQ
	 7JkOWqvUuY+C5RRVs0YzZ6zPyyxR7uzcwGE88aanUze4FBg/zYd4MdMV5P6S2z6PFZErF
	 oCf0xKBztP8KCEd4/3EQOfX3U/3ZsYqTgFm/1HtKh871E5NkHOalg8U37mfS4xyVEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
	b=sBv6+NT/BXqyfYEopNXXfRr55mPb6CMdQbuSnes0L2PkZr8KtIWu304jMphNNCwkdn4K
	 SdoLN8J8JlDUYxV+jKnOSQrSDwTLCNP9f0n/BQRs6L1A7BbZb4MmAdGZ8jN2alGaHTzvG
	 VFsgud03SjV0g58q+6f6DFuQiNpeGdrJLxqLYpv9i0nWyilifGgPAWmLreocM6M31CJe5
	 eV0yMuvj4PZWccNOhmNZwRqxn0/9j3k9z5KHZgkZJbelyVZqFeBWhkXMnQiKnrtRNV7kY
	 WzBiJgAR/HBHjGu0rJ8+D8vD6L7Lap8PPISVCME5cXOUIrtROy4jwzMTC8R2kETczlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AW/hTRAp";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE6B606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 16:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE6B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW/hTRAp
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2190267a91.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267070; x=1797871870; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
        b=AW/hTRAp73QwKkCXumlA0M+p6wLVGVvc1um+iLryw/UEXbWUFFRv3++5eiILAefrvn
         mJ9SRCFDvaM0IUzdPV3dvn90on19K9XpiFq9lO005yP2LyZVE2200MidE7mKhyCIcRvH
         X+14AIghoolcQJhIZGjTzONOzXMLgweDvuzHaP4DgU/ESd8E6oUk3MS/HRL7QFMIiDGR
         zrtuFfFEW0nY5GedLAWkIzdZrMX2Y5yT2DVy7nkREz+/UNXUTk8Qx5/Q9rvmh40gxl1V
         onngwDX1rf+F9I0nTgdZbGOTLhdGQKI525fETqHIvFAVHnttgdCasSF98CggDWtIossI
         5WDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267070; x=1797871870;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
        b=ZAMgWxN6AQxyuM4gxdX5yWBF4ZWH+fJ2DhhzulgP8Erl3dommHoF5qrPDoaevi1GgP
         ph7K/kU/S/BTmUKbEqQKGVpq7auO6NbTXJS/iElAwIkcYXmnZbW2xXIpjVSV0/OYBahR
         MKnvOZ4sNpvR1cQzarEIKpErV9j8Gr8k1mr9e5w9II2gnyfPjovQ8nxppfxscM7dnsy+
         J9VvBydmvdPXjS+rjFBE/ejOgpt3mi3GjIjh3CjMvDM/A5VcbFpE8bBUHtI+Ph3M5qiC
         I1xGEw9r6Vm2OkcpNNkUVlrt195d91VW/hgybwOwz8oSn3jW3VOAdmwCErGssJl6GDZF
         ntXg==
X-Forwarded-Encrypted: i=1; AL+hErGi5K2Ygx/c+smPlJzZWI7cur/4awB926ja6BFDuFqZgFxj8XywRUR3dXpyhrScV/01K05wQuDeTs4NsmtCT3GOknsz@vger.kernel.org
X-Gm-Message-State: AB4q+uGlTD80V6hQ99AdB1SBkKuiwUVRVCYQzhU6UssuJtI+HOkaxAVR
	y7mugk5164nyBpS3gvAfEjOcEx1wqpBoOsRHVQWFXHLekxFmtTp8Lfj1
X-Gm-Gg: AZFdTZdYdRZy8Iu6b98uohxg8cdQPE/EURHb63hXsb/Sn19bp+ZvcvgXiZYemarGwfg
	gWsCRLBvHUUhc/BXGGv88DfET4GidqhC1y3DVd/4CFQeqM5zwEr/WwfEHJHVRRBrw0loRBc3vyS
	aypt2vkzjRvFvjfWmcMq+9kB4lWTSmBzRKnczhAK173raU/jNxDo7i0mXi2m2CWq9Z5aKqs4MiJ
	rfEdNsbLIw2eXNjU4fFSkrQGluwTpn744ZgZZJgJn1+fh4m3TX6o7hgQamHTfYn1AziUBR5NGac
	aWFZBD2wb4tdNxHmKvZDQID0CJl8anWZWwSOQ9Wx+pgv1xTox9FLEZ/r9Eqli3ruPsnB0MhMpD3
	VKvopLdnPIKVCE+HYKK9rvC7lyB7WQxMYlLZD+mDMrWnCeShZvHl6+AVf+To28KTdxj/w4kjoI+
	90FHvoSAebyZTatse55W/mRWf6AP+02U30mmh8SuacjOcoUEoiTPVrEjAuJoXPrvJn/ux2kcxFA
	DxnvyKKx87NQiaFEcuzYmEVdMy0vEio/RUCQleBMFzgQ9i0oTI+buR/Tw9UTbff1F3xjIRXCBwX
	CsUG8NB5QGyquOGOrSLeMh3n0jbx/Yq0gvgcUQSPBTCUDUtQ//W0BJkOgmaQiQQKtzbzkQckEmC
	xtZcy3GMU4GDBZkVFgIpGEzRdSbizw9Fg/mQ=
X-Received: by 2002:a17:90b:4486:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3b8ea026df9mr5610670a91.54.1797267070437;
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5760d7sm780216a91.8.2026.12.14.08.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, Hans de Goede <hansg@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] platform: arm64: huawei-gaokun-ec: Fix short
 transfers and PAN ACK masks
Date: Tue, 15 Dec 2026 01:44:05 +0900
Message-ID: <179726664515.526.14845185906678747991.gaokun-ec-reply@gmail.com>
In-Reply-To: <8c71e397-afee-2c84-28b5-0efe54a51813@linux.intel.com>
References:
 <CA+m4KrDv0-69kXyM-q3kK1O3dnbadWwDH=s+yH_7uEvVJsj2ow@mail.gmail.com>
 <8c71e397-afee-2c84-28b5-0efe54a51813@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SGkgSWxwbywKClRoYW5rcyBmb3IgZmxhZ2dpbmcgdGhpcy4gSSByZXByb2R1Y2VkIHRoZSBmYWls
dXJlIHdpdGggYm90aCBwYXRjaGVzCmZyb20gdGhlIHBsYXRmb3JtLWRyaXZlci14ODYgYXJjaGl2
ZS4gVGhlIGRpZmYgLS1naXQgaGVhZGVycyB3ZXJlCnNwbGl0IGFjcm9zcyB0d28gbGluZXMuIFNv
cnJ5IGZvciB0aGUgYnJva2VuIHN1Ym1pc3Npb24uCgpJJ20gcmVzZW5kaW5nIHRoZSBzaG9ydCBJ
MkMgdHJhbnNmZXIgZml4IG9uIGl0cyBvd24gYXMgdjMsIHdpdGgKUGVuZ3l1J3MgUmV2aWV3ZWQt
YnkuIEkgY2hlY2tlZCB0aGF0IHRoZSBvdXRnb2luZyBtZXNzYWdlIGFwcGxpZXMKd2l0aCBnaXQg
YW0uCgpJJ20gZHJvcHBpbmcgcGF0Y2ggMi8yIGJlY2F1c2UgY29tbWl0IGEwNTQ0OTNkZWJiNiAo
InVzYjogdHlwZWM6CnVjc2k6IGdhb2t1bjogVmFsaWRhdGUgcG9ydCB1cGRhdGVzIGJlZm9yZSBh
Y2tub3dsZWRnaW5nIHRoZW0iKSBpbgp1c2ItbmV4dCBhbHJlYWR5IGZpeGVzIHRoZSBuZWdhdGl2
ZSBzaGlmdC4gVGhlIFVDU0kgZHJpdmVyIG5vdwpwYXNzZXMgYSB2YWxpZGF0ZWQgcG9ydCBtYXNr
IG9yIHplcm8gdG8gdGhlIEVDIHdyaXRlci4KCmh0dHBzOi8va2VybmVsLmdvb2dsZXNvdXJjZS5j
b20vcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L2dyZWdraC91c2IvKy9hMDU0NDkzZGViYjZhN2U2
NzRjZWFmYmRkZTQ0MjY1ZDdmNTBkNjY5CgpUaGFua3MsCkxlZSBZb3VuZ2pvb24K
