Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393623;
	b=YgwD4vFGCqibYZ9yd0zODZvSqSFTNRSu7oYN8/5sk2HpokJVKxoe1bWzvVurTyoWteYN
	 Ko9PkxrgSQQWDWjWSkpiouqPVCK8WDwTFbYFEr19HivvtvD99Wg1zGztBkUI5udM43yeJ
	 f0DKBOAmmXZ1hdppNGoPjZzQhQAg2e1A8roFWlJjWT/vYh87XMrv/4DXsh5YzLMSoviuw
	 RNsN+XIBVWgpCiQhgnrlhdUXW36Jnylu+Bvkqa2mMLWmTMH80BaRE13i+bLBnY5ayNNEb
	 M0WGVxUks33BeE0ElQuJXQEYFBq2US9NzIASPSAPYyiuqRBw0qdzcCpoIkAdePoDECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
	b=s0ypabKQR3Y2946OEVHdQ3vetRzEnLknOr3qHDF+4JYdoNcCrT5aZM0fcbr/zpjrwMnf
	 T7TNz1O51M3sWOwyrqoIVf4bctAB9mIRi6Besh+YWO0Tx/c0PPzO6jxIRfmrfoME232Mj
	 sJhzkvvBqfgGd6O9otYaAFGyYB6h72CCU2eFBb19u4uWyNytmUhJmJb7y/aGQtCOYTjgM
	 7i9Grbq0VuW32/7ETqc9uIHqNp1RKETrlT9GsXHT8RMZssAvebKfjpylPHl+6WH5P4L6J
	 jsoB4TUKQ52WqYvpo9GoCWUeV7fL6PM8leGOs0VWyg62Zmug1GP2V6a4lTZatf0Fs3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C02F606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C02F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so3549171c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 20:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393622; x=1797998422; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=kaEScoYeYx+KTRom9942NsFp52b1r31nPmftHkAon8J4yH0lcbt6xhMQpKsocrUs+5
         WTOCbGRpM1H86iTkVP7txzdxrZYiifZiALJR4akkRMT01bZyxZ0r+BZaXKByENsfG4sz
         lILLW++kMo+rA8/y4AqTNIxnhSixzC+wylobsqYwg/IKdGNt29XSly0+mQABr9tuHAlc
         MmXQWCiH3vqlvNW1NnxAbRWX/j5eOTTuT5fLiasaif8+E83uWEsmbPxa3vzX1vS5lhdx
         xxnqJxqiSQfjJ9m5SVhr7tg8V/I0Z8xovSxRczjtAEWrUbPln2QtkImW2l3mTU6nyPQZ
         EI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393622; x=1797998422;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=kRcl8RUt24Aza/ArvkSo34hDl3WUHSl2CvWWJVXACu3hScahTBKWEV2DjfMymgETkA
         B+e5Iah+EPjfOcmQ4MMbTuBlc1V5sIIH0NnB/WewQ2oQDFmxkkgO6RVPOKj9cNbnQlmo
         Gyw2MyaVAuDvB5m/7gWA5pkQZnQyRpeUuRAayFH4CME2qVl5ubWtLGU8Aa+0eJeqRyCx
         G881cNKEljniS/bQW+Hj7pPVH8K1/P6wwPxLmiuODSJ8ndVi+1DuDC+yKwIra8NCnsnL
         +ET/F6+KjCfRiBjVTNXmB6Ox9ZUnR9IlJBg5Bgor5l8el6T17qQCfFJQyiT7eHaxeBmA
         ASzA==
X-Forwarded-Encrypted: i=1; AL+hErFeffJptBb3fypAYDpa5KfNWKpI9aX9/ksRpDmcRRPW9q3HLE8pJ6MHcvQBT1YEMLishbRUqEAY+3NOu6AizJUJwt+i@vger.kernel.org
X-Gm-Message-State: AB4q+uHRpmZhBGmvdI24yKkqyvMI09UA4hsFJclk15P14D3PxdqO/FQz
	W5NnhxsurLLDLSOwzLPrn+p9oLQdrn5MgwIWrvcKJuMlAa5C1hdjtALJ
X-Gm-Gg: AZFdTZc4gbpuoQMEtfGEBdjNBFRoHGSYyfHUw3pynR2ZsDWCpUddkAPvRMHjKSULzwU
	Xwo9p6qT0IL/lLsF3NcRhWO5hOIzd8txaU/LN2MKmwsPQnO6kXoCfKdqfXRutpHlRrkm7Ng4zd3
	DczAtMCcQhQojVRQG8nvby8nXxaypTx9RlXFjxVrwu9vuaF8JpUKwdB/VToO6txOjsxTmT3hP9j
	mybPLwiqh9JnNhqCT8giKN+VSbKvwroa8mam1dkZUP2SIDuhrD8AGWkJLb7d+cSJQWO1WTirv2b
	7uyrsc0LyIn4JI5CGIu5CqpMliM9ANL6jl/l/9J7wE08p0ImLLdOfApAN1RXDwHSp3nKM7/S4Ug
	HrbOe2uk3sxQJGrrWL1IhtqDI6Xwlg6ZAQOAP5sBH18eJbsEWTNZrhwzYhkaan0F1gObopSrzBd
	VWgBSChPiIKgegb04e9jxM90WVzy3leyAsWrMPJqswiu1aeCrPyQcROJ3ROU36Euc4fWD7+tjmU
	i0vf0Ru61jfLok3pau8Jjdy4XNWItxjrAilwueaRb7lzf6LM1Y2Grwesd2U+TelUKYgS5hW5Xkb
	8Dnj5OG3Abt/U4FQcBhhDAB8fXWXStHAocm/DaynMHRt+s/oyj5ORiy+5ZtxP/g=
