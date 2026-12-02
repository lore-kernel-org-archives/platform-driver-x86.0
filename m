Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189615;
	b=K+0w+DaBjSaYYLeBvD29HTySBrnKKv/dWY/IDgg5dX9D4fCsrVzufp3f9cJEgRSqiX5I
	 kDm6xLSjQzhKkjnsj3GLUtcCC3ZcgFE4pNmGtUInZZyjSf8b3CPX0EC9Wv/omm222Bqck
	 qKp7MUvjxWNOkNNXhr3ElY1hJPWNxPBiyZFUJCvGHp8Bi1AUxSEBA1cyLhtAR4d09lnRD
	 TzaM8ce9jSB3abQQWY7uo4JDjIclPg9PqD3AkwIQIavWx1+8R2GVcp6uUtdCx9aXb6Jjs
	 DiRuJ2LMYn1BJGz4mpQUfPmAx0MtdL4DtMiNRCDfnR8/HaLHVlLxvHITrh4PYcWBV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oNdkHq8YcsFWnADFZPLrA8NmvLWbbVhBWn6hRJmQrOk=;
	b=TsYzt01d4S5DEM+DIDWUtG9MWqQcl/Za/kHvhzngrt9+YNj5gKGdRUoq04LttWv6hXAx
	 tt4yjaURIgSfF5aGSRwMbagy9FzOq98c+BLx/xjqGiIXVDyeEISUC/OMyLZhSSdFKX0IF
	 sMNyMFHpzsU8I5lKJtzWpmXxl2nf/U5x9wR2kNdAchxjJWXb9ZH9TYfT7MmxUDFut2IB8
	 Qafz/ErUg0ivMPCUhwhBB5/8rXsizGtjUf5fabz2L8B7qvk5XbRaG1N3VxsMGqn/yuLQ4
	 iWMOMHeYxN2Er5IxMrgxm54MEO/Sd/599irwZjPZNr3LsBxA8oWoV9tz1g6oAGJzS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDIoYm0U;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B79606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 05:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDIoYm0U
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso4966536a12.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 21:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796189614; x=1796794414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oNdkHq8YcsFWnADFZPLrA8NmvLWbbVhBWn6hRJmQrOk=;
        b=yDIoYm0UsusUgks6GIz/pVkhECG3ElFNfBiL1mAvk2nU3EjHuGuQjHV9PUioMbg/q9
         KGtRRfBx06qf2LS5XZovNhXetfUJ9N/0pve8iw/ooNRBhc6+MAZjY4eQNqILtJzgCQyr
         SVEhM3mfB4LatfTWGKyCKl4D8DZ7Bw365WufwpQ7vtVjeyIzgdIVVhXawjFO+q+Tr97z
         3V4ldgssFQW3dGxDwT4jiM2yQzQC54iaQS/S5xexEdycXnwH5Y/5qdUiylbPIaPCQhJC
         ryhBkfKAl0m9WUUEJNsJnOnXHEyyZTfz95CJPCwWkOj9EB8cMxoD5Y2iXMEyXf8igh77
         j/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189614; x=1796794414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oNdkHq8YcsFWnADFZPLrA8NmvLWbbVhBWn6hRJmQrOk=;
        b=ihIv/HviILjMRilxtxUG4n9bJCpX7QsgL1SsXecb4i194Q/s/PaXz2K1opoEtnBhK4
         9ODhsyOLXfAIZZyzhwmXrrLGvO7MaHtOJMbmoAvBq1sQUTCnvJaRT+oi6olcsVYluQ28
         EISeBvJ8cixr5rkeoY6Aqjb+3ITeBFiMaaY1+IuU67wVQtfjNDGetCg8eLND5Yhqb+w9
         lc29CjQ2Lzio12E3RySj+HhwaZfQBLaAWc/BtUuvHtFh4npD0RCTZOuLWu/JFDeZngBa
         WyodcmhoVfHN767x+DhKYYM1j++6VGsuJqCc2UUSdID2WmbjWJ04DthWrNBoRgZ1xq1Q
         4n6Q==
