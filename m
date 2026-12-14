Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218887;
	b=gqY50KnvW1xJgX84ViJl0rItCRy2GphcsP1UiI0PVrUbPcfbf42QzeKuLvU84/DrX/ev
	 z3IrVzkmrwQWL1ZIKGUHNUl6XKO9BoDTw9ZrA6CKwW+9RM8Mg4b0XBD7Ehdd9uIqEVHO8
	 gjsV0bdP7Ma9BhOWFfyAyH96aG6GMXFxpdIz1Kpm6tacpRUFhmoW5k+hDu32agUdNkKFC
	 2WWcJPjBgk8IFFvu3eT6odTrKOB7jJ4TkdfNEQck0Z/kJLrjw5FEmcQmcxAR8RxDFeUXt
	 1GpcxrJxXyuay8cZYFcd2aWBRGlrxrUXWv6u0xCFt/yI5NNwWWRGzYKkRxVLFJRzEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
	b=H/8UZFuEI77LQZURVA75+Vemob2jnsKD6QsMuTVTIsVOWk/jlZwdaFv9rLAu4jJ5GTHU
	 B3SGyFfbMArf6HUJ0aJ7MSPl1GmT4WHdK7naEgmUxt6eq7zMXQ90BU1mkoqjZ49XiNrtB
	 uhF+8TH8EbQsYk+QkCUQ5z2tBektqh83QlV7aWMMSFaIMFagL7rR1WuXt0GQpQRAiWBct
	 nN6jLrqr+/DEplTmY3VLbbXh1+LRiE3kipGYxJrHqtAqFdgaFyeIJQbW0apjmkihXQ6wp
	 st58GgbQomHCgnydDPsHf+Q7VnFhC5JEECSSNRNDd666NBlb+KXPssQezoRjRYv/ijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WTlP/Md9";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E53606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 03:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E53606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTlP/Md9
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91c847584b8so26576616d6.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218886; x=1797823686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
        b=WTlP/Md9pfzbfMklhk0jvoM4qWheMof+JP81RCFQ7RcpwpEcvqXtkgi7lb92CxUNa6
         4nLFOpd5vDvcAgVwiqoTodjTaNkENJvRh3PC58mG9mY61PtdTMeBUA3DFKP6WPYScBKj
         okU8DC0HxGijn6AlgU5mWfpH5l2ve+WgOljjCyKDaKx+N/RJHv+23Kgk2RSYpV9THckk
         eICOPar6AD6AisFPZVuwgoFAkbqRlkKDufknqgXbYgfNS8qvDZns82XdyVWbgTZ0cc3J
         KG8Gvm7fp486DBELHdYVGtda/LQnG6vfxM/R/55XNTh2XtKezAI48sPM4EcAMjZyvAjt
         hSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218886; x=1797823686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
        b=W5t4IUmRlSiWtL6a9tb4C89vhs3QHk85x3MJCQgdRBSMcPmul7m3Jb8KBD3cFM4sr2
         0iT77qgL28Brpn7D35plo8ims2Lba3wIQm1doz1nK31B/OHRQQtM4X9XizGmp9pErtsL
         Ptzaw7URRD/TebEVsU6lwM6qzMiysHQUHaoqXRgsaIjvmDZCMLRNgud2OATUOBGkj4zv
         LK/vKUb4hWDXFtn9sj+vWK+YLLzH9jHVpJPIi0/yNYCypbuFkKgdNgnf3zSkrMBbd8dF
         XdalT45SeIXmP7jSnF8kEw6QFIAwUh6rQw3wjZQRz6XhqB+/dd1bFVjer/cSQBJW7wbP
         TINg==
X-Forwarded-Encrypted: i=1; AL+hErG8GagZ/g2LXLyb1ipRFB12SqmcbjNJcw1x5+TwD2jnwbH0ZTsxOviYgw8Z7Fvpsd2IlOGsAk56mDvu2I8GriR3MiYk@vger.kernel.org
X-Gm-Message-State: AB4q+uHKA9Q0zIn1m0PNbgXQqljAC3JLJD0OKdYAAGR6pZ4Z7pYNefPa
	6mexnWExvt4GlKmEsRzQpkRFP8Uv3wdmUArz9nkTiFG6CjFHu7EIOaRvhWw/AbDpF8s=
