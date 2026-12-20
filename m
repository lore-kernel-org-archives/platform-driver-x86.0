Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735248;
	b=239TWUwaDDNh4TpJC/qR5VGDR4eeIdC+ookG4CJHITh/utP7kJsBDgeKFoaqFOVqScr/
	 g9IgdNuES2D1MZIW1SQp0Q1nwRIpGo/4rKxOBJ2eODFUNC87Gr3ZdiK+hoYpnIJ1LX35q
	 jeNRgEr633q85XCEfc1Gfz9NSTpzKZromxiU8kxxNFOvanepPmPYiFL17JuP2WA3Ot0NY
	 s98xnC6oKWJjSZnkSKE5eN9yUlQjH9kFu3lwho8pYVpeO2OcGa75BdBPoR6EM4cDahU6t
	 xrkyL9i53cV5vIF4U4QmsoNKZpcGwjcCzdoPs8/CLBwhQYWZV0KVQObGpeKgk4TY7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZQ1QtkhlwGtkq/IEN3yG3NTcUDwi+vCbXmkZZWCcBB8=;
	b=5lQR4crgCw2XNke6jdUV6LDVQ3hyKl6YWfgyOzj7MofmRH2jFvpxxDaEKk5X4QA2UtFy
	 IEVlf5wdv8tos3tkJqliASCDLRzVBcl6J2d4fIZD1ZwmBWsUSBk3OK45Wm8uEvdYCGZfl
	 zLLAsugPJYzzLHRlTt07Am0Na7H97j3MbAh8xDQILa2fstNfvF1fJgivefwUzk/yvPud/
	 yS8moa4RAM93acMhORGQpyNI4RhZml+L8DTTplO2bFRhuPB5isG8/GJ7FEZNF7XUGJYSg
	 rZ7+iy/AbaTcW1ha6odK40F+kbNhhITHV6qFy+WCW6os01zvmMtGQl5nkhWA5u2ll5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVX6HkIs;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB1D606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 02:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVX6HkIs
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1449838a91.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 18:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735247; x=1798340047; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZQ1QtkhlwGtkq/IEN3yG3NTcUDwi+vCbXmkZZWCcBB8=;
        b=DVX6HkIszlX98Vn8+xZSCTfeSmFwHBcJVx7/UrRV8FTu5ehxXK8vN6VBbgY1fB+BX9
         bn33V0ofFByoyDBMVzcAgTgH+sLpX28gI+Fg57ue+M23ngHylHwnrKTTanftOI+fQ5Le
         v9h79G4gpMTVjQrKonDFGOdQVD7+TBdLhVfWyma1gJTTwn7BiAHVwTLAL4Iiy+k4Swzi
         mAz/23flaglfqx3TwzjfkTMS3YvgG1OUwgeVlYxMrCalIwoHbb0weliNyzHLkx1xN+UC
         Ff6YEaCPIXKtZ7rDS2h9sPXmlvxRTMrIoud1OeTXeM5dhViEy7LeKGWz9sx8H8SSOXEF
         c9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735247; x=1798340047;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQ1QtkhlwGtkq/IEN3yG3NTcUDwi+vCbXmkZZWCcBB8=;
        b=DRO2wB2lfhacTOizeqTNr7zWIhxkdUJKN/lcAlnoSO2fP85Rd/O97pagyU2TGhIWSA
         RC/rgbtq6+SYqsD5LCVh15tPFG/MvDHceje8iT5mJj79KgNL0aH4cnUkC0OmNqelzjEg
         DDss2qxJQdIaDizfV5+gsGfOfFJbjq4YfDlczLmTU/i2UdHK0dwLUiIhmgFR17ccvznu
         pAeTrDIiDCUng8EXH7Lm1Rspyh6be98vEicQ6I8Gxx9d3mg7eY2RVuuQfUuEdqUn3zsP
         KBpxGEt9KGCrzPmF1pp+pgDdnFF6ryGuOblQdRGm8Dsn5SiOKYukj0FuLWvdSYsHMXoe
         iyhA==
X-Forwarded-Encrypted: i=1; AL+hErG7s88DRkRRbuB3uvYDBdpSefu+e2UL43wU0JkiXFm+HbCXhu06eQ0JLOw0pxpG4t/mFb4gzvi8XtVAWdgZoOKaVfu9@vger.kernel.org
X-Gm-Message-State: AB4q+uGZc4D0i26rvp6XuEzJgpBmniD7q49IiBeFcGpZ+mC6UBbny9hc
	P4/2LGWag+08UytTPXiPsvUUqOkCBdZ85G8BK1kR31szu32KHeB2N/t2
