Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165923;
	b=cIHPT6LDmgbRwDowuvB2IcM2bxsqwHZfJIReMJZsYeZaotYhA2eRZ8DRIvBqIUhp3YLl
	 STyf/rVkk0VVGLKe1BLkcw6wqVRpW80SH/Gc8Yk6IjIza/TW5IWdzRt5U6H3RqLMbAjND
	 jyfaNcCyrnFouSiy1YehsFdxR+Jy2UjOOmU0aq+nZoQz7T7l6Vo+v2bUoemXiRBfss/gk
	 X/CNEl7xuGMSG26nt2kEAYbmjYSOX4knFHljMFVFjKvtyE9hGjGFEXdN4ASzKQa8syC5V
	 2gZ3+VStSdeEhrx+jpyco8ZoMv4z8jv46X+9SB01OYpIUlRnKwoWUfCGmkNM7vB/6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
	b=BvsFp8QzbJwSxM+znMDUXVL1F0K+Y79qH0GDsTpfaAH64kZ+l/brh14wZDEsm10DJ6n6
	 4hGYBJcSZ49smAIJHSnQEg2KKdw/JFqez7ZhFl7lvWx6eM825u5AY7diNaCnwX3h3N+zr
	 Y8RtGWjt5Kmthv5R5Zuk8Z4sQIGRRH9RvIdsbdDitVpKJsWj2j670RiHQPbGJrPoPy0PH
	 l2U9R+rbe+kRnjliTmUTK7e+zPNzxLid80wsoYVUZw5697nRBSRbpBIrnQZAtGuR0cuPf
	 vNtU9TKX2xghc4eYNSy9QcJR0g8uvSsL8ptkav3G3Zj1r5HYTboTPOo4yJJLv5vWClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm96nqIs;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7629C606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 12:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7629C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm96nqIs
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so3742303eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 04:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165922; x=1797770722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
        b=Tm96nqIs9vAgsL+gkQckD1v+GYWeSZzmZ0FnU9rmPjHCsDvOGGbJ7MHsGR8bCNDaAo
         ntFbJBSLaNF8f18RxUb+Jam3dq3FsKsHGVX5MesLF32f/2pL+8gCFYAf9pkY5ENFmusa
         nc1hEXyc0SnhDkQxT9MShiNQk66sG0sBxM1h5HYZe0AoPU9XoEYifYEN+5ylY+BgjK1E
         SkqQJr3SWwuin2Ze03fhd8LigJPuWGPZVB3BfXlJ1Wo3jFfrG/8Ttb/ofxqOaVcnrrCa
         mjPX9fmYd3eC1vItcSiLJiYtSxaBw/+TKeXu+hEk/avQIG371tIzdlGFMJq+4+3jTWOD
         KNYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165922; x=1797770722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
        b=QffnoofKrlcb+yaFuSSdCu5uutU2BY5O3EGtIWQJPwi8KwIsC7y9GCWkITEaR/kl0R
         cF9T++3VrrnHGCMmAMF302NYpFmolxQkMTw9xNSaLr38nuDyKEjksJEoNpmvTF2g+pfA
         lGH2nFgehVCuDV7cg58Khs6VYTYQ444JdHBRfKODNDd1QFQ4iJgPeUtrF9oQaHgRiHan
         xqtZFXQQaKls3sqEzFh9BvNDusB8alHqqi1flyYr2U63beGzkgeEDASPnjfr8WqUdhI6
         xsDQ2qNFj/nx2NtQiSlfAxUkQ687CB6EJeraNXJ1uRNQuIhc5Rzwvg6kqE8CoZEJ8do2
         lstA==
X-Forwarded-Encrypted: i=1; AL+hErEfhywD4o0skOO6x1h0OQoqc6Au0Lo8qYxytWwCdKetvRvgkO4euMXF8LCYsKyi0FoWNEjJwJ7Z3nnJI687WAufeIim@vger.kernel.org
X-Gm-Message-State: AB4q+uHmOVWnNVzXSjWAuuOM7H8XlNAxhTDKyBI5uCN5rVZHRtBWrcBE
	Mi6uPGTwoqHABwZgGSlvBcXcWQTxZN7k004TZYcakFOKH3W5W94NZHMJmaAcww==
X-Gm-Gg: AZFdTZeRmH4cp9I0q7kzGrCtXMX9ZMbbG1wgeBI/dQtfWCw6wTr//jq8dBI1IJOKo2o
	uQwJ70rysvpb7j2GrAAg9Q9GR7HYL+hEnF30k5LJ34Jm2FeI+lZFFRCyTo2Coel4dbvm55dNr9K
	BVpcxDgbpPHnt9aVuQYIL6LUXavSNJPevSsZNh7nXZCJGN/9y8BAiT/J3Ztqzl2CL4GBkfh4sVd
	pRGHr/GmQkdfVkpKEQhugTCnNhVL5LSDcGGVutZ4MI5qMWqJSeeMoeJJZVWOX6u8l1mzksYnD3G
	HSzpBTYTU6wXxtPLtZxV7f7k8Nxq7Dk6kC+taIO7Q9xqFfsqGyPDK1pepeN5A5427SqyTdbmKGv
	pxGvv71GFoMe8TXpQJhJJNjwS+PTalUb4GaiQ+KbN2GSwNPGouDV4LC3hg33Eha06tWOyuyxxHh
	uzU1PcCDbAMtDtgwXhXig4c7M8VberDZustgPirpHR4lANeLqQ86DhLwPRZOeOMf29OQwYeWeB/
	2zEyQ8Wt82L+fKxWiUG5HKkvmU1CqNVLIJ7bnNHG4s+Hhw/7puCKclXED7p/qgo5c0Q38JnnVR+
	NIOJvBcfZP57TbZVBOddqYhf
