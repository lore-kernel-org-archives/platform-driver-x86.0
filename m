Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823705;
	b=H32CvFcopQlZnD3lEiwRLnFzy6YPjevvXzpV0nguSTA7f01B1+SxZPGYgWdIF/3IRMSF
	 L3rd3qn06tNNEHcDdl7+j+Wxv8aYS2M4+1Kr8gj9q1PImvmN5zJ3I3P7F33ydnpM5SE1R
	 0NAVJuFw+UPhMyJ/BqJWYre5KPYxjfj86zyEmiqzYyb4d51g12ATl1VixjaJvCJ3f6Qvw
	 vvHWxEDVwUNUv5YGP+FCVmfTChvohgdBZVLhBiV9857VjtfQkkgc/xmvZ1RXEOliG8Tlw
	 rHmeXpd2Uz7oFXceMBBIV7Nr44v/eyr+Te3gXkrXz1jtL3RqhEv1eTsxXE/VTn4e4ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
	b=MLXfn33703rYXeyCGprlJIMSLolkVCLmXK696bH5vJ5Y6qI50xUaQxgjPwfUsUzWDMda
	 CwDZo/q6OVOHuwuC85u/w2kQUuZVBKvkfpsjkcV4nqvsvdkM9RL2SYfa1whnojoyO6P6i
	 KWIeZ8mOP8SqlLDX8BUZ09L7SbePrbji1+C4SZtJ8IlTyw+FitpTR23x+CqkQQNTGwmsr
	 /lMkgKQq7fTigu04PnQCmkC4OtxER1X92hbeoxQ7T1ZHlubePYztyPVoII9PozHJHM07J
	 d5ofexU3WVH+NlE3NZORhypfRs1dCGvV2SClW0ivsy+n3nrX0HJ21+HzKCqjQNYG8lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJn0Rqx0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7E6606A32D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 13:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJn0Rqx0
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da69e7c31so1024713d50.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 05:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823704; cv=none;
        d=google.com; s=arc-20260327;
        b=LHws0HozDWSpwu0KuxvP3BLRdViYjUQ+6u32lbvA6Djj4R12b8ZT6hrnwXNFJEl+so
         ALu+mQYRHGrOwXpba3dwZMRky6BKtSKvJAskPtkWsYjN3y3kO4yrGJcH0vC7a9WNb2hA
         4QQWuEz5h2q+w47F6Xd5IY93vbQh5ar7X+o55g39xBPFKNVjCfr8YknmJMwqkt8eKNkE
         U01ZtnoW5VS3lTI+2IJ7lXyG7zCFaAmZR3CGAdQA+qcYglvXW3Gz2b5wyliBei8yIaXw
         YEAaZh6TOekZjm7dNVpg/Ls5NNrMbqrBfbp7r2ae0ogWsuFBGtiJSKzasw4jWqswqaJG
         k/+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        fh=M/2ZFN64wuVUTWf7lmeBqgpFmC5rBrGY8v+BlIr8CqA=;
        b=lPh2mJr++o857N3ihKwKA8MTV9RdZIIKiEkFPxZIFpGTwd4XbBrWvBARZNNYL4NStt
         dEpBwYYyHIAzfACYWe3nDb+3yLJ2h2Rs5CfkmkHHy2f7EndE0zwgvh6asuNyw9Z7ybPF
         /sHptteMJKZv7CzExv+Df3YZu6RdBxX/0S05+gbUfPLbxQesmrxrWZnadYCtRjOznNZH
         mvpcYZl/G7soYxzFOrMnYebkIQQjg9l2mgAipsRClxsYN6ItzsUWp5nFkG+4rRe3h0b5
         odlBB1ICEBwZjisIW4+oNk1GvkHL9iRmcE+ID/yFa2AXWafTka+dXTEamB5hY884T1Si
         L00A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823704; x=1797428504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        b=sJn0Rqx0mEwLOYW8MoV4qSIfMk1u6pnR6/5XtCm7+Cf9oWocf3qJ5dJGigzM0u8pD2
         0QOiEBCmR3zcAXtTVM3c+YZDK7qruhtrVxRlNd6TNmMMmyvZZOXyz3BgNVGagTVW+wkq
         iMMAdr/naQmpnI5gVaPKAf8NMtlAu7wjY5U3p2LGAryxDpQ96b1z0uIaPKD2EW+Otsct
         fNEDUuz8mvFuyPNZrBOw5NxpkEPYDGSLaS2N8H7Z1T8vpiy2+pG3PnDN+0OQ8wb46P4l
         JOH1C3nrw4QON+kevAjzHucCO+cxzeva2TM11neONLHSQYE3d6UhyMu4Eo8QrdV7wO8M
         DQYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823704; x=1797428504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j2Vo0E3E4mNG6o8/pl3LB/tSPwpi9H+6wBcYLoFs6DU=;
        b=OreF8xh0pPHsiljRaTKRQt3gNxGLEMtKNBsdEfQc/H2otzDnZAdPzj26sRPsahHEju
         BSbVrU7RmomwRd+15difqokgNqkfkmmQX/wsgSKdhrx60C9AiCvAFxm7SwiaGL1yHknU
         mlQAoJfK0px73IeRaP8FAbyL/fDT5JGXJ+Z4HQRgCoICJkuxda/xd+oqi0X6TwHG+2Hl
         QaajesNokVshaeXYYsYtVEEn3U11OMRfrx2cd3YhhMBlrkkDr9SulTp55hEbH4Q0+TgK
         sPmFc0lt4YRD2gpMQgyZomRDsw1GIPWgDniyRx9VtlMxLQ9fmACaGTSv98vMiNgXNXb+
         LWiw==
