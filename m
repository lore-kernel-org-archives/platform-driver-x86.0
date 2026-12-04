Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387978;
	b=a/4Ja4MqpOD04FZqESkFB+LWU/ywRvrJgMEsYGaZX79PvqxTRy/mMEh6A7KVHHCFGLM8
	 LJyEaqp2EtySYNbqx/IndWwlx+b+SyZnyOeBhseMDQuXE7YhFKUXoYbE3jjgUpMzaS2tf
	 8zv2nlZU1vw8RaNaVtxe4mPmxQjM57IGPjQP/2CQ76QVd4E+SGAkD9Lsmc/GpZ7MyKgeV
	 NFkSXhfSJHdVIcO9xB26Idx9eDzCZG91l09LG3GclOieP5zQzqzVNu7C4ebgQ8sN0oEIi
	 YB3StgWyv8aDBwk7H4inwKRxMGA1Km52Xu/Y2gfxEXXvoDsVlAsGE+R8nTl2PSTvbTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387978;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R1xf9g48m+dqb2Bq9hAz5RxjrPVUEVV49KTOXTUWwN4=;
	b=VNpvTxmq+tXAUo8tauHmpnpAeM09nYUO63UVl9rL7jA1RuYS8/rw/+Xi4IF5mxBu6gtb
	 OvGwHp/w350dqCdDTALTCTQXPkVhkHu1RByw4Lwd/acPbhcrDyrProSbyOhydv5fgALXl
	 JINeDMbgUgSf+Iip7hcTvB18OWABK8AM1dukUBAO/bC/z5ccB0bGKPcz4bHbY22PK5ReX
	 uhKbXaJSxrXMuItdGMi2SfiUWcGiZvozMEQSJBuJhdEP0RAHjlTliTKXcExUNwnXMwvRK
	 Ollqwi1L1qUdiovjT5j5TJsRhSTc6Btm5h9SsfJH95vOMvUWDzsT+ap3knTkpN4gRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=bDqz5EHl;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B3606A322;
	Fri,  4 Dec 2026 12:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=bDqz5EHl
Received: from [10.10.12.8] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: wse@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 46CCB2FC005F;
	Fri,  4 Dec 2026 13:39:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1796387968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R1xf9g48m+dqb2Bq9hAz5RxjrPVUEVV49KTOXTUWwN4=;
	b=bDqz5EHlGWj9v86oZuRSsLuRBb2TsrAD/RVv4FCVqcN6kJlkz7CHw5hnNzrjDA9Z34EpnS
	V/lH9LFU4biuJ7mfMb/DKGs/ozgXO5yWG2R3sg0f8rBtaXzUv5TGVOmOYGIt5l3vQeFwFi
	XWDKT5iGTJAvhd4EANbboUrbX69qRDE=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=wse@tuxedocomputers.com smtp.mailfrom=wse@tuxedocomputers.com
Message-ID: <506b867a-039c-4522-89ed-51cac5736a91@tuxedocomputers.com>
Date: Fri, 4 Dec 2026 13:39:27 +0100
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
Subject: Re: [PATCH v3] platform/x86: uniwill-laptop: Remove cTGP control from
 unsupported devices
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124165230.680864-1-wse@tuxedocomputers.com>
 <e0e7ee44-4dc2-4bdb-98a2-c9d13aa26022@gmx.de>
Content-Language: en-US
From: Werner Sembach <wse@tuxedocomputers.com>
In-Reply-To: <e0e7ee44-4dc2-4bdb-98a2-c9d13aa26022@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Am 03.12.26 um 16:15 schrieb Armin Wolf:
> Am 24.11.26 um 17:39 schrieb Werner Sembach:
>> Some devices like the InfinityBook Pro series have Dynamic Boost support,
>> but the cTGP setting is actually ignored.
>>
>> This commit adds the ability to still initialize DB, but hide the noop cTGP
>> sysfs attribute and applies this to the respective devices.
>>
>> Currently there is no functional difference between setting only
>> UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL and UNIWILL_FEATURE_NVIDIA_DB_SUPPORT +
>> UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL. In both cases the initialization
>> procedure is still the same and UNIWILL_FEATURE_NVIDIA_DB_SUPPORT has no
>> sysfs attributes to show or hide. However for the possibillity of this to
>> change in the future and semantical reasons, the bits should still be set
>> accordingly.
>
> Hi,
>
> this is much better, but i think without support for cTGP control, the
> EC_ADDR_CTGP_DB_CTGP_OFFSET register should not be touched at all during
> initialization. Also setting CTGP_DB_CTGP_ENABLE inside EC_ADDR_CTGP_DB_CTRL 
> should be skipped in such cases, so the EC knows that we do not intent to take 
> control of the cTGP setting.
Though it isn't harmful to initialize anyway, just in case there is a device or 
firmware version where it magically does something anyway. So like this it is at 
least ensures to be consistent.
>
> Do you know if EC_ADDR_CTGP_DB_TPP_OFFSET has some meaning with dynamic boost?