X-Gm-Gg: AZFdTZf4VxN617k2dDjazy7XlBSY8laLPgpt/5ZQJKYyhxC8EcX+YgHl9ZUOOf5rq3H
	KZPwyhAEVJLVMHkFF7oNK+JDY91XGnCIeSxZ08uiqsHnjQpoY6nV2cMcqPgLg3zKa+wp0fxGYPF
	FnmslfEPZYSkUymQaOZQJRf0rqvO342ifl9QctnE5BGk2wsBBnkBQCRFIUz498Do+/d7U6L28cJ
	nR72m4ggSq00K5yL2RtOi0nIhMs6sucE8bMwpDwHZIXS0UOyRK7auThW7lcS9+zshkBjImgOz2a
	chzuFTWL5dqWBS/VwzmTIJ/R+TXWhdootik4kcTweN9SojtXb1ETNAUdA+Y6DuectxnNA4ycLws
	rjIr/xo/AyL2vTm3bMWRtnkEX852RfmzwSHQnOO6M+Wi4Ni2RMFQdc8Jzz9YxXUTnt0iqtcxDBA
	fZNJ2rtLio3EAZpy2un/7cYOHL0/Ph6Ay3jDqHMydCYmQaHaYlAs0yIJagsvE5/luIkn8AYKq3f
	obKanbS/AXMuIDdQnl84HN/F9DoMXegZzm73S0i1ly120snLrDAwekMQLXnm3Cd7lRNISVy035+
	T2vbnnmW5Tg07Lv/8B+/4N/vkPHfob4GEb2f4vd32PN0auH+9+zkorUdXQqvdbwed2MeIOK9OHO
	jPtqKtk8Zc9g0VNXjeDr91yDePkHFcbMCdjBr5W2/TP6JqkTlK9q5+w==
X-Received: by 2002:a05:6214:3003:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-923f3e5931emr110257006d6.34.1797218885790;
        Sun, 13 Dec 2026 19:28:05 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795af58sm26776976d6.2.2026.12.13.19.28.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:28:05 -0800 (PST)
Message-ID: <bf94b11c-e901-41b0-9026-a7f6fd1a30bd@gmail.com>
Date: Sun, 13 Dec 2026 22:28:04 -0500
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] power: supply: surface_battery: report the UEFI
 battery limit