X-Forwarded-Encrypted: i=1; AL+hErG+2Qq5OzgHK8FTSKFJqmbuyy3HM5Y30fJ6Dfo21Gu4btnmsC/I14tAcX4eDnaWMB6Sd0o8dh5YmU9PcuUhGlzuyGbU@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hfgsv3+ogdTrK1+fMlZRcvv+LSdqa8kiFpEWuYUvQHkCXA53h
	xuxFDz3l7c9DeTdEoyHGvGyovuNDavt5N/jC3QCzmnjf9lSCly26FLLr
X-Gm-Gg: AZFdTZdVEPT5AR2hY1bY7kmzWNdYxoAS4zUSmBg+2wGiDjyXxfR33xFaeWQX0jgmnYa
	o5nPVuVqKSWrSPL5vsuwIAZYA0pgR3R+7DyFRpx6wXaaqeEAfjBZ1uixzDMbrFrBR9f6ctL37PZ
	AKZnZfHnsO0mhHr1i6OBYxtYks6tVm5QoFuYhzoHY/H91W+Ylt4FDQGbcj2gmpCHuJ65BMti7J2
	emZhbhi1zwhcg4HEcMfaAIxBDgMQKvkJIvQ1tbt+Ijb6N5QxDKQXfWnoI9OpBxhYe+HECcomeT9
	KIgHJqHgRqz8wwhClKr4B8XgD4g2coy2Uc7lsiHPnIg4Zg2T+YWVg97BrcaGILsSOQAwpyGhhv2
	LxkTl8xD5pAeGSbw+4mDFXPXJNxZxFQ7aGJNRpn5jONmKgPxAORgzNFi3G0wAEJOeJrwiD2reAb
	Qs7dVcX4kbpzI9ngzyokPgXV/WzvRO6jSX8g9CFBV/yAjuH2XWnEnhHGycObL3e9Fv8P0Rvyqui
	j4CI8YzBUugELVNcUHtiEko4579rmqr48H1woILwEbMzdc5Rh0PnXCQFKWzFitJ7vfCSJEKxevN
	jepVTstblMZX1MmxVwY1xcqTVUDX
X-Received: by 2002:a17:90b:5887:b0:3aa:fc22:8aad with SMTP id 98e67ed59e1d1-3b41c97c995mr40910323a91.54.1796189613703;
        Tue, 01 Dec 2026 21:33:33 -0800 (PST)
