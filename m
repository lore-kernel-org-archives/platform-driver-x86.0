Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040298;
	b=2tvSSseOHm4M8L12JnDcZ5BLR8/VThWBmpATzoDCK9lG8c/3ml05s8tJrmuJ4Wg2enSq
	 hTX+Y5BCtGnxDim5C3vJdKerOqqJ250ywzO0KI+JXgNGvn7kQUG3RT7BC5sWORwhhxLCZ
	 dTVP7apcN/w2WiVm3UJE3+BdcQKfpLYzKBDCx+uP0hHFrJx9qa6j02ywyzOUHg+ZXjf42
	 aFfg5bVXqihogSWV456HsturdTx+frZIi6eoCMBM1BIy7riL1lF4NfRoVS9yXy2FdbVbK
	 ov4Hu1XbHUXGBkxJ6Ymz68zrNLyL2RtBAM4C6SzLf/sOMj4W6u2SGtYQwHfc9yNtY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=BiTiM0m4ZdsJNoV0Sc0pVfI/QHqBHPjT+J21mk38reU=;
	b=A0AOtIkPVZ1seZnVh2x5Hnry/BjhNsLx7Xibts4091dzrnRZVj6SNsJkDiY5FDaVnvyI
	 aJCW1m8k92Ldgl5zW62CVyZyVkDQdaKqOg+FhgN9leFz+5M3AGiHwYDb2cfOBFEf+PrB/
	 EAZIw27oxU4SpZCCnlhEFK/EjJJKZtLeAZL9R4jX/XioabrYf5gJ1/Lj0kVcBpH4wK11O
	 Fz6BADHMIymHs07pey83m8SgZD5wWZPsGrHXZyUgaeQLMHoVCZzAbaBjpalYXUBHBYuM3
	 R9+KVLqpZq0ueMWGAbCqDaEMqnJuhNDvQ2Lss9ScedRJnDC0p55wLULZFbU7DGv02cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GbS8i53x;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D594B606A31C;
	Mon, 30 Nov 2026 12:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D594B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GbS8i53x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040298; x=1827576298;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=BiTiM0m4ZdsJNoV0Sc0pVfI/QHqBHPjT+J21mk38reU=;
  b=GbS8i53xMOsQAStO7rY0skj0x4b5FXBlWy4h13RtC8EHSU8qgIVFDsyX
   l/7skfstAxxVWmeKT7XiXs/x58V0mZ3dIYmFeKaE+A/k5Dfb23tSJv4Fq
   DBdrIpA1rrfPNqUGV8l1vAhqLxg+UVJ2BJdMBlISlQU/Dxp+pass0Bzbc
   naJFJwZPAXPXcVkrhXkHMj++9tIyCrRX+Taty1CLqnADbzhsHVoybQfeV
   PahY1vYUF2pJ9yMzrbuYbhGkAVddre0n3535K0ElrFgIlW1C8a4xwiVHm
   xtmoXroH2DVdim0GgMw+rOLHsyBAjNAfl3W10+yHw/J3/i3g4X8cxxIMC
   g==;
X-CSE-ConnectionGUID: MkzVgwq2TMKt9QZC9VAdvg==
X-CSE-MsgGUID: mJn/H5hNSvS4Lz8fFPE67g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4830574"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4830574"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:04:57 -0800
X-CSE-ConnectionGUID: BqhDncttQIiRUROYf2yOEQ==
X-CSE-MsgGUID: LJwMYNClRYelVef3lqzMrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12812081"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:04:55 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 30 Nov 2026 14:04:52 +0200 (EET)
To: Bozhen Peng <bozhenpeng93@gmail.com>
cc: Mingyou Chen <qby140326@gmail.com>, 
    Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
    Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
    Randy Dunlap <rdunlap@infradead.org>, Jonathan Corbet <corbet@lwn.net>, 
    platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
In-Reply-To: <eb0668d7-7332-4280-92e7-eceb3ed89a01@gmail.com>
Message-ID: <95d745e7-4156-a8c0-718b-dde79837b5ad@linux.intel.com>
References: <eb0668d7-7332-4280-92e7-eceb3ed89a01@gmail.com>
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

On Sun, 29 Nov 2026, Bozhen Peng wrote:

> My WUJIE15 PRO HPT uses performance (0), balanced (1) and low-power (2),
> which differ from the default mapping.
> 
> USB-C is its only external power input. I use the ACPI adapter's _PSR to
> check power because the USB-C supply's cached ONLINE value can be stale
> after unplugging during suspend. Failed or invalid queries return an error.
> 
> HPT reports two fans, in Fan 2/Fan 1 order, and no CPU temperature. I hide
> the unsupported GPU mode, keyboard RGB mode and fan-boost controls, while
> keeping keyboard backlight brightness available.
> 
> Link: https://lkml.iu.edu/hypermail/linux/kernel/2611.2/17183.html
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
> Thanks everyone for your work, and Mingyou for the reminder! I've ported
> the WUJIE15 PRO HPT support to the new quirks framework.
> 
> Changes in v3:
> - Use the existing quirks table on the post-merge pdx86/for-next base,
>   as Mingyou suggested.
> - Drop the redmi-wmi change now that the drivers have been merged.
> - Drop the model-specific documentation section.
> 
> I built the x86-64 kernel and modules and booted the matching 7.4.0-rc2
> kernel on my WUJIE15 PRO HPT. I checked that the Bitland profile choices
> are low-power, balanced and performance.
> 
> I tested s2idle resume. It kept performance with the charger connected
> and restored balanced after I unplugged the charger during sleep.
> 
>  drivers/platform/x86/bitland-mifs-wmi.c | 134 +++++++++++++++++++++++++++++---
>  1 file changed, 124 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 7bad8942249d43bd378d7adf8da26261fd684df7..88b35afe02a3ce65d53433387e23b848e4e64d29 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -94,10 +94,24 @@ struct bitland_profile_entry {
>  	bool battery;	/* Set in place of the AC entry while on battery */
>  };
>  
> +struct bitland_hwmon_config {
> +	const struct hwmon_chip_info *chip_info;
> +	const char * const *fan_labels;
> +	size_t num_fans;
> +};
> +
> +static const struct bitland_hwmon_config default_hwmon_config;
> +static const struct bitland_hwmon_config hpt_hwmon_config;