X-Received: by 2002:a05:701a:698f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b8ed24bf85mr869331c88.19.1797393621950;
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm8067245c88.6.2026.12.15.20.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Date: Wed, 16 Dec 2026 12:00:18 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ayIMeb5lQh1i54z_@qby-laptop>
References: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
 <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>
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
In-Reply-To: <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>

On 26/12/15 10:37AM, Miqi Zhang via B4 Relay wrote:
> From: Miqi Zhang <tsubakui39@gmail.com>
> 
> The MIFS WMI event GUID (46C93E13-EE9B-4262-8488-563BCA757FEF) is also
> used on laptops that control platform profiles through a separate WMI
> interface. bitland-mifs-wmi already handles the event device
> independently of the control interface.
> 
> Move the notifier action types into bitland-mifs-wmi.h and export
> devm_bitland_mifs_register_notifier() under the BITLAND_MIFS_WMI
> namespace so other drivers can subscribe to events directly.
> 
> Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
> ---
>  MAINTAINERS                             |  2 +-
>  drivers/platform/x86/bitland-mifs-wmi.c | 33 ++++++++++++++++++---------------
>  drivers/platform/x86/bitland-mifs-wmi.h | 33 +++++++++++++++++++++++++++++++++
>  3 files changed, 52 insertions(+), 16 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba7650cb86b..87a84141d7f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23697,7 +23697,7 @@ M:	Mingyou Chen <qby140326@gmail.com>
>  M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
>  L:	platform-driver-x86@vger.kernel.org
>  S:	Maintained
> -F:	drivers/platform/x86/bitland-mifs-wmi.c
> +F:	drivers/platform/x86/bitland-mifs-wmi.[ch]
>  
>  REDPINE WIRELESS DRIVER
>  L:	linux-wireless@vger.kernel.org
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index f032aeb775b..595c1279f9b 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -17,6 +17,7 @@
>  #include <linux/device.h>
>  #include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/export.h>
>  #include <linux/hwmon.h>
>  #include <linux/init.h>
>  #include <linux/input-event-codes.h>
> @@ -39,6 +40,8 @@
>  #include <linux/units.h>
>  #include <linux/wmi.h>
>  
> +#include "bitland-mifs-wmi.h"
> +
>  #define BI_HOTKEY_CODE(id, low, high) \
>  	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
>  
> @@ -281,18 +284,6 @@ struct bitland_mifs_event {
>  
>  static BLOCKING_NOTIFIER_HEAD(bitland_notifier_list);
>  
> -enum bitland_notifier_actions {
> -	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> -	BITLAND_NOTIFY_HWMON,
> -};
> -
> -struct bitland_fan_notify_data {
> -	int channel; /* 0 = CPU, 1 = GPU */
> -	u16 speed;
> -};
> -
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> @@ -972,6 +963,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_END }
>  };
>  
> +/**
> + * devm_bitland_mifs_register_notifier() - Subscribe to Bitland MIFS events
> + * @dev: Device for resource management
> + * @nb: Notifier block for the events
> + *
> + * Context: Process context. May sleep.
> + * Return: %0 on success or a negative error code on failure.
> + */
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb)
> +{
> +	return devm_blocking_notifier_chain_register(dev, &bitland_notifier_list, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_bitland_mifs_register_notifier, "BITLAND_MIFS_WMI");
> +
>  static int bitland_notifier_callback(struct notifier_block *nb,
>  				     unsigned long action, void *data)
>  {
> @@ -1111,9 +1116,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
> -	return devm_blocking_notifier_chain_register(&wdev->dev,
> -						     &bitland_notifier_list,
> -						     &drv_data->notifier);
> +	return devm_bitland_mifs_register_notifier(&wdev->dev, &drv_data->notifier);
>  }
>  
>  static bool bitland_is_ai_key_scancode(unsigned int code)
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.h b/drivers/platform/x86/bitland-mifs-wmi.h
> new file mode 100644
> index 00000000000..f19e4085e44
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
> +#include <linux/kconfig.h>
> +#include <linux/types.h>
> +
> +struct device;
> +struct notifier_block;
> +
> +enum bitland_notifier_actions {
> +	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> +	BITLAND_NOTIFY_HWMON,
> +};
> +
> +struct bitland_fan_notify_data {
> +	int channel; /* 0 = CPU, 1 = GPU */
> +	u16 speed;
> +};
> +
> +#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
> +#else
> +static inline int devm_bitland_mifs_register_notifier(struct device *dev,
> +						      struct notifier_block *nb)
> +{
> +	return 0;
> +}
> +#endif
> +
> +#endif

Looks great!

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
