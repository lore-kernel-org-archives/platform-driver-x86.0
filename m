Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842352;
	b=Lrs9iiLlwPaC+hpMIZ/cSQCjgIY2stTQfsYUTN1viScsNv7lvRitwiDYYL/SSNwEGPkH
	 U75b1U7p3YXQyUUjt9jjwRIC3gilO8C1nF5OnI2XHg0qW6c4Gvk9+X6ACw3c567MXAH5o
	 X3sQG9eYrQj/WLBs634joBwpnrPyJ+PuSTpL+ZPR7GaoQa+qedfSM46+rpvmIvPbLCmv/
	 Gnumtx4aaHib6XzZbIMFXs6w1eX7eo+Y2I6E/0tKitrC4HXfdOma7Wrq+evUCdNox+XM0
	 FVqs/bIxDzQYsfupiw2KPoOVvi/QE2AY6QGmOEsrcs699rwcvgV31dq+naUOc34BIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gpvrjjbHURELQ08Qjke7EYgXe4dmXeI8e2+h7InuXPA=;
	b=zkEFacwTlVkwa/kFfxy5XejVtD0TvsvkmH/EiExZo/GNV0RcFnYnty4pwz7gKm+2rJ3/
	 aXJ2zOZqUh6fkrF2OTGhgCJjm9KP6dGUG4aHKe9da+KeGK2M1/X1qz/zAf0Gf2FHigAaH
	 N87Y8Pjk0cgVm1g8R2bAATdEPNoHRGRbL4okFLCQhhWfwH8lDjN8UAv5pBIjB+xwVWmuZ
	 yf2KNzYVWzgRqU4pzAeacvrsUhEnExOZm0sOGv6HN76vdKkvlhxKm1KVpRMh+cp2Hhi6R
	 4EFzmQYIIM8Vl5/sB83+V/M2NlSl8UH/Q2jgDdKdjLnFhDllucX8afO+Nf8mRPq2PZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK4TaiNj;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E53606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 22:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK4TaiNj
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b92f9a2d8dso60093237b3.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 14:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798842351; x=1799447151; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpvrjjbHURELQ08Qjke7EYgXe4dmXeI8e2+h7InuXPA=;
        b=DK4TaiNjGSEZL5nhhp6C8EONGX8/dhV+PX2NU4WD4hx9CZjZfTmK+FaLsw/PxGBE/c
         NeMTY+SJm3E6rxxtNXR3MWqY4I6ii8G3DwtWWnGXZMjaUjNmp/iuEkywGcRqhh+1bWq0
         GOpt8oHs7qjQhy1AxAV/LV7qvf4Ic4geC8TLRNmXa4X7sGx7qVcm7Y25zV0i0Cw/dIWf
         nC3ASpHc1drxMa3OCWh9uWqNUQ/AeaLdXIEMC77GwD4PKdnOaRF0rhtUpBggMX9hzEdg
         VacPx985yvVQBu8qUpn9xgrAr1Zx5ktYmIgPa8hvv7AomqhHZOdfe4GbxjasGME00mcn
         VrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798842351; x=1799447151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpvrjjbHURELQ08Qjke7EYgXe4dmXeI8e2+h7InuXPA=;
        b=g3U2MH+w0ZyQ5auTpzxXzDDoVUS1xJSsLCSVFbk3aelvWNOBSQvFR4kzsermjbSeFs
         TEg7x+UL0ToLUGmSKAfDfasQ+qNYw6vfFMXuMbBwiLpsaiLXacmQSUDwB7EAYCZosjIL
         /SnA/q1IKBwYEbjI82K+Ymwo5bEMSQlfJgXT8/t6iVepledHITRsrYTSF/EXqqCBEe3J
         zB/1PaBWJtQC/DIEzjU9N8FgpKMLvePXn7h4LlNsVFCybDxd4nR34I8RbgoH3xUJY4gf
         umbbeZtrtuFrwQbICibKY4T6+mWhT+pJSVKPnsA908MRzafa2w8721lvmohsUWcIBhol
         H/mw==