X-Received: by 2002:a05:7300:7496:b0:389:a992:beeb with SMTP id 5a478bee46e88-389fc948884mr4467758eec.14.1797165922298;
        Sun, 13 Dec 2026 04:45:22 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm20753729eec.7.2026.12.13.04.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:21 -0800 (PST)
Date: Sun, 13 Dec 2026 20:45:03 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] platform/x86: bitland-mifs-wmi: Skip echoed hwmon
 queries
Message-ID: <ax6R8bxG5QbKydrw@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-2-1b315d8dd4db@gmail.com>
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
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-2-1b315d8dd4db@gmail.com>

On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> From: tsubaki39 <tsubakui39@gmail.com>
> 
> The same firmware also echoes GET requests for WMI_FN_FAN_SPEEDS
> (0x0d00) and WMI_FN_CPU_THERMOMETER (0x1600), leaving all hwmon
> attributes returning -EIO.
> 
> Check both functions during probe with bitland_mifs_query_echoed(),
> only expose supported sensor types in laptop_hwmon_is_visible(), and
> skip registering the hwmon device when neither is supported. Guard
> hwmon_notify_event() when fan sensors are absent.
> 
> Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 46 +++++++++++++++++++++++++++------
>  1 file changed, 38 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index a7d79925741..4aa05b8b45b 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -306,6 +306,8 @@ struct bitland_mifs_wmi_data {
>  	const struct bitland_mifs_quirks *quirks;
>  	enum platform_profile_option saved_profile;
>  	bool profile_saved;
> +	bool has_fans;
> +	bool has_temp;
>  };
>  
>  static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> @@ -630,6 +632,21 @@ static const char *const fan_labels[] = {
>  	"SYS", /* 2 */
>  };
>  
> +static umode_t laptop_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
> +				       u32 attr, int channel)
> +{
> +	const struct bitland_mifs_wmi_data *data = drvdata;
> +
> +	switch (type) {
> +	case hwmon_temp:
> +		return data->has_temp ? 0444 : 0;
> +	case hwmon_fan:
> +		return data->has_fans ? 0444 : 0;
> +	default:
> +		return 0;
> +	}
> +}
> +
>  static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  			     u32 attr, int channel, long *val)
>  {
> @@ -693,7 +710,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
>  };
>  
>  static const struct hwmon_ops laptop_hwmon_ops = {
> -	.visible = 0444,
> +	.is_visible = laptop_hwmon_is_visible,
>  	.read = laptop_hwmon_read,
>  	.read_string = laptop_hwmon_read_string,
>  };
> @@ -703,6 +720,20 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static int bitland_mifs_register_hwmon(struct bitland_mifs_wmi_data *data)
> +{
> +	struct device *dev = &data->wdev->dev;
> +
> +	data->has_fans = !bitland_mifs_query_echoed(data, WMI_FN_FAN_SPEEDS);
> +	data->has_temp = !bitland_mifs_query_echoed(data, WMI_FN_CPU_THERMOMETER);
> +	if (!data->has_fans && !data->has_temp)
> +		return 0;
> +
> +	data->hwmon_dev = devm_hwmon_device_register_with_info(dev, "bitland_mifs", data,
> +							       &laptop_chip_info, NULL);
> +	return PTR_ERR_OR_ZERO(data->hwmon_dev);
> +}
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
> @@ -965,6 +996,9 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  		platform_profile_cycle();
>  		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_HWMON:
> +		if (!data_ctx->has_fans)
> +			return NOTIFY_DONE;
> +
>  		fan_info = data;
>  
>  		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> @@ -1057,13 +1091,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	/* Register hwmon */
> -	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> -								   "bitland_mifs",
> -								   drv_data,
> -								   &laptop_chip_info,
> -								   NULL);
> -	if (IS_ERR(drv_data->hwmon_dev))
> -		return PTR_ERR(drv_data->hwmon_dev);
> +	ret = bitland_mifs_register_hwmon(drv_data);
> +	if (ret)
> +		return ret;
>  
>  	/* Register keyboard LED */
>  	drv_data->kbd_led.max_brightness = 3;
> 
> -- 
> 2.56.1
> 
> 
Hi,

The implementation looks clean and well-guarded. Once the Signed-off-by
identity issue for the series is addressed in v2, feel free to include:

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