X-Gm-Gg: AZFdTZeNcRlw7WlmIDc5RlbKwH34IBRF59vG+2nPy5oDDp4fw3yAntm6isQzpCprAsm
	nru4EqhSyBVi6BehckT46JdseatyNFBu+aK1r1i1SxQmPGXsDGYblQLw6SYos3eudGsZeOtnSZ6
	VYXXGVU0c0sTzfZohsMbStQHV3OlTP4ooZoGmOV4tfQ3oQS/I+ChW0w05sjG7AX/ExPtvPpL0oI
	nIHAROgRqYzR03WWy0VgqeMMxj2/MVCAS7lCQG0OQN8zMNHntU10/91iPCqOx4d5F+on0em9UX9
	wGcmOmPHfiswxNJ7o59V8Ii6ceBXqJScA8R6BlE/zAb4nrUAmztDULOQh9iKjfWZFfOrs1pd3WG
	Kar9bjgZ/aqGBirBuW4YMViyIrbyoKy3SeYy/0Ej9/BglqpvGK2gCDUA8bu/3p9ItCZwqfM8kql
	G3uUfqhJECZoQMveg0BPojDSfd4tQI7gRk7knbUN4MVZZl7yWPXTAvVl64h1NmRtVJCoccWNEKZ
	O6R1jFi3PE7BmU376hKkFan6o2Um8y+yW1c7B6oUkAWJxEebeuaETR50Vt1YdO6zO+kW9cwaybP
	U+FniUy4+0B4X4okHfLscyI=
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3b9b69654abmr2283450a91.48.1797735247341;
        Sat, 19 Dec 2026 18:54:07 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm2484889a12.23.2026.12.19.18.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:54:06 -0800 (PST)
Date: Sun, 20 Dec 2026 10:54:04 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: qianywu@gmail.com
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, Chris <chris@miget.com>
Subject: Re: [PATCH v2 1/3] platform/x86: bitland-mifs-wmi: Quirk-gate
 unsupported MIFS v1 features
Message-ID: <aydCB2pmfbo0BUYg@qby-laptop>
References: <20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com>
 <20261220-bitland-mifs-v2-v2-1-1797729526@gmail.com>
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
In-Reply-To: <20261220-bitland-mifs-v2-v2-1-1797729526@gmail.com>

On 26/12/20 09:18AM, Qianyou Wu via B4 Relay wrote:
> From: Qianyou Wu <qianywu@gmail.com>
> 
> On Xiaomi Book Pro 14 2026 (TM2424, MIFS v2 firmware), several legacy
> MIFS v1 functions (GPU mode 0x0900, fan speeds 0x0D00, keyboard backlight
> 0x1200, max fan 0x1400, and CPU temperature 0x1600) are not implemented
> and return 0xE000 (-EOPNOTSUPP), while 0x1000 is reassigned from RGB
> keyboard mode to battery/power control. Additionally, sysfs control
> attributes are currently exposed on the BITLAND_WMI_EVENT device where
> no control methods exist.
I don't want to name it MIFS v2 since it share the same GUID and same
data structure.
> 
> Add per-model capability flags to struct bitland_mifs_quirks (enabled
> for tm2424_quirks):
> - Hide unsupported control sysfs attributes via .is_visible_const (and
>   hide them on the event WMI device).
> - Skip registering non-functional hwmon and kbd_backlight LED devices,
>   and guard notifier callbacks accordingly.
> - Let WMI_EVENT_KBD_BRIGHTNESS fall through to the keymap when
>   no_kbd_led is set, and mark CapsLock state events as KE_IGNORE.
> 
> Signed-off-by: Qianyou Wu <qianywu@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 104 +++++++++++++++++-------
>  1 file changed, 76 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911..dc0a79e 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -100,6 +100,11 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool no_hwmon;
> +	bool no_kbd_led;
> +	bool no_gpu_mode;
> +	bool no_kb_mode;
> +	bool no_fan_boost;
Consider use bitflags instead.

