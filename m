Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576825;
	b=yf3dpNXNIUjk1Z7QMqKx3AWSt9Xr3D+92/f2sDuXlaD2h4IlsiP1gcAA27GAs0VvW3pY
	 sywYHlRFhs1BrjS6qzJPZxFwFfkISG7TEybbNwcl/3i8zp1wMErVO1xkrcL96iAGD2EVk
	 FYrdWfnsdJRrbpv94T8l/hjwgBfuDg/tSMdyImpZT3wBIqxgU2Im/SADXjY8flhMBqkAP
	 0zp54eB/bQ6cgsrP7rQo2nCAoRQUTReUSgkEbBj0kNiqigs9jdicYZB1er+I99oKkVkhh
	 DwtTjp51kc9cvA3mZhF9+ZL2aauk1aG3eNLIEF/MersqpDrV7o0mTzK7VCDJi/y8jjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576825;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=c3hLpOpcLJ391s9PkN3/zsgRcqVQaI1fLE/i1iWk3mw=;
	b=no+HRBdXp6THJ8/IX5S4fydBRZ3lET95psAl0ExzGrnANZ/Pnc3zX1B0RudRmlbbVsHM
	 EcrZRb0vZ2JwFYjo80IDWzahrSA6ZkTj8YMki1IFOW7TB8WqQBVYY4gwT73Wwf/KsYL7D
	 awalNxkC07oNtOE9EegIJzbX6eCwopzGvFPbQTvW43Jqcxum9lw5RyfR/VJIAsPDSDU2D
	 Fg0ZAwASJLbZE7p4qAnoUv24ItA4geR9SbwHiac39S7+PnrR4QisVwNiXQsMjhA4xq+Hf
	 ppxfMuZrK10hL5ZTbvN8mo+zz95NoTNwsODiy0RBCqoJG/K2b4odXFB2ht37lEokT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zwp0ne01;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA91B606A31F;
	Sun,  6 Dec 2026 17:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA91B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zwp0ne01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796576825; x=1828112825;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=c3hLpOpcLJ391s9PkN3/zsgRcqVQaI1fLE/i1iWk3mw=;
  b=Zwp0ne01Rd0xmu8ih3SjfjALGfVC6MCzAhpBeruYHRpEc555oc73cpDm
   fN/olBpN96TUkVAUoaUpbVboN72lEXQgtxZALoSbXYf7y1Tr3f1mcdpoI
   Y/K7hd+iWBUm0kvVqX+mpPA6Vf1mXBtxn9Rc+HlOaLTORQwB33DD+AFvM
   nNgZc3eFRqf3eqhlCYngBN6Ue4/bpJS/fp46eknmi/80xt4/fuIZ/EyQg
   vo0pC/Z0gxryLmqh1u/GNWBi2Od77VtjNVFKHMwo0bEjYN/Q/055bctL3
   GVd+QdfszD4gCx2IaHWU0xgPOqbUx7UGmPPhw2Mj9NOYfR27t0g/U9vFa
   w==;
X-CSE-ConnectionGUID: MACh46FpRou0KsMJRJAkYQ==
X-CSE-MsgGUID: JqJvUe4aRu+ahKft6/Hwdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5595510"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5595510"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 09:07:05 -0800
X-CSE-ConnectionGUID: Bs/Z+lu9RuS90277pSxRcw==
X-CSE-MsgGUID: ahwFVbRBTLiW/LOei+xX5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="15074268"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.192])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 09:07:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sun, 6 Dec 2026 19:07:00 +0200 (EET)
To: Yifei Yao <donplat@barrensea.org>
cc: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6] uniwill: Add support for MECHREVO WUJIE Series 15 X
 Pro
In-Reply-To: <8733scv1sg.fsf_-_@barrensea.org>
Message-ID: <c60490fe-9e5f-fec6-2b3f-d4f5b307c299@linux.intel.com>
References: <87mrr1iejp.fsf@barrensea.org> <75dd6d6b-41b6-4da0-bb50-c82f397901a7@gmx.de> <8733scv1sg.fsf_-_@barrensea.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 5 Dec 2026, Yifei Yao wrote:

> Armin Wolf <W_Armin@gmx.de> writes:
> 
> >
> > Sorry for taking so long to respond, i totally forgot about this :/
> >
> > The patch looks good to me now so you can add:
> >
> > Reviewed-by: Armin Wolf <W_Armin@gmx.de>
> >
> > Please send a v6 version of the patch with the above tag an rebased on
> > top of for-next. 
> >
> > Thanks,
> > Armin Wolf
> Thanks.  I've rebased and attached.

Please do a new version submissions into own thread each.

-- 
 i.

> >From 583a8058bf5826e68ec6dd03d600fb0d865704f7 Mon Sep 17 00:00:00 2001
> From: Donjuanplatinum <donplat@barrensea.org>
> Date: Sat, 5 Dec 2026 11:21:24 +0800
> Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO WUJIE
>  Series 15 X Pro
> 
> Add support for the MECHREVO WUJIE Series 15 X Pro (WUJIE
> Series-X5SP4NAG).
> 
> Signed-off-by: Yifei Yao <donplat@barrensea.org>
> Reviewed-by: Armin Wolf <W_Armin@gmx.de>
> ---
>  drivers/platform/x86/uniwill/uniwill-acpi.c | 23 +++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
> index e2a6a704e942..ca945f94fbe9 100644
> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> @@ -2797,6 +2797,20 @@ static struct uniwill_device_descriptor mechrevo_yilong15pro_descriptor __initda
>  	.kbd_led_max_brightness = 4,
>  };
>  
> +static struct uniwill_device_descriptor mechrevo_wujie15xpro_descriptor __initdata = {
> +	.features = UNIWILL_FEATURE_FN_LOCK |
> +		    UNIWILL_FEATURE_SUPER_KEY |
> +		    UNIWILL_FEATURE_CPU_TEMP |
> +		    UNIWILL_FEATURE_PRIMARY_FAN |
> +		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
> +		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
> +		    UNIWILL_FEATURE_AC_AUTO_BOOT |
> +		    UNIWILL_FEATURE_USB_POWERSHARE,
> +	.kbd_led_single_color = false,
> +	.kbd_led_max_brightness = 4,
> +};
> +
>  static struct uniwill_device_descriptor mechrevo_jiaolong_series_x6xr55xk __initdata = {
>  	.features = UNIWILL_FEATURE_FN_LOCK |
>  		    UNIWILL_FEATURE_SUPER_KEY |
> @@ -3166,6 +3180,15 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
>  		},
>  		.driver_data = &machenike_l16p_descriptor,
>  	},
> +	{
> +		.ident = "MECHREVO WUJIE Series 15 X Pro",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-X5SP4NAG"),
> +		},
> +		.driver_data = &mechrevo_wujie15xpro_descriptor,
> +	},
> +
>  	{
>  		.ident = "MECHREVO Yilong15Pro",
>  		.matches = {
> 