It's bit annoying we need to do forward declarations so it would be nice 
to reorganize things so it wouldn't be necessary but given we've influx of 
new devices I'd not do major code rearrangement at this point.

> +
> +static int bitland_hpt_check_performance_capability(void);
> +
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
>  	size_t num_profile_entries;
> +	int (*check_performance_capability)(void);
> +	const struct bitland_hwmon_config *hwmon;

The hwmon refactoring should be in a separate change so please make this a 
series. Also see if you can move some other parts into own patches 
preceeding the add support to X device change.

It will be easier to review when you split things logically into smaller 
chunks.

-- 
 i.

>  
> +	bool disable_extra_controls;
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
>  };
> @@ -140,6 +154,20 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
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
> @@ -155,6 +183,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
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
> @@ -344,6 +380,25 @@ static int laptop_profile_get(struct device *dev,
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
> @@ -353,6 +408,9 @@ static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
>  	struct bitland_mifs_output_head_rc output;
>  	int ret;
>  
> +	if (data->quirks->check_performance_capability)
> +		return data->quirks->check_performance_capability();
> +
>  	if (data->quirks->skip_ac_type_check)
>  		return power_supply_is_system_supplied() > 0 ? 0 : -EOPNOTSUPP;
>  
> @@ -552,12 +610,21 @@ static const struct platform_profile_ops laptop_profile_ops = {
>  	.profile_set = laptop_profile_set,
>  };
>  
> -static const char *const fan_labels[] = {
> +static const char * const default_fan_labels[] = {
>  	"CPU", /* 0 */
>  	"GPU", /* 1 */
>  	"SYS", /* 2 */
>  };
>  
> +/* The HPT firmware returns Fan 2 before Fan 1. */
> +static const char * const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
> +
> +static const struct bitland_hwmon_config *
> +bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
> +{
> +	return data->quirks->hwmon ?: &default_hwmon_config;
> +}
> +
>  static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  			     u32 attr, int channel, long *val)
>  {
> @@ -603,13 +670,15 @@ static int laptop_hwmon_read_string(struct device *dev,
>  				    enum hwmon_sensor_types type, u32 attr,
>  				    int channel, const char **str)
>  {
> -	if (type == hwmon_fan && attr == hwmon_fan_label) {
> -		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
> -			*str = fan_labels[channel];
> -			return 0;
> -		}
> -	}
> -	return -EINVAL;
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
> +
> +	if (type != hwmon_fan || attr != hwmon_fan_label ||
> +	    channel < 0 || channel >= config->num_fans)
> +		return -EINVAL;
> +
> +	*str = config->fan_labels[channel];
> +	return 0;
>  }
>  
>  static const struct hwmon_channel_info *laptop_hwmon_info[] = {
> @@ -620,6 +689,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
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
> @@ -631,6 +706,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static const struct hwmon_chip_info hpt_chip_info = {
> +	.ops = &laptop_hwmon_ops,
> +	.info = hpt_hwmon_info,
> +};
> +
> +static const struct bitland_hwmon_config default_hwmon_config = {
> +	.chip_info = &laptop_chip_info,
> +	.fan_labels = default_fan_labels,
> +	.num_fans = ARRAY_SIZE(default_fan_labels),
> +};
> +
> +static const struct bitland_hwmon_config hpt_hwmon_config = {
> +	.chip_info = &hpt_chip_info,
> +	.fan_labels = hpt_fan_labels,
> +	.num_fans = ARRAY_SIZE(hpt_fan_labels),
> +};
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
> @@ -809,7 +901,27 @@ static const struct attribute *const laptop_attrs[] = {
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
> +	if (data->quirks->disable_extra_controls)
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
> +static const struct attribute_group laptop_group = {
> +	.attrs_const = laptop_attrs,
> +	.is_visible_const = laptop_attr_is_visible,
> +};
> +
> +static const struct attribute_group *laptop_groups[] = {
> +	&laptop_group,
> +	NULL
> +};
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
> @@ -900,6 +1012,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  {
> +	const struct bitland_hwmon_config *hwmon;
>  	struct bitland_mifs_wmi_data *drv_data;
>  	enum bitland_wmi_device_type dev_type =
>  		(enum bitland_wmi_device_type)(unsigned long)context;
> @@ -971,10 +1084,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register hwmon */
> +	hwmon = bitland_hwmon_config(drv_data);
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
>  								   "bitland_mifs",
>  								   drv_data,
> -								   &laptop_chip_info,
> +								   hwmon->chip_info,
>  								   NULL);
>  	if (IS_ERR(drv_data->hwmon_dev))
>  		return PTR_ERR(drv_data->hwmon_dev);
> 
> base-commit: 9c82959c37bf69c2ace8a0f975cf2129ec1fd982
> 
