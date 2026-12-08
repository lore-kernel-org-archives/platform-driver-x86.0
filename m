Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727453;
	b=peYwY/unZCM7LDyYhWYt4TtL5E7ayTTmz7GX6w8Lnehm3m0CUo9zoNFZtB7/RvJDya6f
	 1vCYSpLoERYMHfNC+5QUzGjUvi1XhZQV/u04HFqV7hNPftCTmnLqj9MVvBBJbBsoDQHlq
	 r1IeH7/UbAV6DUQaP5cJiMiPd4LjDU2YX44O2yAW23rM8f3PSq60dGzb4kILAyJ05vMoy
	 AKcqex1CRxV7q1oge7UgVbWJfNuxnEJaTUfksyQxLdZFHXwlpNtTgyoFIhyhZrmm4A3iK
	 5s67X61y3JiWYWJ4loxxMRhczp9vpA8W6cYMfJfp0tW3a1wYWhGUXhtXJEuaRk5Y20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
	b=JW0O5llT/3vHUImI5tna348Zkkkq8ERnJt2diV9V92fZqWxV+T2Kj0Ad6gKV3tSasdKg
	 LEoUE+4q41YQWCHfPz2s7/jnS986DiwDKmrGMrEJomXk23NHr7Ovlx8tTCDBo5EdmBIRO
	 IYaOL7nArWDiCYna+tTMivEYBJHS43AX8NwpEk2oqH5ArSqvcENwMq0R90Q55OmPZ0f+5
	 VgtpZ/7wsYlDxpZRAfdQj1/vG6gjCac2YdkDS25PstZhY318aO/07X65SYmUI9HIuHYIk
	 O0+UJwYZfRXct8Hwf4oshfnlG0Mp9MEGx4SpFB9+9xMUmgv0u/x6qgqgcg1jaGLLm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTrHXr+A;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68053606A333
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 10:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTrHXr+A
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1992591b3a.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 02:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727453; x=1797332253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
        b=lTrHXr+AsGTvf3dHwkIlNMN8hJItKvVRYM/N/wFk5UTJmQaDZUYRDFZRUo1R6Fga6U
         KpB6LTA5uTNbTtHI7BNwD2DGDxD9iiT8eGnd8E2yfie+g9zXzv/z9yb7WEANQjAMh4KF
         f9NM4xqAGevx4RooSapuszUB0yKoE0ukGiR8Ub2yhRrXxHE0VdEYH3FYrPa1PeiMAGED
         9YOE1lU59FpfdeWZODALKnsTgHHbMSNLtYVWu2i6Hb5cQ6p4nI7tAQ+TLMB5iVAE/ltt
         HEQgB26kq+m+9FCWn2OR3+KXElZNqiuiK56hy6Vpr2FybYjJgO8Fv5J5bvClmH19FkgO
         U+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727453; x=1797332253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
        b=W9+J1M1rhOrkjkTJGu8Z62gyGr0qJ/y58Kcvi1HSLaxFG0LuJk94zHmsn6/hHi8e7W
         YqAsZq5HbmP8XiF1TpvmQlFyUeNoVfXBMPDM9ZpUCDeBQv84DlPtYCu3ev/TfDdABTHn
         NNspPuJTxKAzpFlkTP2MBLahLW2OU35+wjVhaRUCDRgG8n0ojMEUB7cCexSeABPqmiVw
         NBB5me6DAc3fdr0AVhS5pZGHKpBfbesrM+ityU0SED+R8VWhEDn4v12/Bee2gWoVBhtl
         DiIPGKC7FzjiVqt77Cn3U3xOctrs56wAumAzarE96OE5e+7MpeXCzsHuSXaFUe+PU9W4
         d+Rg==
X-Gm-Message-State: APuU4Z+2k2D+JLvB1XtMQj0FEnRukPyteZ8LsmzCS8pVDHVCAqTzPCE0
	qq8aYyK0fGUxCL2P1j1+tVb+d4Vpzt92tUW4l/9ae774aebhVcY/jJ1k
X-Gm-Gg: AZFdTZcJN+MwNGrsohHOebuoBi5cnjywxR5hBjcy1fMcz0xCcHlMcw3yS4fzFw6ujYE
	1MTmyfc0ZEe6cLKITzJV/kbnzhJvxlHUnWAxr1F85+205/OX5iqU99EOFY0VqMfuTjQjDwaAhZc
	2mbPiqwqYUxPGn/BT5Wx3f286e/KsKJ3tA1h3Z/vSzvIkVK1pUH+gvcmNzR9iiWRLDlLJUjWtV6
	ZJViQlm+sha99+uhYO3x3/vE0A3VcqPP1nkdvDrzPQgE3T2woBQ+LxafiO87I3ac0ZqiSZmxf9g
	UG/MYdMqOJT3LsIpn20jm1vr1Iwhn6So9q+b/EEe6TBoGoV873p/7WMlvBQFhFmsRVlm0bfQVy9
	ljDF6pQOTNNCPRB4gzHfd20gQwlUZicNe2K1I1vIBuoK/eksUG93PJKQWBFrlHaYpA2Xa6b6CGv
	HSvlebfsn4gnLjt9sisXpBFlAqJyrNOsQHozExvupMBNwui4mFI7g0coZuuf29TxrSqtwQJpp0y
	clLnyYEv+MFm2gg02f8uawcrTDeNeaewN7O1fMAKfMt/UgWaQ7pQrg9MYAi9mzhsLNH+WaG6Syb
	QuKgoACenA+XSnVPiaNvvvUpbzUI0pDFl0BQ6MnfeYuSn4X5IstOcNlTyyHNApES6UOgUghxp1l
	vC1Zv3qo=
X-Received: by 2002:a05:6a00:908e:b0:8e1:8f12:314f with SMTP id d2e1a72fcca58-8e18f123270mr6439058b3a.19.1796727452696;
        Tue, 08 Dec 2026 02:57:32 -0800 (PST)
Received: from ?IPV6:2409:40e2:165:757e:c6b5:1cec:51eb:a3be? ([2409:40e2:165:757e:c6b5:1cec:51eb:a3be])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm7518265b3a.45.2026.12.08.02.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:57:32 -0800 (PST)
Message-ID: <58666b3e-19bb-415e-b9db-8f53878a18de@gmail.com>
Date: Tue, 8 Dec 2026 16:27:27 +0530
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Thorsten Leemhuis <regressions@leemhuis.info>, Slex
 <alex22_7@hotmail.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 Radhey Kalra <radheykalra901@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
Content-Language: en-US
From: NonameBlank007 <nonameblank007@gmail.com>
In-Reply-To: <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 2:22 PM, Thorsten Leemhuis wrote:
> Not my area of expertise, but that sounds like something Sourav > Nayak tried to address with the patch "platform/x86: hp-wmi: fix >
power limit failure for Victus 15-fb0xxx (8A3D)": https:// >
lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/ > >
Could you give it a try (unless somebody soon shows up and telling > us
that I got this completely wrong)? > > Ciao, Thorsten
Hi Thorsten,

Just wanted to add to that 'it is in works', and I'm waiting for a
review. The changes do work, but those aren't merge worthy yet and work
isn't a single patch. 

It depends on: 

platform/x86: hp-wmi: fix platform profile values and fan freeze Victus
15-fb0xxx (8A3D): 

https://lore.kernel.org/all/20261123152917.14260-1-nonameblank007@gmail.com/

Regards, Sourav