https://lore.kernel.org/r/179719980520.5549.2292672714148569646.wujie-hpt-v7-2@gmail.com
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -167,6 +172,11 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.profile_entries = tm2424_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
>  	.skip_ac_type_check = true,
> +	.no_hwmon = true,
> +	.no_kbd_led = true,
> +	.no_gpu_mode = true,
> +	.no_kb_mode = true,
> +	.no_fan_boost = true,
>  };
>  
>  static const struct dmi_system_id bitland_mifs_dmi_table[] = {
> @@ -847,13 +857,37 @@ static const DEVICE_ATTR_RW(gpu_mode);
>  static const DEVICE_ATTR_RW(kb_mode);
>  static const DEVICE_ATTR_WO(fan_boost);
>  
> +static umode_t laptop_attr_is_visible(struct kobject *kobj,
> +				      const struct attribute *attr, int idx)
> +{
> +	struct device *dev = kobj_to_dev(kobj);
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +
> +	if (!data || !data->pp_dev)
> +		return 0;
Unnecessary null check
> +
> +	if (attr == &dev_attr_gpu_mode.attr && data->quirks->no_gpu_mode)
> +		return 0;
> +	if (attr == &dev_attr_kb_mode.attr && data->quirks->no_kb_mode)
> +		return 0;
> +	if (attr == &dev_attr_fan_boost.attr && data->quirks->no_fan_boost)
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
>  static const struct attribute *const laptop_attrs[] = {
>  	&dev_attr_gpu_mode.attr,
>  	&dev_attr_kb_mode.attr,
>  	&dev_attr_fan_boost.attr,
>  	NULL,
>  };
> -ATTRIBUTE_GROUPS(laptop);
> +
> +static const struct attribute_group laptop_group = {
> +	.is_visible_const = laptop_attr_is_visible,
> +	.attrs_const = laptop_attrs,
> +};
> +__ATTRIBUTE_GROUPS(laptop);
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
> @@ -879,6 +913,9 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 0, 0), { KEY_SWITCHVIDEOMODE } },
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0), { KEY_REFRESH_RATE_TOGGLE } },
>  
> +	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 0, 0), {} },
> +	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 1, 0), {} },
> +
>  	/* Mic-mute key */
>  	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 0, 0), { KEY_MICMUTE } },
>  	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 1, 0), { KEY_MICMUTE } },
> @@ -920,9 +957,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  
>  	switch (action) {
>  	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
> -		brightness = data;
> -		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
> -							  *brightness);
> +		if (!data_ctx->quirks->no_kbd_led) {
> +			brightness = data;
> +			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
> +								  *brightness);
> +		}
>  		break;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE:
>  		platform_profile_notify(data_ctx->pp_dev);
> @@ -932,10 +971,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  			platform_profile_cycle();
>  		break;
>  	case BITLAND_NOTIFY_HWMON:
> -		fan_info = data;
> -
> -		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> -				   hwmon_fan_input, fan_info->channel);
> +		if (data_ctx->hwmon_dev) {
> +			fan_info = data;
> +			hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> +					   hwmon_fan_input, fan_info->channel);
> +		}
>  		break;
>  	}
>  
> @@ -1014,26 +1054,31 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  			return ret;
>  	}
>  
> -	/* Register hwmon */
> -	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> -								   "bitland_mifs",
> -								   drv_data,
> -								   &laptop_chip_info,
> -								   NULL);
> -	if (IS_ERR(drv_data->hwmon_dev))
> -		return PTR_ERR(drv_data->hwmon_dev);
> -
> -	/* Register keyboard LED */
> -	drv_data->kbd_led.max_brightness = 3;
> -	drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
> -	drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
> -	drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
> -	drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
> -				  LED_BRIGHT_HW_CHANGED |
> -				  LED_REJECT_NAME_CONFLICT;
> -	ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led, &init_data);
> -	if (ret)
> -		return ret;
> +	if (!drv_data->quirks->no_hwmon) {
> +		drv_data->hwmon_dev =
> +			devm_hwmon_device_register_with_info(&wdev->dev,
> +							     "bitland_mifs",
> +							     drv_data,
> +							     &laptop_chip_info,
> +							     NULL);
> +		if (IS_ERR(drv_data->hwmon_dev))
> +			return PTR_ERR(drv_data->hwmon_dev);
> +	}
> +
> +	if (!drv_data->quirks->no_kbd_led) {
> +		drv_data->kbd_led.max_brightness = 3;
> +		drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
> +		drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
> +		drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
> +		drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
> +					  LED_BRIGHT_HW_CHANGED |
> +					  LED_REJECT_NAME_CONFLICT;
> +		ret = devm_led_classdev_register_ext(&wdev->dev,
> +						     &drv_data->kbd_led,
> +						     &init_data);
> +		if (ret)
> +			return ret;
> +	}
>  
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
>  	return devm_blocking_notifier_chain_register(&wdev->dev,
> @@ -1073,6 +1118,7 @@ static void bitland_mifs_wmi_report_key(struct wmi_device *wdev, u32 payload)
>  static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
>  				    const struct wmi_buffer *buffer)
>  {
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(&wdev->dev);
>  	const struct bitland_mifs_event *event = buffer->data;
>  	struct bitland_fan_notify_data fan_data;
>  	u8 brightness;
> @@ -1088,6 +1134,8 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
>  
>  	switch (event->event_id) {
>  	case WMI_EVENT_KBD_BRIGHTNESS:
> +		if (data->quirks->no_kbd_led)
> +			break;
>  		brightness = event->value_low;
>  		blocking_notifier_call_chain(&bitland_notifier_list,
>  					     BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -- 
> 2.56.1
> 
> 
> 
