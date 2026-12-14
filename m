Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254343;
	b=yPi9HFiADF/bXmGnz/BTBL4Yj79yrBzcKg+HUIu9p/uNujNPetuZO3j8u8vmCY2tpjAK
	 ++N+6FN5FeL/3Bs+FBPZYIY1Qm9G8fRYIJyIeueNHYodsPiYz+XygzwN6olYpUFb0lx6+
	 9wZC3OP9o7MkIDmfpinHcs1ARAaM2LqyZeLRzqomtQbeRRHIVP0w+ATOT0VnqVPnp9BWd
	 zYRpCarTCdQc1vvqCDA2Gt5HoQd8Iot2FlQe7aK4vcJCsopYtdOu2UHwAKU8J6cfBqgeA
	 sP1bG/1ss0aP12jvazJjchb/+wXm0QrYBtRz/QkEqnzuDNiAc2NCwFQj8mt2dy9Z0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254343;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Ge+l4sKaFzmtQCghvDhmVltyrp5TRpOFZwC60e4AJ/E=;
	b=IYo3shsQ+qTSzFNDLwQvZg11I9xvZD24JlIedQky5U7Q7JPmHxyX8UPr5V+TMbtGxAcJ
	 /Se3v7nEmuWJA6PxmF1jsZgNzSrMZyrKUov7WfUdS4RbSWnivhakOpkstlRvpk6bVPCr/
	 qa/swFfK+SfAMKBFqjXD/E7Ix90VLWjJBTdwhuZwwdcHl2H0a5tkrpizXwAGVqtaScU67
	 3cU05lWR2qnRv6+05P2LIIKXaGeb9Qx9t18EevHIxB6A9J48krrCZz0x4ZJ8peoR/GyDU
	 q8X1YTs857WfQiUedBbxVUoATjiO90nEz0uyWQYA6HXe4TYvsx2ztF654eU5emQ2yVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bMKIOoAh;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7351D606A31D;
	Mon, 14 Dec 2026 13:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7351D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bMKIOoAh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797254343; x=1828790343;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Ge+l4sKaFzmtQCghvDhmVltyrp5TRpOFZwC60e4AJ/E=;
  b=bMKIOoAhWv2ODRcJxQVvc054t1w8/pWktoxNjQKYGgUatTupVwpkNPNw
   VpzeyMwKLx+EbnjW8gxIXeK9/tmegd4fyiCFLujJy28D5Qzx7QZkkx/hR
   79YD9mb/hJGL3pJP+B1CQE5Z/uA2MO1QapUKbo4o5i/7oAXftt1EQazAM
   qR6CTXbzsPq/ibWRD2U0RJGmqbr/DUFsPMJIW2tfnAuubDAu2BYTSCk4l
   lzeqT++giiJoqyTaSCdICIKN5n2P0q7dyKkpq3nrQUykbtIWSnjijiDOC
   bl4gzGpVH2NRzXLTYD6hApf/L/kVttjU45/Ucyzp0mRgFc2z0wpGWyr6j
   A==;
X-CSE-ConnectionGUID: TaOn5LXtTIWoCUta7lUyZQ==
X-CSE-MsgGUID: 4zGzLLGASGG3sM2VpLBHFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6152268"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6152268"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:19:02 -0800
X-CSE-ConnectionGUID: LeyBTFvzReO6fVhVIDohfQ==
X-CSE-MsgGUID: k6cLmiCYRpy4HRIJI7WaKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18620339"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:18:56 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 15:18:52 +0200 (EET)
To: Anton Karasev <uselessfire@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, W_Armin@gmx.de, qby140326@gmail.com, 
    ilya.gladyshev@linux.dev, chris@miget.com, kento@kekto.ru, 
    wolf109909@outlook.com, vlku.milos.fun@gmail.com, btx342@gmail.com, 
    zsanya322@gmail.com, i@rsplwe.com, bozhenpeng93@gmail.com, 
    martiya.ar@gmail.com, nika@nikableh.moe
