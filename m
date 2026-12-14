Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261554;
	b=AyMkbHmGfOKjMXT9pKHiUuv2U0AS2SbnvJfFAAXfB3iUurbJKUj/mdRXV2FXkhKBLs9L
	 rF6g4CaXXS9KYRQEGC2V1uU2pHWyG9OaH43gFQyir5D6NTXEDAiD60D7yWPJHneWnMD98
	 rDrUsM1vwUbc2XDDQmUOliglBs0gVIuqOiRdEFAWFXKsr76KLD9DaeMEo+XFw5Dhx+Ivd
	 qEXzb4ZUB3vCKtyv4I3dYYlK318Ud0M5RwUca9Zo8KIm5queOxinAdnenz3lK3h5KzLSe
	 Xg8k2tRSJc2OEMXCaHtOPf3POIU6HZLRpfuRGtVxTnu1XHKYY2hrNDJlVQrUfTf96AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261554;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=17Fd52t+6lpWquGKd/PB1bWu1gdXSU/V8QMFVWmNXqM=;
	b=tlVl+o8famOpV2LKDk90EkSqXqVqG63ugbsEn+9OvTHx39XXwyLAewCkl2xUqiRzNDN3
	 d8/oW4CEnjB2RzlhX8phCt5gwBPZcGcjb6hwMT21QHD+LLjjGpiJYW5IMFKc2M9HBJn06
	 Br5UXAfdTJR5+I177/ukxCTc/XpWInfUYiTQSUESc7vc+MNHI6Z7/olYcis+qAIs8AEwX
	 OqN1G7/wNtIkyTp63uyN/iqkrqsYnUzqk0k1kWOEJrkTpjpy05b4yY7TliniAW5ig5UhX
	 RA3yUMivP+kqTKi86W8lClng10fiTKbI+WYu4ANbJ+pL8gE+5yqqQx14eoV9ZM/OD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MyfwA+6g;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB622606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB622606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MyfwA+6g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261553; x=1828797553;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=17Fd52t+6lpWquGKd/PB1bWu1gdXSU/V8QMFVWmNXqM=;
  b=MyfwA+6g10B+d47sX7CS0wxGy+TJFiRsipaW9AZoQYomW2/3GdWWr3tz
   Po569H8I5mvNaiCo7x6MvZoUoVN20nSLEdEeV7rXatdv1IHdbwn3A5t8P
   AnwObAH74xddE5YhWkv2ioWq8XsmRCRQ7ne8fMvAtBnv5OKed/AmCkdi0
   dvQeFZMKzmosB8zD3FPAQGjA3swCFXEqjYSOKqHS1Hm9NhprZ2+mdhJdO
   GKq/OTZc0eOVBeEmmW+pzzisoIT4EqPrD6RH4jWsxTNijuigzmtAwSUF8
   km6gKWDztcpvWwX8hcITjou9zd+PnLHcNO4zkQ0yRbSLPVgszci3zokQI
   g==;
X-CSE-ConnectionGUID: WJy5npZDSyWzHX7Fq0XX9g==
X-CSE-MsgGUID: D8hKYhOVQnCwioDpelGntQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6224627"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6224627"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:19:13 -0800
X-CSE-ConnectionGUID: PsAcRm1cRLyhbDD0zgnffg==
X-CSE-MsgGUID: 5GnsbHknRcWwIsrUJ6f/Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16482207"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:19:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 17:19:07 +0200 (EET)
To: Cymirk <cymirk874@gmail.com>
cc: corentin.chary@gmail.com, luke@ljones.dev, denis.benato@linux.dev, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2] platform/asus: asus-nb-wmi: Ignore GX651AR event
 0x5e
In-Reply-To: <20261128221454.6749-1-cymirk874@gmail.com>
Message-ID: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
References: <20261128221454.6749-1-cymirk874@gmail.com>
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

On Sat, 28 Nov 2026, Cymirk wrote:

> The ASUS ROG Zephyrus Duo GX651AR reports WMI event 0x5e when
> the detachable keyboard is attached or detached. The asus-nb-wmi
> driver also handles this event as a wireless-console enable event,
> where it can be interpreted as a wireless key event.
> 
> Add a model-specific quirk to ignore event 0x5e on the GX651AR.
> Keep handling of events 0x5d and 0x5f unchanged and leave other
> ASUS models unaffected.
> 
> Signed-off-by: Cymirk <cymirk874@gmail.com>

