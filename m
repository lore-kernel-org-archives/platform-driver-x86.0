Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798649675;
	b=r8l7i5EBkFsa6SBZsg46+EkUaC8fjiNtZy+a9JDWzyD8SiUXOGxE5lZ74LNRPafN5e9g
	 Dg+ziY8zw2jSQVNuT8xsyot9giCkefkRL04l5QD+cp1NZj/VLs0o4Amlo8p5z0xEbvgYT
	 prAzvdQRr73uRky6Lo946G0wlmHzGHNOx/nwnWeo7RohwRrT3dJhX1NAQp5Eme+tsJ4rM
	 VdLhRTUOYmkV3gAWGsqTbi+25Xviod8Ya5iDUhCOsDWoZQ1krZ8E5SM+OW00GN50Di2/F
	 aSowEHtQUI4/+FTj5DMGRb3AQ+ghdMQQufb5VsVX86XFNLpe7sJpO5k20RsuGtR9Q3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649675;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=HNSnVxc5smX+bYUXj8h6FkpoVWaII8FjQ93jRqGxstg=;
	b=rRsYS4IMbSdZY/mcwTFRLD1IeKO5P0WJR4RINQshrnEEpW4kklniO+srk0b82j62H1tS
	 ahQF4rhkyFciHqRhz0sgHqzu0z3YENGKSWUPpalcKa8oEATkbIqG9/eep03ILFhFXnUQd
	 6Gvf4BLEihRYyvpf8QkN7sXsKcjYguyaRiBaqzW5/e8CZg/uLNoAIWVo90EFd5ZtxAEhA
	 vhp0fJwwA6WN1t35jkBBdAutsB9DG+vCCLUqh0W9ceSytC4AgW7Pw+94c+d6oqpyjR3vv
	 vICAyP8bK3B3QDq5TcmrAOUTtit9p56uaBvMGFOdaKvhnTaMpuIp8mbG4ybzf98jh9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=H1N35pGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07594606A31F;
	Wed, 30 Dec 2026 16:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07594606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=H1N35pGd
ARC-Seal: i=1; a=rsa-sha256; t=1798649645; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bhGG+Sw0hSbDaiM4fYJ/j5Hp2rpZusHE9vwX3YXRCynMQjutDWWmUt3lqmaZjOmyHQr5reLhxQSkCg3r9gPMWYGZNUuje7A736JFa5j5wT76f0GUl3JOnR3MRVY4zXs+XvQMjdOb/RKdz0elUmaC5TEDTXks4ueLu20K6WXNDQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798649645; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HNSnVxc5smX+bYUXj8h6FkpoVWaII8FjQ93jRqGxstg=; 
	b=cixgw8PcyxV8q8444FUk5E/2heFS9Wy3kZoDPHSpM0OwvJS4zDOWov0zXRR4Ulxh3QrZWgZgjYzP/yIuEQ9i1arMJKR1OnGlsQmrA/uZUTIP1WmLc4lxbTEMsGebYQYjic/qQKF0E8DzY92KuOBCHgWgApWttk7fxtk3AXqHknc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=H1N35pGdhbxjesqn0NWuGb+cOr8GgXnXuIkpeKqejOhEnSsGNCjnPZcCuuesv5IeznjyoywJkVuoTtbz3Sj9NHad96AjfG6Pn4TzEsvk8fg7NppIywOKyVq5wI7xXoPOrKDOa9GpDhQ88CZ+fY5LBWgDmp+EA4gy2MpiiAyeBhQORG1bB0qNAgVGnxp66kmtznF36Z5gap/4CQXn4QzFcCpTkEu/URb6thqPoR7P4PghK/ksKGYqeAoWXOWoFXLhY4ynq/h1onCOM2nClI2j4/7hVtwqBoT8ufWdy089Th4bkTnJadJSvmT0/4e0r/20y4wyXhhvZx7+6GPL2oJypg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=HNSnVxc5smX+bYUXj8h6FkpoVWaII8FjQ93jRqGxstg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798649643667237.37753216168664;
	Wed, 30 Dec 2026 08:54:03 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Preserve sensor presence
 on transient errors
From: Rong Zhang <i@rong.moe>
To: Tom Hu <huxiaoying@kylinos.cn>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261230131424.3285025-1-huxiaoying@kylinos.cn>
References: <20261230131424.3285025-1-huxiaoying@kylinos.cn>
Date: Thu, 31 Dec 2026 00:53:52 +0800
Message-Id: <179864963270.1183290.815984509013227095.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Tom,

Thanks for working on this.

On Wed, 30 Dec 2026 21:14:24 +0800, Tom Hu <huxiaoying@kylinos.cn> wrote:
> lapsensor_get() and palmsensor_get() clear *present before evaluating the
> ACPI method.  lapsensor_refresh() and palmsensor_refresh() pass
> &has_lapsensor and &has_palmsensor as that argument, so one transient ACPI
> error clears the feature flag permanently and prevents any later refresh.
> 
> Only update the presence output after the query has succeeded.
> 
> Fixes: 1ac09656bded ("platform/x86: thinkpad_acpi: Add palm sensor support")
> Signed-off-by: Tom Hu <huxiaoying@kylinos.cn>
> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 10330deb71f8..6a71bf8c8fc4 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -10398,7 +10398,6 @@ static int lapsensor_get(bool *present, bool *state)
>  {
>  	int output, err;
>  
> -	*present = false;
>  	err = dytc_command(DYTC_CMD_GET, &output);
>  	if (err)
>  		return err;
> @@ -10413,7 +10412,6 @@ static int palmsensor_get(bool *present, bool *state)
>  	acpi_handle psensor_handle;
>  	int output;
>  
> -	*present = false;
>  	if (ACPI_FAILURE(acpi_get_handle(hkey_handle, "GPSS", &psensor_handle)))
>  		return -ENODEV;
>  	if (!acpi_evalf(psensor_handle, &output, NULL, "d"))

IMO the original design is confusing and broken. Could you refactor
lapsensor_get() and palmsensor_get() to make them no longer touches
has_*? The latter should only be manipulated by the callers of the
former.

-- 
Thanks,
Rong