IIRC yes, it can also limit db in yet another way: IIRC 
EC_ADDR_CTGP_DB_TPP_OFFSET - CPU TDP = another max value for DB + cTGP offset

e.g.

EC_ADDR_CTGP_DB_TPP_OFFSET = 70

CPU TDP 55 W -> DB and cTGP together only have 15 W max to allocate to the GPU 
on top of the base power.

It's a little bit strange and Uniwill doesn't use it itself anymore and maybe 
newer devices just ignore it anyway, but doesn't seem to be harmful to 
initialize to 0xff to be on the safe side.

>
> Thanks,
> Armin Wolf
>
>> Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
>> ---
>> V2: Fix "force" mode not respecting mutual exclusivity of new feature bit.
>> V3: Change semantics from "DB only" to "DB support" undoing V2 changes in
>>      the process.
>>
>>   drivers/platform/x86/uniwill/uniwill-acpi.c | 39 +++++++++++++++------
>>   1 file changed, 29 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c 
>> b/drivers/platform/x86/uniwill/uniwill-acpi.c
>> index e2a6a704e942e..3d8f40239708c 100644
>> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
>> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
>> @@ -365,11 +365,12 @@
>>   #define UNIWILL_FEATURE_GPU_TEMP        BIT(7)
>>   #define UNIWILL_FEATURE_PRIMARY_FAN        BIT(8)
>>   #define UNIWILL_FEATURE_SECONDARY_FAN        BIT(9)
>> -#define UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL    BIT(10)
>> -#define UNIWILL_FEATURE_USB_C_POWER_PRIORITY    BIT(11)
>> -#define UNIWILL_FEATURE_KEYBOARD_BACKLIGHT    BIT(12)
>> -#define UNIWILL_FEATURE_AC_AUTO_BOOT        BIT(13)
>> -#define UNIWILL_FEATURE_USB_POWERSHARE        BIT(14)
>> +#define UNIWILL_FEATURE_NVIDIA_DB_SUPPORT    BIT(10)
>> +#define UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL    BIT(11)
>> +#define UNIWILL_FEATURE_USB_C_POWER_PRIORITY    BIT(12)
>> +#define UNIWILL_FEATURE_KEYBOARD_BACKLIGHT    BIT(13)
>> +#define UNIWILL_FEATURE_AC_AUTO_BOOT        BIT(14)
>> +#define UNIWILL_FEATURE_USB_POWERSHARE        BIT(15)
>>   UNIWILL_FEATURE_NVIDIA_DB_SUPPORT
>>   enum usb_c_power_priority_options {
>>       USB_C_POWER_PRIORITY_CHARGING = 0,
>> @@ -1004,7 +1005,9 @@ static int uniwill_nvidia_ctgp_init(struct uniwill_data 
>> *data)
>>   {
>>       int ret;
>>   -    if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>> +    if (!uniwill_device_supports_any(data,
>> +                     UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>> +                     UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>>           return 0;
>>         ret = regmap_write(data->regmap, EC_ADDR_CTGP_DB_CTGP_OFFSET, 0);
>> @@ -2577,7 +2580,9 @@ static int uniwill_suspend_usb_powershare(struct 
>> uniwill_data *data)
>>     static int uniwill_suspend_nvidia_ctgp(struct uniwill_data *data)
>>   {
>> -    if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>> +    if (!uniwill_device_supports_any(data,
>> +                     UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>> +                     UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>>           return 0;
>>         return regmap_clear_bits(data->regmap, EC_ADDR_CTGP_DB_CTRL,
>> @@ -2686,7 +2691,9 @@ static int uniwill_resume_usb_powershare(struct 
>> uniwill_data *data)
>>     static int uniwill_resume_nvidia_ctgp(struct uniwill_data *data)
>>   {
>> -    if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>> +    if (!uniwill_device_supports_any(data,
>> +                     UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>> +                     UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>>           return 0;
>>         return regmap_set_bits(data->regmap, EC_ADDR_CTGP_DB_CTRL,
>> @@ -2773,6 +2780,7 @@ static struct uniwill_device_descriptor 
>> machenike_l16p_descriptor __initdata = {
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>>               UNIWILL_FEATURE_AC_AUTO_BOOT |
>> @@ -2789,6 +2797,7 @@ static struct uniwill_device_descriptor 
>> mechrevo_yilong15pro_descriptor __initda
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>>               UNIWILL_FEATURE_AC_AUTO_BOOT |
>> @@ -2805,6 +2814,7 @@ static struct uniwill_device_descriptor 
>> mechrevo_jiaolong_series_x6xr55xk __init
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>>               UNIWILL_FEATURE_AC_AUTO_BOOT |
>> @@ -2845,6 +2855,7 @@ static struct uniwill_device_descriptor 
>> lapkc71e_descriptor __initdata = {
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>>       .lightbar_max_intensity = 200,
>>   };
>> @@ -2910,7 +2921,7 @@ static struct uniwill_device_descriptor 
>> phxtqxx_phxagxx_phxaqxx_phxpgxx_descript
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> -            UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
>>       .kbd_led_single_color = true,
>> @@ -2925,6 +2936,7 @@ static struct uniwill_device_descriptor 
>> gmxmgxx_gmxngxx_gmxxgxx_descriptor __ini
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
>> @@ -2940,6 +2952,7 @@ static struct uniwill_device_descriptor 
>> gmxzgxx_gmxtgxx_pol_descriptor __initdat
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>>               UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
>> @@ -2956,6 +2969,7 @@ static struct uniwill_device_descriptor 
>> gmxzgxx_gmxtgxx_ste_descriptor __initdat
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_USB_C_POWER_PRIORITY,
>>       .lightbar_max_intensity = 36,
>> @@ -2996,6 +3010,7 @@ static struct uniwill_device_descriptor 
>> gmxrgxx_descriptor __initdata = {
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>>       .probe = gmxrgxx_probe,
>>   };
>> @@ -3009,6 +3024,7 @@ static struct uniwill_device_descriptor 
>> gmxagxx_descriptor __initdata = {
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>>       .lightbar_max_intensity = 36,
>>   };
>> @@ -3021,6 +3037,7 @@ static struct uniwill_device_descriptor 
>> gmxxgxx_gmxpxxx_descriptor __initdata =
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>>   };
>>   @@ -3046,6 +3063,7 @@ static struct uniwill_device_descriptor 
>> gmxhgxx_descriptor __initdata = {
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_AC_AUTO_BOOT |
>>               UNIWILL_FEATURE_USB_POWERSHARE |
>> @@ -3062,6 +3080,7 @@ static struct uniwill_device_descriptor 
>> gmxixxx_xxxx45xx_xxxx55xx_xxxx57xx_descr
>>               UNIWILL_FEATURE_GPU_TEMP |
>>               UNIWILL_FEATURE_PRIMARY_FAN |
>>               UNIWILL_FEATURE_SECONDARY_FAN |
>> +            UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>>               UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>>               UNIWILL_FEATURE_AC_AUTO_BOOT |
>>               UNIWILL_FEATURE_USB_POWERSHARE,
>> @@ -3106,7 +3125,7 @@ static int phxarxx_phxaqxx_probe(struct uniwill_data 
>> *data)
>>         if (value & HAS_GPU)
>>           data->features |= UNIWILL_FEATURE_GPU_TEMP |
>> -                  UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL;
>> +                  UNIWILL_FEATURE_NVIDIA_DB_SUPPORT;
>>         return 0;
>>   };
>
