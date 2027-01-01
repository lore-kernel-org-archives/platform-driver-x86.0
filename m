Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764691;
	b=1nL8L5pgONcxz84XvMrThF8VkA3jyEkJqgA1f8UTa9C+SQbWa/potvsQzIV3JHC7qA9U
	 sVIla4K6kIP5iuS6EhdNJkFTiHbVZ6O7ts0OpZaAaYblIPNziE7e0gmwk9oBcUojl0U4g
	 +9X8WOJItgdMrMpXDayUa2B87NKPAPGphmBndnEKOv7A596jeaEt81Hvvzt2H38QPt6os
	 1mbhNCCjiB/fyVqXJ2e61nBZSNVZl4eDvQBMyW4YewGRk0maZCiDyAsB0vTSFnAw5UgOO
	 rxf89Mm8bQulYOxOwVMc9UedTKi3Xjy9l/p5dPD83toliufisSx11OY3psngKA5srFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=UfzMsnA+QAwbbeoIGMMYeqXrRohllG3gVPCxB/trpns=;
	b=4sfc9geGGZMkwSKxbFesgD1hRZR0DMS+vAVVoihvO2ukXGy1EB9vpfvRPvJ3PLM/EQMM
	 Iwtbel/GDZ/mBU4j7r76Sn7wwPWkUmCaGCz+jsnD1NQlusdZXpV3i6TeOIdcGBP2KkfrX
	 WeNmuN2O6ziS2SwUXViLtFWMWjQgul9kLgDAUwsx2tyWvdUrqMkyzxyQJTxGQxG1aIgsU
	 DA1Kem0Fxkr0NdZLnbhbSqpa1OqiIJavYC0f7uI6Sn6MimyZHBqzVIE9L//f3DpYKuim7
	 7+04p5wZ/ghBODm1Vpm4o0CHGJl4620j5QrQ6hYeb25lrIzL0bA1ZW0rLXfrimU//VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WlQ8kmYd;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA52606A31F;
	Fri,  1 Jan 2027 00:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WlQ8kmYd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798764691; x=1830300691;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=UfzMsnA+QAwbbeoIGMMYeqXrRohllG3gVPCxB/trpns=;
  b=WlQ8kmYd7/S+5O6ktr1BFawuQAYEMhyBN4TJLr18QJm5ZiXeHvapPG3q
   xw2Sya7zsjPCg3eN+i/iALwcjfSljj2m8vkofi3aG3Ne2rFUX7HY/rcFl
   ibcz5ngDZBVoYGuWWUOXroDjHtdu719QWu+uuvmpHAiVWFu+ITYpNeBt2
   sjhs9pBsTLjatLbjglc8dlt0XerdFGD80VspdGTbkWEq6caZvInZKmcDu
   xugekze4MzLbM0S5Cnd+PsAWaezhC5LZXCSTTa1THYpc6wpuFCgOpCWik
   ihjdLZGRoNw0XkLZFKPVGbsLhle+xxXZz2SmW8OORFiLX+XPMv2owtv2z
   A==;
X-CSE-ConnectionGUID: k62YY47AQ+aS76zvj3V3jw==
X-CSE-MsgGUID: r01+AAzMT+OETNkJvFNhEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7648332"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7648332"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:51:30 -0800
X-CSE-ConnectionGUID: PGrwd7m8SdOlUKxUtW7nhQ==
X-CSE-MsgGUID: otbYX1sbRpuM2ZBNTi5bug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21293207"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.167])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:51:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 1 Jan 2027 02:51:24 +0200 (EET)
To: Jacob Robertson <jdrober98@gmail.com>
cc: dan.scally@ideasonboard.com, sakari.ailus@linux.intel.com, 
    Hans de Goede <hansg@kernel.org>, linux-media@vger.kernel.org, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: int3472: Add board data for Panasonic
 CF-33 Mk1
In-Reply-To: <20261231172441.3932-1-jdrober98@gmail.com>
Message-ID: <62fb3abc-674f-43df-46f9-d83faa175e7a@linux.intel.com>
References: <20261231172441.3932-1-jdrober98@gmail.com>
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

On Thu, 31 Dec 2026, Jacob Robertson wrote:

> The Panasonic CF-33 Mk1 is missing board data for the TPS68470 PMIC. This is required to power the OV8858 rear camera sensor and DW9714 VCM. Add table entries to configure the regulators and GPIOs.

Please wrap this properly.

--
 i.