To: Emfox Zhou <emfox@debian.org>, Sebastian Reichel <sre@kernel.org>,
 Maximilian Luz <luzmaximilian@gmail.com>
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214023745.1772069-1-emfox@debian.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261214023745.1772069-1-emfox@debian.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 9:37 PM, Emfox Zhou wrote:
> The Surface UEFI battery limit is a firmware setting: when it is enabled
> the EC stops charging at 50%, when it is disabled it charges to 100%.  The
> setting can only be changed in UEFI setup; the OS cannot change it.
> 
> Read the enable flag once at probe and report the state as a read-only
> charge type: Long Life when enabled and Standard when disabled.  Do not
> advertise charge_types, which UPower would interpret as a writable charge
> threshold.  If the UEFI variable is absent or cannot be read, return
> -ENODATA from the property so the battery uevent is not failed.
> 
> Tested on a Surface Pro 8 (disabled: Standard; the EC discharges to 50%)
> and a Surface Pro 11 (Snapdragon, X1P-64) test reports both states as
> Standard/Long Life.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
> 
> Changes in v2:
> - Read the UEFI variable once at probe instead of on each property access.
> - Return only 0, -ENODATA, or -ENODEV, so a missing variable cannot fail the battery uevent.
> - Drop charge_types/CHARGE_TYPES so UPower does not treat it as a writable threshold.
> - Drop the unrelated BAT_PROT event change.
> Link: https://lore.kernel.org/all/20261212093809.505987-1-emfox@debian.org/
> 
>  drivers/power/supply/Kconfig           |  1 +
>  drivers/power/supply/surface_battery.c | 56 ++++++++++++++++++++++++++
>  2 files changed, 57 insertions(+)
> 
> diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
> index ee7dc5f26..49b34e118 100644
> --- a/drivers/power/supply/Kconfig
> +++ b/drivers/power/supply/Kconfig
> @@ -1117,6 +1117,7 @@ config BATTERY_ACER_A500
>  config BATTERY_SURFACE
>  	tristate "Battery driver for 7th-generation Microsoft Surface devices"
>  	depends on SURFACE_AGGREGATOR_REGISTRY
> +	depends on EFI
>  	help
>  	  Driver for battery devices connected via/managed by the Surface System
>  	  Aggregator Module (SSAM).
> diff --git a/drivers/power/supply/surface_battery.c b/drivers/power/supply/surface_battery.c
> index dac19932c..b64590dc1 100644
> --- a/drivers/power/supply/surface_battery.c
> +++ b/drivers/power/supply/surface_battery.c
> @@ -7,6 +7,7 @@
>   */
>  
>  #include <linux/unaligned.h>
> +#include <linux/efi.h>
>  #include <linux/jiffies.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> @@ -108,6 +109,41 @@ SSAM_DEFINE_SYNC_REQUEST_CL_W(ssam_bat_set_btp, __le32, {
>  	.command_id      = 0x04,
>  });
>  
> +/*
> + * The Surface UEFI battery limit is a UEFI variable, not an SSAM request: the
> + * EC only implements the policy and exposes the resulting state through the
> + * protection event.  The variable holds a single enable flag; the limit itself
> + * is fixed at 50% by the firmware.
> + */
> +#define SPWR_BATTERY_LIMIT_GUID \
> +	EFI_GUID(0x41d9f172, 0xa9e9, 0x4f9f, 0x81, 0xa9, 0x13, 0x3e, 0x2d, \
> +		 0x59, 0x02, 0xd4)
> +#define SPWR_BATTERY_LIMIT_NAME	u"BatteryLimitEnable"
> +
> +static int spwr_battery_get_uefi_limit(bool *enabled)
> +{
> +	efi_guid_t guid = SPWR_BATTERY_LIMIT_GUID;
> +	efi_char16_t name[] = SPWR_BATTERY_LIMIT_NAME;
> +	unsigned long size = 16;
> +	u32 attr;
> +	u8 data[16];
> +	efi_status_t status;
> +	int ret;
> +
> +	ret = efivar_lock();
> +	if (ret)
> +		return -ENODATA;
> +
> +	status = efivar_get_variable(name, &guid, &attr, &size, data);
> +	efivar_unlock();
> +
> +	if (status != EFI_SUCCESS || size < sizeof(u64))
> +		return -ENODATA;
> +
> +	*enabled = get_unaligned_le64(data) != 0;
> +	return 0;
> +}
> +
>  
>  /* -- Device structures. ---------------------------------------------------- */
>  
> @@ -134,6 +170,9 @@ struct spwr_battery_device {
>  	struct spwr_bix bix;
>  	struct spwr_bst bst;
>  	u32 alarm;
> +
> +	bool limit_supported;
> +	bool limit_enabled;
>  };
>  
>  
> @@ -438,6 +477,7 @@ static const enum power_supply_property spwr_battery_props_chg[] = {
>  	POWER_SUPPLY_PROP_CHARGE_NOW,
>  	POWER_SUPPLY_PROP_CAPACITY,
>  	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
> +	POWER_SUPPLY_PROP_CHARGE_TYPE,
>  	POWER_SUPPLY_PROP_MODEL_NAME,
>  	POWER_SUPPLY_PROP_MANUFACTURER,
>  	POWER_SUPPLY_PROP_SERIAL_NUMBER,
> @@ -456,6 +496,7 @@ static const enum power_supply_property spwr_battery_props_eng[] = {
>  	POWER_SUPPLY_PROP_ENERGY_NOW,
>  	POWER_SUPPLY_PROP_CAPACITY,
>  	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
> +	POWER_SUPPLY_PROP_CHARGE_TYPE,
>  	POWER_SUPPLY_PROP_MODEL_NAME,
>  	POWER_SUPPLY_PROP_MANUFACTURER,
>  	POWER_SUPPLY_PROP_SERIAL_NUMBER,
> @@ -580,6 +621,15 @@ static int spwr_battery_get_property(struct power_supply *psy, enum power_supply
>  			status = -ENODATA;
>  		break;
>  
> +	case POWER_SUPPLY_PROP_CHARGE_TYPE:
> +		if (!bat->limit_supported) {
> +			status = -ENODATA;
> +			break;
> +		}
> +		val->intval = bat->limit_enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
> +						 : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
> +		break;
> +
>  	case POWER_SUPPLY_PROP_VOLTAGE_MIN_DESIGN:
>  		value = get_unaligned_le32(&bat->bix.design_voltage);
>  		if (value != SPWR_BATTERY_VALUE_UNKNOWN)
> @@ -776,6 +826,10 @@ static int spwr_battery_register(struct spwr_battery_device *bat)
>  
>  	mutex_unlock(&bat->lock);
>  
> +	bat->limit_supported = !spwr_battery_get_uefi_limit(&bat->limit_enabled);
> +	if (!bat->limit_supported)
> +		dev_dbg(&bat->sdev->dev, "UEFI battery limit not available\n");
> +
>  	bat->psy_desc.external_power_changed = spwr_external_power_changed;
>  
>  	switch (get_unaligned_le32(&bat->bix.power_unit)) {
> @@ -875,6 +929,8 @@ static struct ssam_device_driver surface_battery_driver = {
>  };
>  module_ssam_device_driver(surface_battery_driver);
>  
> +MODULE_IMPORT_NS("EFIVAR");
> +
>  MODULE_AUTHOR("Maximilian Luz <luzmaximilian@gmail.com>");
>  MODULE_DESCRIPTION("Battery driver for Surface System Aggregator Module");
>  MODULE_LICENSE("GPL");
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (Snapdragon)