Received: from localhost ([2408:8210:2436:950:d967:5f76:cd5a:951d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm45247631a91.5.2026.12.01.21.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:33:33 -0800 (PST)
Date: Wed, 2 Dec 2026 13:33:26 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15
 PRO HPT
Message-ID: <aw-qyP2P1HzsHA7U@qby-laptop>
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
 <b0118628-c048-4e01-ad84-5e081977adb2@gmail.com>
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
In-Reply-To: <b0118628-c048-4e01-ad84-5e081977adb2@gmail.com>

On 26/12/01 08:04PM, Bozhen Peng wrote:
> My WUJIE15 PRO HPT uses performance (0), balanced (1) and low-power (2),
> which differ from the default mapping.
> 
> USB-C is its only external power input. I use the ACPI adapter's _PSR to
> check power because the USB-C supply's cached ONLINE value can be stale
> after unplugging during suspend. Failed or invalid queries return an error.

I don't agree with this method, here's why:
I think this is just a temporary workaround, it doesn't solve the actual
stale state problem in the power_supply subsystem.

Is there a reason this can't be fixed in the underlying USB-C driver's
resume path instead (likely under drivers/usb/typec/ucsi/)?

> 
> HPT reports two fans, in Fan 2/Fan 1 order, and no CPU temperature. I hide
> the unsupported GPU mode, keyboard RGB mode and fan-boost controls, while
> keeping keyboard backlight brightness available.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 64 +++++++++++++++++++++++++
>  1 file changed, 64 insertions(+)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 9fa77e667a1a8ec7e152555fd47a56711e484095..88b35afe02a3ce65d53433387e23b848e4e64d29 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -101,6 +101,9 @@ struct bitland_hwmon_config {
>  };
>  
>  static const struct bitland_hwmon_config default_hwmon_config;
> +static const struct bitland_hwmon_config hpt_hwmon_config;
> +
> +static int bitland_hpt_check_performance_capability(void);
>  
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
> @@ -151,6 +154,20 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.skip_ac_type_check = true,
>  };
>  
> +static const struct bitland_profile_entry hpt_profile_entries[] = {
> +	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
> +	{ PLATFORM_PROFILE_BALANCED,    0x01 },
> +	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
> +};
> +
> +static const struct bitland_mifs_quirks hpt_quirks = {
> +	.profile_entries = hpt_profile_entries,
> +	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
> +	.check_performance_capability = bitland_hpt_check_performance_capability,
> +	.hwmon = &hpt_hwmon_config,
> +	.disable_extra_controls = true,
> +};
> +
>  static const struct dmi_system_id bitland_mifs_dmi_table[] = {
>  	{
>  		.matches = {
> @@ -166,6 +183,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
>  		},
>  		.driver_data = (void *)&tm2424_quirks,
>  	},
> +	{
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
> +		},
> +		.driver_data = (void *)&hpt_quirks,
> +	},
>  	{}
>  };
>  
> @@ -355,6 +380,25 @@ static int laptop_profile_get(struct device *dev,
>  	return -EINVAL;
>  }
>  
> +static int bitland_hpt_check_performance_capability(void)
> +{
> +	struct acpi_device *adapter;
> +	unsigned long long online;
> +	acpi_status status;
> +
> +	adapter = acpi_dev_get_first_match_dev("ACPI0003", NULL, -1);
> +	if (!adapter)
> +		return -ENODEV;
> +
> +	/* USB-C ONLINE may be stale on resume; _PSR reads current EC state. */
> +	status = acpi_evaluate_integer(adapter->handle, "_PSR", NULL, &online);
> +	acpi_dev_put(adapter);
> +	if (ACPI_FAILURE(status) || online > 1)
> +		return -EIO;
> +
> +	return online ? 0 : -EOPNOTSUPP;
> +}
> +
>  static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
>  {
>  	struct bitland_mifs_input input = {
> @@ -572,6 +616,9 @@ static const char * const default_fan_labels[] = {
>  	"SYS", /* 2 */
>  };
>  
> +/* The HPT firmware returns Fan 2 before Fan 1. */
> +static const char * const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
> +
>  static const struct bitland_hwmon_config *
>  bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
>  {
> @@ -642,6 +689,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
>  	NULL
>  };
>  
> +static const struct hwmon_channel_info *hpt_hwmon_info[] = {
> +	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_LABEL,
> +			   HWMON_F_INPUT | HWMON_F_LABEL),
> +	NULL
> +};
> +
>  static const struct hwmon_ops laptop_hwmon_ops = {
>  	.visible = 0444,
>  	.read = laptop_hwmon_read,
> @@ -653,12 +706,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static const struct hwmon_chip_info hpt_chip_info = {
> +	.ops = &laptop_hwmon_ops,
> +	.info = hpt_hwmon_info,
> +};
> +
>  static const struct bitland_hwmon_config default_hwmon_config = {
>  	.chip_info = &laptop_chip_info,
>  	.fan_labels = default_fan_labels,
>  	.num_fans = ARRAY_SIZE(default_fan_labels),
>  };
>  
> +static const struct bitland_hwmon_config hpt_hwmon_config = {
> +	.chip_info = &hpt_chip_info,
> +	.fan_labels = hpt_fan_labels,
> +	.num_fans = ARRAY_SIZE(hpt_fan_labels),
> +};
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