> 
> Signed-off-by: Jacob Robertson <jdrober98@gmail.com>
> ---
>  .../x86/intel/int3472/tps68470_board_data.c   | 108 ++++++++++++++++++
>  1 file changed, 108 insertions(+)
> 
> diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
> index 3710b485e0f0..4e8b94df199c 100644
> --- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
> +++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
> @@ -364,6 +364,88 @@ static const struct tps68470_regulator_platform_data intel_nvl_tps68470_pdata =
>  	},
>  };
>  
> +/* Settings for Panasonic CF-33-1 Rugged Tablet */
> +
> +static struct regulator_consumer_supply int3477_core_consumer_supplies[] = {
> +	REGULATOR_SUPPLY("dvdd", "i2c-INT3477:00"),
> +};
> +
> +static struct regulator_consumer_supply int3477_ana_consumer_supplies[] = {
> +	REGULATOR_SUPPLY("avdd", "i2c-INT3477:00"),
> +};
> +
> +static struct regulator_consumer_supply int3477_vcm_consumer_supplies[] = {
> +	REGULATOR_SUPPLY("vcc", "i2c-INT3477:00-VCM"),
> +};
> +
> +static struct regulator_consumer_supply int3477_vsio_consumer_supplies[] = {
> +	REGULATOR_SUPPLY("dovdd", "i2c-INT3477:00"),
> +};
> +
> +static const struct regulator_init_data panasonic_cf33_1_tps68470_core_reg_init_data = {
> +	.constraints = {
> +		.min_uV = 1200000,
> +		.max_uV = 1200000,
> +		.apply_uV = true,
> +		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
> +	},
> +	.num_consumer_supplies = ARRAY_SIZE(int3477_core_consumer_supplies),
> +	.consumer_supplies = int3477_core_consumer_supplies,
> +};
> +
> +static const struct regulator_init_data panasonic_cf33_1_tps68470_ana_reg_init_data = {
> +	.constraints = {
> +		.min_uV = 2815200,
> +		.max_uV = 2815200,
> +		.apply_uV = true,
> +		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
> +	},
> +	.num_consumer_supplies = ARRAY_SIZE(int3477_ana_consumer_supplies),
> +	.consumer_supplies = int3477_ana_consumer_supplies,
> +};
> +
> +static const struct regulator_init_data panasonic_cf33_1_tps68470_vcm_reg_init_data = {
> +	.constraints = {
> +		.min_uV = 2815200,
> +		.max_uV = 2815200,
> +		.apply_uV = true,
> +		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
> +	},
> +	.num_consumer_supplies = ARRAY_SIZE(int3477_vcm_consumer_supplies),
> +	.consumer_supplies = int3477_vcm_consumer_supplies,
> +
> +};
> +
> +static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
> +	.constraints = {
> +		.min_uV = 1800600,
> +		.max_uV = 1800600,
> +		.apply_uV = true,
> +		.always_on = true,
> +	},
> +};
> +
> +static const struct regulator_init_data panasonic_cf33_1_tps68470_vsio_reg_init_data = {
> +	.constraints = {
> +		.min_uV = 1800600,
> +		.max_uV = 1800600,
> +		.apply_uV = true,
> +		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
> +	},
> +	.num_consumer_supplies = ARRAY_SIZE(int3477_vsio_consumer_supplies),
> +	.consumer_supplies = int3477_vsio_consumer_supplies,	
> +};
> +
> +static const struct tps68470_regulator_platform_data panasonic_cf33_1_pdata = {
> +	.reg_init_data = {
> +		[TPS68470_CORE] = &panasonic_cf33_1_tps68470_core_reg_init_data,
> +		[TPS68470_ANA] = &panasonic_cf33_1_tps68470_ana_reg_init_data,
> +		[TPS68470_VCM] = &panasonic_cf33_1_tps68470_vcm_reg_init_data,
> +		[TPS68470_VIO] = &common_tps68470_vio_reg_init_data,
> +		[TPS68470_VSIO] = &panasonic_cf33_1_tps68470_vsio_reg_init_data,
> +	},
> +};
> +
>  static struct gpiod_lookup_table surface_go_int347a_gpios = {
>  	.dev_id = "i2c-INT347A:00",
>  	.table = {
> @@ -406,6 +488,15 @@ static struct gpiod_lookup_table intel_nvl_tps68470_gpios = {
>  	}
>  };
>  
> +static struct gpiod_lookup_table panasonic_cf33_1_int3477_gpios = {
> +	.dev_id = "i2c-INT3477:00",
> +	.table = {
> +		GPIO_LOOKUP("tps68470-gpio", 9, "reset", GPIO_ACTIVE_LOW),
> +		GPIO_LOOKUP("tps68470-gpio", 7, "powerdown", GPIO_ACTIVE_LOW),
> +		{}
> +	}
> +};
> +
>  static const struct property_entry int3472_tps68470_daisy_chain_gpio_props[] = {
>  	PROPERTY_ENTRY_BOOL("daisy-chain-enable"),
>  	{ }
> @@ -464,6 +555,15 @@ static const struct int3472_tps68470_board_data intel_nvl_tps68470_board_data =
>  	},
>  };
>  
> +static const struct int3472_tps68470_board_data panasonic_cf33_1_tps68470_board_data = {
> +	.dev_name = "i2c-INT3472:05",
> +	.tps68470_regulator_pdata = &panasonic_cf33_1_pdata,
> +	.n_gpiod_lookups = 1,
> +	.tps68470_gpio_lookup_tables ={
> +		&panasonic_cf33_1_int3477_gpios,
> +	},
> +};
> +
>  /* Settings for Dell Latitude 5285 2-in-1 */
>  
>  /*
> @@ -692,6 +792,14 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
>  		},
>  		.driver_data = (void *)&dell_5285_tps68470_board_data,
>  	},
> +	{
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Panasonic Corporation"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME,"CF-33-1"),
> +		},
> +		.driver_data = (void *)&panasonic_cf33_1_tps68470_board_data,
> +
> +	},
>  	{ }
>  };
>  
> 

