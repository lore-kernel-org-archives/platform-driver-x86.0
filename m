Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728822;
	b=v7qYAiZhNtK/DpPJZYIZ8ToKy/qdBapDI3Y/jJkjQcc1i6Wcl1NMD3/4CTExPAomFaNz
	 vhRiUwc9IazXvaRJyOUJ8NFLnXJ+r+Jcvmiuz2DXgO87Uyh5fUUe6aUu/Doqwq0kK91+Y
	 AkGpygbfN/kLw7UKM7zQL/t8OumYr60g/wO5qOxxRGLSxDxlSN7v/RCIMfkAuagq8OW3+
	 v/6+eZzVxXxBUH0p0r8FDCfQNJ+L0iN6pvv5qHOvlSgEAMwLw/Nl7h+e6WEqN1K1V94wR
	 RtOjRYhdchYAavaaI4ARXhRmjbiVzmlRVxx2wbUbVsGl38GjiM3mO395tmPILO9QHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
	b=HOPp81S+XFp/STVoSoyWROIyBvydlyc5/3buGvrhUT5guu0ycUjO7ctjMsy5tCIjRpFD
	 GLG3QSWyTs09J6rRBsba7mrumbMBaQMsjGTppvZjse58Wsj/yRd5KhJr1/KWSvdeLWB4O
	 lHH/Ydor1ITpAUR+aVxXNyD6IK66/IUsBXNf5QBcrlUGo1gzVKS69bX3kzUkhJSdyJzT1
	 kNS+aDgvW5qW5u9Q1cPFSDFGjHg8aSUA+sil3G8dxO7HE9yxqXLiik7wpeFlE5DxRGP6D
	 2dFN1JfJ/qWJZscgyFcu9rZL4F7Jh0YLaOnHfWOOmGXT0UrmBWichLOvxaOoZUkPIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7C8WyL3;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB48606A32F
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 11:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7C8WyL3
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5484305ad.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 03:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728821; x=1797333621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
        b=B7C8WyL3jjzhKYbY+DEy0dGgHwlmID6DH1nYk7rq111kNlaWuMJ1ZsW3vSymfJPCXH
         366tXgRpHbb6IGdtHAxaPOE2NpvDbV8Vtc8W9ByTKERWXmBK4pQfUsVOc2bby0vA0nmU
         gm3guLiip0hrWCvNmdy0p8pBwcSnwahWOPx5eh7KgJKIVCz8RfUjTL0TAlKmi7WfPBNA
         4CGKqtraUE8fEYgAp4jMEl1cfDGZ5cEYiO1Bo8Cg/TUtX1k7AHX+m4Z1Fl7tYvHnzanI
         DR3dyTlhUGwjaWwYRALOzVfv5Ipj0TuzjX+rtizO3r9qTmMyA50cO82VtV+vqQqqjJ8M
         zCwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728821; x=1797333621;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
        b=x1FeyWs7OeEOusidFxLcfNl3vScRWMrfwPl+Boobhf4/yzcoVXQNfI9Gl9PgLwkbWp
         YGPLa5v2gTCZZEzMlyHs1TOKp6grmRUqjeNRxYsHdcwVU/5SISlz1zfey7R4poXOXXb3
         3ITY8mHC63cCZYE8RqJyjviF4hC/eLLkSle167F3jz97a820wSmKbPydUsrkFoO5Pt1A
         7saMfhcQ+FoYoTX29myI5wJfr0jbhXuliiW78sM8le7+xKuKFHAuF52Pj7Xh8kafxLtW
         +WDuEuXtebuGm+KrTSylPUuDGJAc1JWiJPyHrtOifGRzoHTZhuwR1sv89XAL3BZ8Ie92
         zXWg==
X-Gm-Message-State: AB4q+uGcnnpzr0z/4fCB8c2lPLQqU/WoTaCs13/RePpRMayPHgdmTcba
	dN7qbkpWvRgKiWChNARpMJkSNg1QcuBcgH44NPOJS7023CK3M3gIv33P
X-Gm-Gg: AZFdTZcyT5LVQme/E7us1CQDLgqdFi8As35+hEzVGolmdCr0H3m8K6jm74Sdm3WfaEB
	Jv8ranwLZJNGEUCz9NS5yl5ryvW8b1L46luXqhyZINn3P/UV+tFKpcro01sKPj2bQxDloQrfUVa
	AqxxVadB1iZjXigFc9BokH1vVyLjtwrLSnRIb5hN5zHhGPeVxZQogZ5MdCDTCgPzlQy3TTFPJYf
	15e95E9PaQ3T9OkmsBxY0rStdrUbSuW3qPxmVNJUfWW1o3eyS9uwZOuw6AMsywUz1Kmi8A223j3
	safcD3YZbF+417QAa2+yfCydrEn0n1HGMJFaSUwhjRsVwKo0OEhyAQrfkMHwQkUP1TRYyMsPcVW
	eMb+h7I6vlFPKQcCX06Kl0mBfFE4FM3XEzzEaBxADEUuDOe1esbutV7mZH+oVZgmQmlI0iJx1cO
	JwfX/InnvHtxma8ns/uyADMeh4MCAj0QX1LKe7sRtoSMW3TwrmUTiS5alNmSmEnT94C+leXgXtf
	wcxZsvOmNwZWVi8BGLJtOCEszjRP55HKc0M7VgFeIZbdyLlmtSRsilZqXBPmnMtvlrfMiqjaNU+
	3Tey/scmXRSfn+B5KIBlgPiVPwekvpWD5YgMv+DZFhfzTT+UbA2C/71TwtBsy5n8oodoHlTL2qv
	PhdVM+/A=
X-Received: by 2002:a17:903:2301:b0:2e3:643:279b with SMTP id d9443c01a7336-2f3fe57c0d1mr17946015ad.31.1796728821182;
        Tue, 08 Dec 2026 03:20:21 -0800 (PST)
Received: from ?IPV6:2409:40e2:165:757e:c6b5:1cec:51eb:a3be? ([2409:40e2:165:757e:c6b5:1cec:51eb:a3be])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm67718285ad.43.2026.12.08.03.20.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:20:20 -0800 (PST)
Message-ID: <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
Date: Tue, 8 Dec 2026 16:50:13 +0530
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
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 4:26 PM, Thorsten Leemhuis wrote:
> Thx. FWIW, adding Fixes tags pointing to the change that exposed > this would have helped me (and others) find this -- so might be >
worth adding in the next iterations. > > And given that this takes time,
I wonder if reverting dcabd63cd12c11 > ("platform/x86: hp-wmi: Add
Victus 15-fb0xxx support") until those > other patches are ready would
be best. > > Ciao, Thorsten

Yes, it would be preferable. As not adding proper support introduces fan
freeze during high temps that locks rpm at 0 when temps go high as 100+
for 2-3 mins.

I'm also sorry for sender naming confusion and a resend seems my mail
client wasn't configured properly. 

Regards, Sourav