X-Forwarded-Encrypted: i=1; AL+hErGa1gQTPkMfaIeUUqEoVmyr4NIQZOt1XUeK8mn0L0Oof8Mw7JiiV976a6j9z2Y0nZOWoO6neyuKcFbrsGDicJjU5ifG@vger.kernel.org
X-Gm-Message-State: AB4q+uH7avmBqPYznz77ieen7t5z0C0yTwGU6ausaQklgDDP2lIALiKJ
	PhuvUpQZnBwTT2LNYvTWAF5QZ9XEx/G/mQ3PPpT+jqdDGJW32ML3xOVc
X-Gm-Gg: AZFdTZcBHlSIQodEeJKjaRKPd/xC35ANw0rwqBKvI2qad6oIewOmy0KoDYWd2k/uhLM
	RgESkXzREriiWeMvlBPydXP2U51wXyTAcga2yWL+kOXEw0LlYibYK7LotQFJco4VCDc4Wq1EjlA
	Ymms3AtCXciHQ0zERsfkaYd8tFjlu9Z9LnCisxVWSOKk8Ak8igQ7vYdJrFre3M3x+G2zi4EerF8
	o9f9EOKi7xlSyhmQPwQgBD8T1xpXcC/j9YCG8NWIEZRCcCq/kCek7WEnYoHtEhFAgD+di7PMUHJ
	C1ThtzRE1CaKmtUDBQ7PScIAihVQQr76wcq4seQ9Hp9JgH2aJvMUtJqaXB1I2+vHkQLs6opRccz
	M/UZfyijmCpbirCEID089RBeLayInf/t7aa/g10flgQ2Pi1G6qbu3dfnCDapFKmhyH1Lo6mcup2
	KNz9VZ7iEYjyKD5RSFhFoA2Wp+ODHjlMfwuK1I/HrU9e02ztL9uHr082UfGxZEOvkGo0JVyFsEN
	K309uFlhegndXPmCFbF23zIb2DCcnUnRpV5zVungqhSL+yG74TmohuMrIJDhEOXmEVSaPx6t/Jv
	bnZgPh3WOs98xQNIOw==
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr115722017b3.15.1798842351340;
        Fri, 01 Jan 2027 14:25:51 -0800 (PST)
Received: from localhost ([2602:f656:7::72])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b929f951cdsm123862317b3.7.2027.01.01.14.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:25:50 -0800 (PST)
Date: Sat, 2 Jan 2027 06:25:49 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: qq2524715857@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Matias Civadda <matias.civadda2342001@gmail.com>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2 2/3] platform/x86: bitland-mifs-wmi: use EC/ACPI
 thermal profile backend on TM2107
Message-ID: <azgnVQS7oO7Pz-p_@qby-laptop>
References: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
 <20270101-b4-tm2107-v2-v2-2-61f924defe97@gmail.com>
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
In-Reply-To: <20270101-b4-tm2107-v2-v2-2-61f924defe97@gmail.com>

