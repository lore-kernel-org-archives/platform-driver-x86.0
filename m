Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219400;
	b=bSH/SiX9Wt6wr0oDfwGcOmwpxyiAinI6to0IiqZImBQBgj+rLQe+OCTYMU6YiBpYRLAv
	 Qa/FadcZJkeHpnnJp5eopcHR7fRUkrGTrjSe4dI3ffBJ3NAwRmxzWu5vNv6LSb+5xcE/j
	 xvU0ijHoHLO6PztIx7jk5IlmJBnVGoq1LVqUuCEtT8HBL9EJIi9eN999x0WDYbXj/vE1R
	 X+Ym9QuZozvFJgjpMe9ZcxIOepaBmSrKJlWQU7mpWzCZZBBCIigyvD7j/hAmr+TsK5Ztk
	 5q8bl64ApmpTJGIvtb+xZs01ykdprXymwZYryN0cqSuZYA97wDYlWsmBEvSdGEPV6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
	b=soxpvirxj1CV2uHiT1+8eeFqn8nJJdQtFfVueWG329pUTGf/m/yo1zws1OaIRxF9SWb5
	 e2741t9LMoGYfw0z1cOyhx2o/vaKGyWEH8W2XxAhL5vhhslB83+IJUv5A2PBcTV39ocyk
	 PIgNtQHOlsZZNKPhqWbBI4ljIedY4ZG2oBuS8yPpYSq2Rac/HOn1oSs9v4whd0fyo9O+Q
	 LiexebreoyoPgm02gZVYAJQxvUYfRtsP6zG+p2B3MWmLbdEhqkexoVxj2qvB/5YzvD/1L
	 KVnOtX0zCtGHWAQnr+fIB0k9U2HbmvDpuBzhoJEN4LIK7FJ6GcAPHd2G/oEtZT6ta5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5696C606A327
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5696C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so6280898eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219398; x=1797824198; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=vl2kbs5ZPoDVdo7tuagLcuG/wtObxJTuEK/pdF8m0wEzTdRlyFeT2M1yfGgu7GRm2K
         ck9NmJ2u/wCjOCGHZUqtGqErBm6GM2Hsr4TNUH1JHd53dtmq+TwQaujDh5ygvnFbEvnK
         dNqOT76eH2KISJUet7HSlx5UDAmiW41hQE1Hk+2YDEwG6zQneOnkEF1kLPn4tu7yFQ0o
         /+OBdfRmEZzfFcreMD8IKj9vtwjr2P9lUAYVeZjcIwoJ3E7uq0+bafoya65f1osKfsp6
         yiXDFFak7z5R5ZCOJXU5txiimnRfcOLRIII2/u+Kl5xGt27XRb0erCC/PvgbEvSsykts
         XuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219398; x=1797824198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=Q5fUkwjKnFeUDjitpLSBVLdriylzrY0souGl3EMuWawQty2q66TxJepxAqMBt9On/q
         wu9LaSy9Zw8d2OT2gRVELulPithHW5xb0wI4QF1icOKu8295hvAZT1ijOZga6cuWL8r3
         Pvx/7CB1QIL8cjjBRbAVnKAL1C8JquK87I8jqpoJy2P0n6Tv2Sm6YU1SI8RJzmlm1qLt
         b6KC90rrnol3gc1rB6h3nG927M6FfAcer+me/YrUZNUYhw+gYY3GkuT2Zo+LAlqOjH5y
         LyU77FvwSBbXY8BkIlmVwu4imE3JugRdqOoN3oNpq29vS7WXDjX/6ai+gxxKVc+iupf1
         LQfQ==
X-Forwarded-Encrypted: i=1; AL+hErGnki6GeUjSzR3XkRCwgdU1yIz/haawQvBtLzk2J67TBrW8851ZaXJqCxPWMpB9LDuGn7/2aOxrZWOq3Zefm6Zv/jHU@vger.kernel.org
X-Gm-Message-State: APuU4Z/56Cvypohqs1N4DppiinyQPLGura3mbnCL+vH4gcxlL6ZOCQm8
	CvJKy5CJewMS7YY0mCPkh83WpL3xoXAAm9oezoXp8ZNNz4243Tvgj3kQ
X-Gm-Gg: AZFdTZca2/7cHkC4hqE9iRH8uLSWJj/x7nVblQn5S843GAhiGrs9MPMPSrNIeB0qeWU
	JlAx5PM6SWWRrgDvqDLhRU5fIs5WCtNJ9F/AjTQB8cQLV0YXr97J52HpkkpY9/NdvXbMoAp90G8
	l3VotppA1tF22Tn+dVyGBswRpAKXvQoto/3pOK554AXANj3+hJl98VJRJu2copuXgB7P1kavvJQ
	5tc91pYl2whcCaVJzo3dVxXKy0XxqLhy50CcktYcQkf7kvxvaTjUzPe9K1/xLON4BlMiOnjOpcu
	MDmxl6gKDQOyxtUcNvgQ+ISiI2r6TC327UUyl0trZNtjLBk6WfPhjG2EYBFZfZgBOJY74Jv5BRF
	+kt+WTdKx98ZUkHT+zBztxksvTNgHlF+xt5rMAMrR1pRveWpTnjzZ8HNEW/haSfd3QDITu3hG9R
	V/eZFmebMvaLVA8nug+hdc56307xS+xDFJ57ILmVoNPaJRr6iQ2DMlCLyCqoRL7QdoNv0vgqgpX
	Yk2S0/3Yf/8y59Z80DqFckHoG5coahizlhwVw5qxz5JHkMWUR/4XlUq8zzaiJn5IZ37n7XDF9qc
	qYVfJMy+9wEfNP8CGaCVueQ=
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr6486467eec.29.1797219398193;
        Sun, 13 Dec 2026 19:36:38 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm22250430eec.21.2026.12.13.19.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:36:37 -0800 (PST)
Date: Mon, 14 Dec 2026 11:36:33 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ax9hyuteZftNCEZs@qby-laptop>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>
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
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>

On 26/12/14 01:31AM, Miqi Zhang via B4 Relay wrote:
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
>  drivers/platform/x86/bitland-mifs-wmi.h | 24 ++++++++++++++++++++++++
>  3 files changed, 43 insertions(+), 16 deletions(-)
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
> index 4aa05b8b45b..f42a3b37f57 100644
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
> @@ -969,6 +960,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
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
> @@ -1108,9 +1113,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
> index 00000000000..5220d1c3fce
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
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
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
How about add a stub implementation to avoid the undefined reference
error?


#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
#else
static inline int devm_bitland_mifs_register_notifier(struct device *dev,
						      struct notifier_block *nb)
{
	return 0;
}
#endif
> +
> +#endif
> 
> -- 
> 2.56.1
> 
> 