Hello,

We cannot accept anonymous or nickname only contributors so need your real 
name (in SoB and From as they should normally match). Think of it as 
signing a contract or so. For more information, what signing off a change 
means, please see:

Documentation/process/submitting-patches.rst


> ---
> 
> Changes in v2:
> - Rebase onto pdx86/platform-drivers-x86 review-ilpo-next.
> - Adapt to the ASUS driver relocation into drivers/platform/asus/.
> - Use matching lowercase Gmail addresses for From and Signed-off-by.
> 
> Testing:
> - checkpatch.pl: zero errors, zero warnings, zero checks.
> - Build-tested both asus-nb-wmi.o and asus-wmi.o.
> - Hardware testing (v1): ASUS ROG Zephyrus Duo GX651AR, Fedora 44,
>   kernel 7.2.11-200.fc44.x86_64, using a temporary out-of-tree module
>   built from the v7.2.11 driver source with the KEYBOARD_KEY_5e hwdb
>   override disabled. Keyboard detach/reattach and typing worked;
>   Wi-Fi remained enabled, and evtest no longer reported scan code 0x5e.
> 
>  drivers/platform/asus/asus-nb-wmi.c | 18 +++++++++++++++++-
>  drivers/platform/asus/asus-wmi.h    |  3 +++
>  2 files changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
> index 9b2a4b829885..24c25cad03c9 100644
> --- a/drivers/platform/asus/asus-nb-wmi.c
> +++ b/drivers/platform/asus/asus-nb-wmi.c
> @@ -158,6 +158,10 @@ static struct quirk_entry quirk_asus_zenbook_duo_kbd = {
>  	.key_wlan_event = ASUS_WMI_KEY_IGNORE,
>  };
>  
> +static struct quirk_entry quirk_asus_gx651ar = {
> +	.ignore_wlan_enable_event = true,
> +};
> +
>  static struct quirk_entry quirk_asus_z13 = {
>  	.key_wlan_event = ASUS_WMI_KEY_ARMOURY,
>  	.tablet_switch_mode = asus_wmi_kbd_dock_devid,
> @@ -598,6 +602,15 @@ static const struct dmi_system_id asus_quirks[] = {
>  		},
>  		.driver_data = &quirk_asus_proart_px13,
>  	},
> +	{
> +		.callback = dmi_matched,
> +		.ident = "ASUS ROG Zephyrus Duo GX651AR",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "ROG Zephyrus Duo GX651AR"),
> +		},
> +		.driver_data = &quirk_asus_gx651ar,
> +	},
>  	{},
>  };
>  
> @@ -723,7 +736,10 @@ static void asus_nb_wmi_key_filter(struct asus_wmi_driver *asus_wmi, int *code,
>  	case 0x5D: /* Wireless console Toggle */
>  	case 0x5E: /* Wireless console Enable / Keyboard Attach, Detach */
>  	case 0x5F: /* Wireless console Disable / Special Key */
> -		if (quirks->key_wlan_event)
> +		/* The GX651AR reports event 0x5e on keyboard attach/detach. */
> +		if (*code == 0x5E && quirks->ignore_wlan_enable_event)
> +			*code = ASUS_WMI_KEY_IGNORE;

Why did you add your own solution to the same problem?

> +		else if (quirks->key_wlan_event)
>  			*code = quirks->key_wlan_event;
>  		break;
>  	}
> diff --git a/drivers/platform/asus/asus-wmi.h b/drivers/platform/asus/asus-wmi.h
> index e53c6b3fc619..2391b9d30e27 100644
> --- a/drivers/platform/asus/asus-wmi.h
> +++ b/drivers/platform/asus/asus-wmi.h
> @@ -53,6 +53,9 @@ struct quirk_entry {
>  	 */
>  	int no_display_toggle;
>  	u32 xusb2pr;
> +
> +	/* Ignore event 0x5e when it represents keyboard attach/detach. */
> +	bool ignore_wlan_enable_event;
>  };
>  
>  struct asus_wmi_driver {
> 
> base-commit: 6fc627bda235ac5b6f43b5f784b81d6c2450ae5a
> 

-- 
 i.