On 27/01/01 04:00AM, Jiatao Shen via B4 Relay wrote:
> From: Jiatao Shen <qq2524715857@gmail.com>
> 
> Commit da028623c2a7 ("platform/x86: bitland-mifs-wmi: Fix TM2107 profile
> handling") fixed MIFS return_code_at_end parsing on the TIMI Redmi Book
> Pro 14 2022 (TM2107), allowing WMI function 0x0800
> (WMI_FN_SYSTEM_PER_MODE) to return 0x8000 instead of -EIO.
> 
> However, live power measurements and inspection of the official
> RMARB4B0P1111 BIOS SMM modules and ACPI tables show that WMI 0x0800 does
> not actually control runtime thermal/power limits on this firmware:
> - In OemWMISmmCallback.efi, 0xFB00/0x0800 writes 0/1/2 to offset 0x24F
>   of the UEFI Setup NVRAM variable (causing unnecessary SPI flash writes
>   on every toggle), calls OemOdmSmmService[+0x60], ignores its return
>   status, and unconditionally returns 0x8000.
> - In OemODMSmmServiceDriver.efi (protocol GUID
>   d6ca51d1-6e56-4359-9aca-663a247d39cd), +0x60 (and +0x68..+0x88) are
>   stubbed to return EFI_UNSUPPORTED.
> - Consequently, changing profiles via WMI leaves the real APU wattage
>   unchanged and out of sync with Fn+K.
> 
> In DSDT and SSDT7 (XMCC2107), runtime thermal profiles are implemented
> via EC RAM offset 0x7E (ERAM.STNM, a dedicated 8-bit field) and ACPI
> \_SB.PCI0.LPC0.EC0.HPTC():
> - 2 = low-power   (HAC1 -> SDTP: STPL 15W, SPPT 20W, FPPT 35W)
> - 1 = balanced    (HAC1 -> SDTP: STPL 35W, SPPT 50W, FPPT 60W)
> - 3 = performance (HAC1 -> SDTP: STPL 48W, SPPT 54W, FPPT 65W)
> Pressing Fn+K (_Q24 -> EV20(0x16)) reads \_SB.PCI0.LPC0.EC0.FUNR(0x16)
> (STNM), cycles STNM (3 -> 2 -> 1 -> 3), writes STNM directly in AML,
> calls HPTC(), and emits WMI event 0x16 (WMI_EVENT_PERFORMANCE_PLAN_ALT).
> Neither HPTC() nor any other ACPI method writes STNM, so updating the
> profile requires ec_write() on STNM before calling HPTC().
> 
> Add a dedicated DMI entry for AMD Ryzen TM2107 variants above the
> existing TM2107 entry (preserving existing behavior for non-RMARB4B0P
> variants such as Intel RMAAD4B0P*), guarded by:
> 1. Exact DMI vendor/product/board match plus BIOS version prefix
>    "RMARB4B0P";
> 2. acpi_has_method() checks for both FUNR and HPTC;
> 3. Probe-time consistency check verifying FUNR(0x16) == ec_read(0x7e) <= 3.
> If the safety check fails, skip registering platform_profile rather than
> writing to an unverified EC offset or wearing Setup NVRAM via WMI 0x0800.
> Add the ACPI_EC Kconfig dependency required for ec_read()/ec_write().
> 
> Tested on TIMI Redmi Book Pro 14 2022 (Ryzen 7 6800H, TM2107, BIOS
> RMARB4B0P1111):
> - power-saver (STNM=2): ~11W APU, ~1.15 GHz CPU, 1209 MHz iGPU
> - balanced    (STNM=1): 35W STPL / 60W boost, 2200 MHz iGPU
> - performance (STNM=3): 44-53W APU, ~3.0 GHz CPU, 2200 MHz iGPU
> - Fn+K cycles STNM and immediately synchronizes platform_profile,
>   power-profiles-daemon, amd-pstate-epp, and KDE PowerDevil.
> 
> Note: Developed with Google Antigravity (Gemini) assistance (BIOS/ACPI
> analysis, patch drafting, and review); all changes were reviewed, built,
> and tested on hardware by the submitter.
> 
> Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
> ---
>  drivers/platform/x86/Kconfig            |   1 +
>  drivers/platform/x86/bitland-mifs-wmi.c | 144 ++++++++++++++++++++++++++++++--
>  2 files changed, 139 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 8097f51..e30ef9a 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -111,6 +111,7 @@ config GIGABYTE_WMI
>  
>  config BITLAND_MIFS_WMI
>  	tristate "Bitland MIFS (MiInterface) WMI driver"
> +	depends on ACPI_EC
>  	depends on ACPI_WMI
>  	depends on HWMON
>  	depends on INPUT
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index bdd14b2..af8b738 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/array_size.h>
>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/container_of.h>
>  #include <linux/dev_printk.h>
>  #include <linux/dmi.h>
> @@ -23,6 +24,7 @@
>  #include <linux/input/sparse-keymap.h>
>  #include <linux/kernel.h>
>  #include <linux/leds.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/notifier.h>
>  #include <linux/platform_profile.h>
> @@ -45,6 +47,15 @@
>  #define BITLAND_MIFS_GUID	"B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B"
>  #define BITLAND_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"
>  
> +#define TM2107_EC_STNM_REG	0x7e
> +#define TM2107_FUNR_STNM	0x16
> +#define TM2107_STNM_DEFAULT	0
> +#define TM2107_STNM_BALANCED	1
> +#define TM2107_STNM_LOW_POWER	2
> +#define TM2107_STNM_PERFORMANCE	3
> +#define TM2107_ACPI_FUNR	"\\_SB.PCI0.LPC0.EC0.FUNR"
> +#define TM2107_ACPI_HPTC	"\\_SB.PCI0.LPC0.EC0.HPTC"
> +
>  enum bitland_mifs_operation {
>  	WMI_METHOD_GET	= 0xFA00,
>  	WMI_METHOD_SET	= 0xFB00,
> @@ -100,6 +111,7 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool ec_acpi_profile;
The driver is designed to be general, you said ec_acpi_profile here but
hardcoded TM2107 paths in the subsequent logic.
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -127,6 +139,21 @@ static const struct bitland_mifs_quirks tm2107_quirks = {
>  	.skip_ac_type_check = true,
>  };
>  
> +static const struct bitland_profile_entry tm2107_amd_profile_entries[] = {
> +	{ PLATFORM_PROFILE_LOW_POWER,   TM2107_STNM_LOW_POWER },
> +	{ PLATFORM_PROFILE_BALANCED,    TM2107_STNM_BALANCED },
> +	{ PLATFORM_PROFILE_BALANCED,    TM2107_STNM_DEFAULT, .no_set = true },
> +	{ PLATFORM_PROFILE_PERFORMANCE, TM2107_STNM_PERFORMANCE },
> +};
> +
> +static const struct bitland_mifs_quirks tm2107_amd_quirks = {
> +	.profile_entries = tm2107_amd_profile_entries,
> +	.num_profile_entries = ARRAY_SIZE(tm2107_amd_profile_entries),
> +	.return_code_at_end = true,
> +	.skip_ac_type_check = true,
> +	.ec_acpi_profile = true,
> +};
> +
>  static const struct bitland_profile_entry tm2135_profile_entries[] = {
>  	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
>  	{ PLATFORM_PROFILE_BALANCED,		0x01 },
> @@ -170,6 +197,15 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
>  };
>  
>  static const struct dmi_system_id bitland_mifs_dmi_table[] = {
> +	{
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 14 2022"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "TM2107"),
> +			DMI_MATCH(DMI_BIOS_VERSION, "RMARB4B0P"),
> +		},
> +		.driver_data = (void *)&tm2107_amd_quirks,
> +	},
>  	{
>  		.matches = {
>  			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
> @@ -292,7 +328,7 @@ struct bitland_fan_notify_data {
>  
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
> -	struct mutex lock;		/* Protects WMI calls */
> +	struct mutex lock;		/* Protects WMI and EC/ACPI calls */
>  	struct mutex profile_lock;	/* Serializes profile changes */
>  	struct led_classdev kbd_led;
>  	struct notifier_block notifier;
> @@ -309,6 +345,7 @@ struct bitland_mifs_wmi_data {
>  	bool has_gpu_mode;
>  	bool has_kb_mode;
>  	bool has_fan_boost;
> +	bool use_ec_profile;
>  };
>  
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
> @@ -378,6 +415,81 @@ static bool bitland_mifs_fn_supported(struct bitland_mifs_wmi_data *data,
>  	return bitland_mifs_wmi_call(data, &input, NULL) == 0;
>  }
>  
> +static int tm2107_ec_funr_get(u8 *val)
> +{
> +	union acpi_object arg = {
> +		.integer = {
> +			.type = ACPI_TYPE_INTEGER,
> +			.value = TM2107_FUNR_STNM,
> +		},
> +	};
> +	struct acpi_object_list args = {
> +		.count = 1,
> +		.pointer = &arg,
> +	};
> +	unsigned long long res;
> +	acpi_status status;
> +
> +	status = acpi_evaluate_integer(NULL, TM2107_ACPI_FUNR, &args, &res);
> +	if (ACPI_FAILURE(status) || res > U8_MAX)
> +		return -EIO;
> +
> +	*val = (u8)res;
> +	return 0;
> +}
> +
> +static bool tm2107_ec_profile_supported(void)
> +{
> +	u8 funr_val, ec_val;
> +
> +	if (!acpi_has_method(NULL, TM2107_ACPI_FUNR) ||
> +	    !acpi_has_method(NULL, TM2107_ACPI_HPTC))
> +		return false;
> +
> +	if (tm2107_ec_funr_get(&funr_val))
> +		return false;
> +
> +	if (ec_read(TM2107_EC_STNM_REG, &ec_val))
> +		return false;
> +
> +	return funr_val == ec_val && ec_val <= TM2107_STNM_PERFORMANCE;
> +}
> +
> +static int tm2107_ec_profile_get(struct bitland_mifs_wmi_data *data, u8 *val)
> +{
> +	guard(mutex)(&data->lock);
> +
> +	return tm2107_ec_funr_get(val);
> +}
> +
> +static int tm2107_ec_profile_set(struct bitland_mifs_wmi_data *data, u8 val)
> +{
> +	union acpi_object arg = {
> +		.integer = {
> +			.type = ACPI_TYPE_INTEGER,
> +			.value = val,
> +		},
> +	};
> +	struct acpi_object_list args = {
> +		.count = 1,
> +		.pointer = &arg,
> +	};
> +	acpi_status status;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = ec_write(TM2107_EC_STNM_REG, val);
> +	if (ret)
> +		return ret;
> +
> +	status = acpi_evaluate_object(NULL, TM2107_ACPI_HPTC, &args, NULL);
> +	if (ACPI_FAILURE(status))
> +		return -EIO;
> +
> +	return 0;
> +}
> +
>  static int laptop_profile_get(struct device *dev,
>  			      enum platform_profile_option *profile)
>  {
> @@ -388,15 +500,23 @@ static int laptop_profile_get(struct device *dev,
>  		.function = cpu_to_le16(WMI_FN_SYSTEM_PER_MODE),
>  	};
>  	struct bitland_mifs_output_head_rc result;
> +	u8 mode_val;
>  	size_t i;
>  	int ret;
>  
> -	ret = bitland_mifs_wmi_call(data, &input, &result);
> -	if (ret)
> -		return ret;
> +	if (data->use_ec_profile) {
> +		ret = tm2107_ec_profile_get(data, &mode_val);
> +		if (ret)
> +			return ret;
> +	} else {
> +		ret = bitland_mifs_wmi_call(data, &input, &result);
> +		if (ret)
> +			return ret;
> +		mode_val = result.data[0];
> +	}
>  
>  	for (i = 0; i < quirks->num_profile_entries; i++) {
> -		if (quirks->profile_entries[i].wmi_val == result.data[0]) {
> +		if (quirks->profile_entries[i].wmi_val == mode_val) {
>  			*profile = quirks->profile_entries[i].profile;
>  			return 0;
>  		}
> @@ -473,6 +593,9 @@ static int bitland_profile_set(struct bitland_mifs_wmi_data *data,
>  	if (!entry)
>  		return -EOPNOTSUPP;
>  
> +	if (data->use_ec_profile)
> +		return tm2107_ec_profile_set(data, entry->wmi_val);
> +
>  	if (!entry->battery &&
>  	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
>  	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
> @@ -1069,8 +1192,17 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	drv_data->has_fan_boost = drv_data->has_fan_speeds ||
>  				  bitland_mifs_fn_supported(drv_data, WMI_FN_MAX_FAN_SWITCH);
>  
> +	if (drv_data->quirks->ec_acpi_profile) {
> +		drv_data->use_ec_profile = tm2107_ec_profile_supported();
> +		if (!drv_data->use_ec_profile)
> +			dev_warn(&wdev->dev,
> +				 "TM2107 EC/ACPI profile check failed, skipping\n");
> +	}
> +
>  	/* Register platform profile only when supported by firmware */
> -	if (bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE)) {
> +	if (drv_data->use_ec_profile ||
> +	    (!drv_data->quirks->ec_acpi_profile &&
> +	     bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE))) {
>  		drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME,
>  								  drv_data,
>  								  &laptop_profile_ops);
> 
> -- 
> 2.98.0
> 
> 
