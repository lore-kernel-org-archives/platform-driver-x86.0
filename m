Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.101.241.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635566;
	b=P8U2hfvN8WjhREXbjtwQ7jBAIuzZNuGWBabAqsXO/paukyhHJt+NAjTVUgbfrcpgw6Qt
	 rPYjjsl1e7r5C2yzQjy506+VDBNX+UZCdfZKC2lxBWgSwdW9w9YsRvyxqKf8u0t0Y0XbB
	 +1QwtkzDjWTLCMLEU76XtBApUOexph73H8uff6xGh9i9yRxraCt2qFAEoBytu06KBSp7x
	 hnSMBj9jTA0C8f5BBwaVmmCx0o5cHgSSVcC6jxFq0b4OvgYNr3iJzEMMlpnmwX2mTXltp
	 3asLqv0I4RPv/XaK1FMx7IlWQzJufb6lUJkN5r8ak29iTegg44t6FrNHLsKMOzXy+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635566;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-MIMEDefang-action:X-Scanned-By;
	bh=DFxs9ZgQaAy2K1kLYzfwod/lyBRFl0+SS1uKWAw5M/E=;
	b=K+tfB34g5YNcjMyXDySUv2uZ3U63Dg9NlddfO/T2q7kKgaqQrNb4nRnhx1MulE6c8hcD
	 LB2GQTFfjeTChYCMCZHxLWFyKE5oWN8+CUWuNZ1cFDCvNKAzGFf/pIEYaLCuBzMzE9cRl
	 tlN5sG+PLLfGD3fLQ/NfEX88SGI4ilEglNUOVDEQh/IO0KB4qzKLPoNcKx3PFNQnkOgSz
	 aMDWDWxNENoy7UxQNv7c8He4E73ymZTV6RL2vuflWxGA/dFl6nI8RYH7YxGriqy4VSesw
	 ec8K2COS5c+tInUCVagMM9YcaSeJ5y72No0UTsaBOeEVDPMopWWQaeK/b21RAenr8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=just42.net;
	spf=pass smtp.mailfrom=just42.net;
	arc=none smtp.remote-ip=150.101.241.2
Received: from server.atrad.com.au (unknown [150.101.241.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8CF606A31F;
	Wed, 30 Dec 2026 12:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=just42.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=just42.net
Received: from marvin.atrad.com.au (marvin.atrad.com.au [192.168.0.2])
	by server.atrad.com.au (8.18.1/8.18.1) with ESMTPS id 6BUCwQIT007575
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 30 Dec 2026 23:28:28 +1030
Date: Wed, 30 Dec 2026 23:28:26 +1030
From: Jonathan Woithe <jwoithe@just42.net>
To: Marco Kemmerling <accounts@kemmerling.me>
Cc: Hans de Goede <hansg@kernel.org>,
        Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: fujitsu-laptop: Fix check for missing
 charge control
Message-ID: <azT_8t8po_meVeyA@marvin.atrad.com.au>
References: <20261227185242.24151-1-accounts@kemmerling.me>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227185242.24151-1-accounts@kemmerling.me>
X-MIMEDefang-action: accept
X-Scanned-By: MIMEDefang 2.86 on 192.168.0.1

On Sun, Dec 27, 2026 at 07:52:38PM +0100, Marco Kemmerling wrote:
> fujitsu_battery_charge_control_add() probes for charge control support and
> compares the result with UNSUPPORTED_CMD (0x80000000). The result is stored
> in an int, where that value is negative, so the preceding "< 0" check
> returns it to the caller as if it were an errno and the UNSUPPORTED_CMD
> check is never reached.
> 
> Machines that have the FUJ02E3 device but no battery charge control, such
> as the ESPRIMO Q958 desktop, therefore log this on every boot:
> 
>   fujitsu_laptop: Unable to register battery charge control: -2147483648
> 
> Check for UNSUPPORTED_CMD first. Return 0 in that case, because missing
> charge control is not an error and does not deserve a warning.
> charge_control_supported stays false, so the battery hook is still not
> registered. Real errors are still returned and logged.
> 
> The bug was found, and the fix and this changelog were written, with the
> help of Claude Code, an AI coding assistant.
> 
> Fixes: 14c8a1451810 ("platform/x86/fujitsu-laptop: Add battery charge control support")
> Signed-off-by: Marco Kemmerling <accounts@kemmerling.me>

Ideally the testing would include a machine which supports charge control. 
Unfortunately I don't have access to such a system.  However, the change
looks safe for such machines.

Acked-by: Jonathan Woithe <jwoithe@just42.net>

> ---
> Testing: the same change on v6.12.122, built without warnings (W=1) and loaded on an ESPRIMO Q958: the driver loads as
> before and the message is gone. Not tested on a machine that supports charge control. On current mainline
> (a79543c10b20) the file compiles without warnings (W=1), not run there.
> 
>  drivers/platform/x86/fujitsu-laptop.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/fujitsu-laptop.c b/drivers/platform/x86/fujitsu-laptop.c
> index f435371..88252e3 100644
> --- a/drivers/platform/x86/fujitsu-laptop.c
> +++ b/drivers/platform/x86/fujitsu-laptop.c
> @@ -261,10 +261,14 @@ static int fujitsu_battery_charge_control_add(struct device *dev)
>  	 */
>  	s006_cc_return = call_fext_func(fext, FUNC_S006_METHOD,
>  					CHARGE_CONTROL_RW, 0x21, 0x0);
> +	/*
> +	 * UNSUPPORTED_CMD is negative when stored in an int, so check for it
> +	 * before checking for errors. Lacking charge control is not an error.
> +	 */
> +	if (s006_cc_return == UNSUPPORTED_CMD)
> +		return 0;
>  	if (s006_cc_return < 0)
>  		return s006_cc_return;
> -	if (s006_cc_return == UNSUPPORTED_CMD)
> -		return -ENODEV;
>  
>  	priv->charge_control_supported = true;
>  	acpi_battery_hook_register(&battery_hook);
> -- 
> 2.47.3

-- 