Subject: Re: [PATCH] platform/x86: bitland-mifs-wmi: Only expose kb_mode when
 it is supported
In-Reply-To: <20261008-bitland-kb-mode-v1-uselessfire@gmail.com>
Message-ID: <d929cf74-2689-2672-22a0-da7f1189f5d1@linux.intel.com>
References: <20261008-bitland-kb-mode-v1-uselessfire@gmail.com>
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

On Thu, 8 Oct 2026, Anton Karasev wrote:

> WMI_FN_RGB_KB_MODE is the RGB keyboard mode on the Bitland machines this
> driver was written for, but the driver also binds to Xiaomi laptops with
> the same WMI interface, where the function is the battery interface of
> the firmware. kb_mode_store() sends the mode in payload[0] only. On the
> Redmi Book Pro 16 2024 (TM2309), and per Milos Vlku's reading of its
> ACPI tables on the Redmi Book Pro 14 2024 (TM2307), payload[0] selects
> the subcommand there, and "fixed" (2) is the charge limit; as the value
> field stays 0, the SET turns the limit off. Writing "fixed" to kb_mode
> therefore turns off the battery charge limit, even where the write
> reports an error.
> 
> That firmware does not handle the GET that kb_mode_show() sends: the
> reply is all zeros, and with commit 23cc56f6dea6 ("platform/x86:
> bitland-mifs-wmi: Detect failed function calls") bitland_mifs_wmi_call()
> fails with -EIO for it, so kb_mode cannot be read there anyway.
> 
> Do that GET once at probe time and only expose kb_mode if it succeeds.
> A DMI list would have to name every Xiaomi model with this interface;
> the failed GET covers any firmware that does not implement it. On
> machines where kb_mode can be read, nothing changes. The attribute also
> disappears from the event device, where it never worked.
> 
> Fixes: dc1ec4fa86b2 ("platform/x86: bitland-mifs-wmi: Add new Bitland MIFS WMI driver")
> Link: https://lore.kernel.org/all/20260930015058.3076905-1-uselessfire@gmail.com/
> Link: https://lore.kernel.org/all/CAObHBTwnv+kEaFdCp+cr31HtdSo3CaRq84T8vr-Pm75yZMTHqQ@mail.gmail.com/
> Signed-off-by: Anton Karasev <uselessfire@gmail.com>
> ---
> This is against pdx86 for-next and relies on 23cc56f6dea6, which is
> not in mainline yet: without it the GET "succeeds" on that firmware and
> kb_mode stays. So please take it via for-next only. Stable kernels
> since 7.1 have the same problem, but a backport would first need
> 23cc56f6dea6 together with 4cfc3631d4ca and, for the Xiaomi models,
> Chris's "Only check the function id of GET responses".
> 
> It does not depend on Mingyou's v9 series. Either can go first: the
> other then applies with "git am -3", because this patch replaces the
> ATTRIBUTE_GROUPS(laptop) line, which is context in the keymap hunk of
> v9 2/5.
> 
> Tested on the TM2309: for-next as is shows kb_mode and reading it fails
> with -EIO; with this patch kb_mode is gone, and gpu_mode, fan_boost and
> platform_profile are unchanged.
> 
> Mingyou, Rsplwe, Bozhen: on your Bitland machines kb_mode should still
> be there, read back the current mode, and writing a mode should still
> change the keyboard lighting. If it is gone, loading the module with
> dyndbg=+p prints the error from the probe. Milos, Junwen (TM2307),
> Aleksandr (TM2309), Chris, Kento, Yuming (Xiaomi Book Pro 14): on your
> machines kb_mode should be gone; if it is still there on the Book Pro
> 14, its firmware answers that GET, and this check does not cover it.
> 
>  drivers/platform/x86/bitland-mifs-wmi.c | 57 ++++++++++++++++++++++---
>  1 file changed, 50 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index dd1648b7d..d95a02159 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -155,6 +155,7 @@ struct bitland_fan_notify_data {
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> +	bool has_kb_mode;
>  	struct led_classdev kbd_led;
>  	struct notifier_block notifier;
>  	struct input_dev *input_dev;
> @@ -520,26 +521,38 @@ static const char *const kb_mode_strings[] = {
>  	"custom",	/* 3 */
>  };
>  
> -static ssize_t kb_mode_show(struct device *dev, struct device_attribute *attr,
> -			    char *buf)
> +static int bitland_kb_mode_get(struct bitland_mifs_wmi_data *data, u8 *mode)
>  {
> -	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	struct bitland_mifs_input input = {
>  		.operation = cpu_to_le16(WMI_METHOD_GET),
>  		.function = cpu_to_le16(WMI_FN_RGB_KB_MODE),
>  	};
>  	struct bitland_mifs_output res;
> -	u8 mode_val;
>  	int ret;
>  
>  	ret = bitland_mifs_wmi_call(data, &input, &res);
>  	if (ret)
>  		return ret;
>  
> -	mode_val = res.data[0];
> -	if (mode_val >= ARRAY_SIZE(kb_mode_strings))
> +	if (res.data[0] >= ARRAY_SIZE(kb_mode_strings))
>  		return -EPROTO;
>  
> +	*mode = res.data[0];
> +
> +	return 0;
> +}
> +
> +static ssize_t kb_mode_show(struct device *dev, struct device_attribute *attr,
> +			    char *buf)
> +{
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +	u8 mode_val;
> +	int ret;
> +
> +	ret = bitland_kb_mode_get(data, &mode_val);
> +	if (ret)
> +		return ret;
> +
>  	return sysfs_emit(buf, "%s\n", kb_mode_strings[mode_val]);
>  }
>  
> @@ -604,7 +617,23 @@ static const struct attribute *const laptop_attrs[] = {
>  	&dev_attr_fan_boost.attr,
>  	NULL,
>  };
> -ATTRIBUTE_GROUPS(laptop);
> +
> +static umode_t laptop_attr_is_visible(struct kobject *kobj,
> +				      const struct attribute *attr, int n)
> +{
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
> +
> +	if (attr == &dev_attr_kb_mode.attr && !data->has_kb_mode)
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
> +static const struct attribute_group laptop_group = {
> +	.attrs_const = laptop_attrs,
> +	.is_visible_const = laptop_attr_is_visible,
> +};
> +__ATTRIBUTE_GROUPS(laptop);
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, WMI_EVENT_OPEN_APP, { KEY_PROG1 } },
> @@ -666,6 +695,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		.default_label = ":" LED_FUNCTION_KBD_BACKLIGHT,
>  		.devname_mandatory = true,
>  	};
> +	u8 kb_mode;
>  	int ret;
>  
>  	drv_data = devm_kzalloc(&wdev->dev, sizeof(*drv_data), GFP_KERNEL);
> @@ -699,6 +729,19 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return input_register_device(drv_data->input_dev);
>  	}
>  
> +	/*
> +	 * WMI_FN_RGB_KB_MODE is the RGB keyboard mode on the machines this
> +	 * driver was written for, but some firmware uses the function for
> +	 * something else and does not answer this GET. On some Xiaomi models
> +	 * it is the battery interface, where the SET that kb_mode_store()
> +	 * sends for "fixed" turns the charge limit off. Only expose kb_mode
> +	 * when its GET works.
> +	 */
> +	ret = bitland_kb_mode_get(drv_data, &kb_mode);
> +	if (ret)
> +		dev_dbg(&wdev->dev, "kb_mode not supported (%d), hiding it\n", ret);
> +	drv_data->has_kb_mode = !ret;
> +
>  	/* Register platform profile */
>  	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
>  							  &laptop_profile_ops);
> 
> base-commit: 98f039265e580291d5e76a11b2072541fbb1c393
> 

This doesn't apply cleanly. Could you rebase rebase it.

-- 
 i.