X-Forwarded-Encrypted: i=1; AL+hErEuwKnsmM8hc1LH+k+YYYqa2ELz08ls/zyJ3z80cLRuuI8eHvSRS6V82FVIWoyQZhrnQ+oPmyxY7R+jV4DNOeaPxija@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zn4MfSz6QZA5uU92R7pt0nDKfVjFPGCas2kQKtm+TNRnYxEWm
	JX60+SJ43RU7TQMfoN7+EdcHjeLh9/40W8kvn1EUug19AMnaYr2eSl0/Va5SyevsUVDtXdf+nNH
	ywJecpyo87npZLbNgDY5ja3CUyO/9q84=
X-Gm-Gg: AZFdTZeagyxcQ5QZKPbP2SNQn+scETs6A48v4FsEEtMF4NkstSv7oq8F6MRCncejQyG
	WptooiqhtaQUt4TmnE+KkEtYXdGGfDOstKHTmKVBGkG9bVaK07cEbTT0UL60myTpgQtW8QbDz99
	4DJ35HDwJBJJ4P92j/4Nw0WDfUhGD4NsmoUhz0EUcK62QjzBSv4EnaqE8X2I0GVqnrAJvhJmLGE
	p3nSFHQyeNe71lXwK0lbTciWtcpzFOg6Gq/yozoPjb6pFagpT7+GOVH5b1skmZBkDrsgx0gF4ar
	yQuZB7NIL4i2SsqFWamNx91X73E9CyfwiOdZtLUIwqHTJtoxP+fqiSqGL3/cPLqayXEzmACfvAr
	gpl/f3osh0NbPDhF0yptKficn/kzn9YKx0Qz2jiP/Ir68H/+5b2dBNCMTfXppvaKDH+pmnrYIaX
	6YhonaS454sINz+L8MhIyHTEKQWFEujYRzgWwU6Ylb4C1vvsSN
X-Received: by 2002:a05:690e:806:10b0:67d:b472:88b0 with SMTP id
 956f58d0204a3-6802db1a55emr775876d50.86.1796823704000; Wed, 09 Dec 2026
 05:41:44 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
In-Reply-To: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Wed, 9 Dec 2026 19:11:31 +0530
X-Gm-Features: Aa3M54odcIqCq57BAfiTN-HpD35a67AHjNf0T99uCG10mhnVESXecJxBtVhRX3Y
Message-ID: <CANw-i3kUR77rrQcE0M+OA9Zj6GwBnpT1u6HesFWkOZDwf3G4jA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Unify keyboard backlight handling
To: Rong Zhang <i@rong.moe>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Artem <temmi556@mail.ru>, Arnav Kapoor <kapoorarnav43@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:11, Rong Zhang <i@rong.moe> wrote:
>
> a QUERY_TYPE failure no longer prints a warning on devices with a
> stubbed KBLC method, and the warning message itself now prints the
> correct type (with only the relevant bit field).

Hi Rong,

Tested on my LOQ 15IRX10 (BIOS R3CN44WW) on fea9dfe6c4d9, old and new
module on the same kernel. It has no KBLC backlight, so only QUERY_TYPE
runs: the warning now says type 0 instead of 1 as expected, and nothing
else in the probe output or sysfs changed.

Tested-by: Punnay Sharma <punnaysharma805@gmail.com>

> +#define KBD_BL_PARAM_VALUE GENMASK(31, 16)
> +#define KBD_BL_PARAM_TYPE GENMASK(15, 4)
> +#define KBD_BL_PARAM_OP GENMASK(3, 0)
> +
> +#define KBD_BL_RETURN_VALUE GENMASK(15, 1)
> +#define KBD_BL_RETURN_SUCCESS BIT(0)

From the ASL, these match my KBLC, and it sets BIT(0) before the
Switch, so SET returns it too.

> + /* KBLC does not define KBD_BL_STANDARD. */

Also from the ASL, my KBLC GET/SET do handle IDTL == 1 (SET does
KLEN = IDTH & 1), only QUERY_TYPE never returns it, so maybe
"QUERY_TYPE never reports KBD_BL_STANDARD"? Same for
ideapad_kbd_bl_kblc().

> + if (!(FIELD_GET(KBD_BL_RETURN_SUCCESS, res)))

Extra parentheses.

Thanks,
Punnay
