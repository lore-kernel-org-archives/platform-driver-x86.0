Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416673;
	b=hb41m7/EWMqEm7RIF40PFYTUyAQKvYgfX1mhmmIjaaJWCr3pcKNsEP+0oMssyzsV5ZbW
	 TAhe3DQLsee5puKG7W8OODe+lVyS8Ku6qt8RJGdDQ6fF4ykzcnFFXr9iialEjLn9vfI1l
	 p6TrhGdyB6czACCnc7inMi3DXXWREmsdDbuyX5M4g88TD8kxlwAfED3ubjYy/UnYUAkMm
	 hhv9GK/ITBd+Ev3R+bSsAlcqBP8JPRBIkSv57kSFXz09Z2t2j76RRSth2WDp//camAld6
	 hK27gN7jJWrP2ZzMnl/oNkjMdfcjOq0eD32mzkWfOOgSE1516l0LzsdFL33VUAF8PMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416673;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=TJGdzuJvykIjKhchgfqqoQlCLJgtechOIHdawS+0/7I=;
	b=pp8HN93rfC9wjblKv3/JeNW/QRpxxVLDF92lfhI+E+lDawUyiQ4L4vuRFQv/rhHcddFd
	 NTNTB2OIqOGw+7Hdy2HOAisFisn1C5WPb+vd+RAE1TkfpRJI/ObinIOAAZyUVEoigdDj7
	 ce5inZ16vzTBBf03PsI5pYQAp+W3gLg32STahmGsYaSmkuASSIbHNUdpvtHGZ1733Msjj
	 DDTbkDJD3kyqBwqB+1XLMlO7YQDB82sQP7K0q8KnvCknUBFNSeoNsqpSJlcR2HWTAA1MN
	 UQ7HxibacM9bu9RUEvIumkkFRkwMUE60Fmp5eLziy2VwfiOrV2WKFIWc+s7PIxEcVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KFywzVWG;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB02606A695
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 20:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB02606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KFywzVWG
DKIM2-Signature:  i=1; m=1; t=1796416671;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:bCHqZCNjB3DJQu3ue782+9V9U2Li
   Yw/0Or0d9YnDQSMAmTmXrYEkZTEYBIRqJO3ZV4oGZxjjcBY05Di1mbUsGkZEBU2di0NAJj1rE3a
   g4MCw/F2wEm697HrlSEIa235UBsa4xqQpl7RJdpwDQpG+SywWFuismQ6O6epPknTcQWVCgXW90n
   Pz/4fCnXS2eMHde9A+8SxQoYa36huvqfaG3z16x5BpjQGpR8ETirHioY7LEpN9oRjkVgg0nm1u7
   6OSOKXySa25pPi0Xq8fpHDozVzFFEUFhinSfqA1MCH13KoS17oLhwT7E+IUGaikce8XkvWbKTfQ
   OBRNPQd8jVfhgQ==;
Message-Instance:  m=1;
 h=sha256:
   ExgjaEqxtOA7msQlp5tAYL84nDLeNGlEsdr83r/dh/M=:
   bHt1+/kWpLdXJbt1FTw154k0jdA5tvnLT7mdS7Cj0cg=,
  sha512:
   W+fpqWiKrZ4NRE8/IclzM/dsjnwsSl1NizL93lBor0W9jJ6AwKOU5Qia0Gw62jps+d3bhQPJYUk7hCH1RKBZTw==:
   dl0G1LKxbHSc9EoXLpt0UY0UuN996HYML2xtM0werRBeaxjVpFdOo2R00bGpYpUWy9qgumd0sgZZFXD1vBGQUQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796416667; x=1797021467; i=w_armin@gmx.de;
	bh=TJGdzuJvykIjKhchgfqqoQlCLJgtechOIHdawS+0/7I=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KFywzVWGh6JFEEpSlSYDfpZyd7gMqhKiMSjEzRaWnNTGPR8t7EbYx+QC7VNv0rTG
	 //auo8Qj8bnLvpJwAEICWfR7+UvLMRC80SzVypYeGJkYMfq5/1JKOycgU+hjdc8co
	 8t3vlIY6ethxVKUY2a894tSeROHfi44PA0G4I7bNHhFrY3ai5RP3jlc+EymkHNBtz
	 E2xH9bQK1Jgh6w5LQ5kCZa1vln9R26yv54ISzQ3NXOCW56MthhR6Iafp4JpOMllGS
	 tM+1zGxni5ngHCxi0B79ZVcJnp7wfGNY1Mo26+Gm8/Z/jb5TkR8LrNYw3LwLCqE1w
	 RVSa/exQFpCNDiL5Qg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N2V4J-1ybpXo1Lm3-018Lyp; Fri, 04
 Dec 2026 21:37:47 +0100
Message-ID: <75dd6d6b-41b6-4da0-bb50-c82f397901a7@gmx.de>
Date: Fri, 4 Dec 2026 21:37:45 +0100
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
Subject: Re: [PATCH v5] uniwill: Add support for MECHREVO WUJIE Series 15 X
 Pro
To: Yifei Yao <donplat@barrensea.org>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <87mrr1iejp.fsf@barrensea.org>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <87mrr1iejp.fsf@barrensea.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:iAexa6fhSC5Na8wCwr0uQy0mOfWiN6rUjp35w4WDtWljUsFDay/
 iGvfCmoibWE92/OK7u5ftdhudJ5tdUheGT/tFlfBVyr9gwseCgQQTkvA4bbkg2IM7HA1Itv
 is0BBPMpcwUJs7yuuzy9PvhDg9piBtSi63iGaVUbmqx/ggK5z0A4aSSt9uKVfPjpHappwrV
 L4+0ONVihrx0y/8v7+dRA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kiB7vETLj50=;OdtQp2NImsdlm+U8y2Pyjfv/oT8
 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

Am 22.11.26 um 07:08 schrieb Yifei Yao:
> Hello Armin,
>=20
> A gentle ping on this patch.It has been about 20 days since I posted the
> rebased patch.  Could you please take a look when you have a chance?
>=20
> To avoid any confusion, I have included our previous correspondence
> below for reference, along with the rebased patch.

Sorry for taking so long to respond, i totally forgot about this :/

The patch looks good to me now so you can add:

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

Please send a v6 version of the patch with the above tag an rebased on=20
top of for-next. Maybe you can move the DMI entry and descriptor to the
other Mechrevo entries?

Thanks,
Armin Wolf

>>> Am 11.10.26 um 10:14 schrieb Donjuanplatinum:
>>>
>=20
>=20
>>> Does the OEM control center for Windows support battery charging
>>> modes? If yes then you should also select
>>> UNIWILL_FEATURE_BATTERY_CHARGE_MODES.
>>>
>>> Other than that the patch looks fine to me, but i would be very happy
>>> if you could rebase it on the current for-next branch.
>>>
>>> Thanks, Armin Wolf
>=20
>> Hi Armin, I think some of my previous replies may have been missed. I
>> have added and tested the battery charging mode:
>=20
>>>> Can you check if UNIWILL_FEATURE_BATTERY_CHARGE_MODES also works on
>>>> your device?  Please note that the embedded controller will still
>>>> report to charge the battery to 100%, so this is not a reliable
>>>> indicator. Do you know if the Windows OEM app provides such a
>>>> setting on this device?
>>>>
>>>> Thanks, Armin Wolf
>>>>
>=20
>>> I also checked the battery charge modes in the Windows OEM
>>> application. The OEM application provides this setting.
>=20
>>> Additionally, I used the interfaces exposed by the OEM's
>>> ACPIDriverDll.dll to test the three charge modes and confirmed that
>>> their behavior matches the current implementation in the Uniwill
>>> driver.
>=20
>=20
>=20
>>> Other than that the patch looks fine to me, but i would be very happy =
if you
>>> could rebase it on the current for-next branch.
>=20
>> I put the rebased patch here,it now base the for-next:
>=20
>> >From c45bac93447a52dd2e4a76395202a13c6d91763c Mon Sep 17 00:00:00 2001
>> From: Donjuanplatinum <donplat@barrensea.org>
>> Date: Mon, 2 Nov 2026 11:03:25 +0800
>> Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO=
 WUJIE
>>   Series 15 X Pro
>=20
>> Add support for the MECHREVO WUJIE Series 15 X Pro (WUJIE
>> Series-X5SP4NAG).
>=20
>> Signed-off-by: Yifei Yao <donplat@barrensea.org>
>> ---
>>   drivers/platform/x86/uniwill/uniwill-acpi.c | 22 ++++++++++++++++++++=
+
>>   1 file changed, 22 insertions(+)
>=20
>> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/plat=
form/x86/uniwill/uniwill-acpi.c
>> index f62d59f29676..d49be1caea50 100644
>> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
>> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
>> @@ -2715,6 +2715,20 @@ static struct platform_driver uniwill_driver =3D=
 {
>>   	.shutdown =3D uniwill_shutdown,
>>   };
>> +static struct uniwill_device_descriptor series_x5sp4nag_descriptor __i=
nitdata =3D {
>> +	.features =3D UNIWILL_FEATURE_FN_LOCK |
>> +		    UNIWILL_FEATURE_SUPER_KEY |
>> +		    UNIWILL_FEATURE_CPU_TEMP |
>> +		    UNIWILL_FEATURE_PRIMARY_FAN |
>> +		    UNIWILL_FEATURE_SECONDARY_FAN |
>> +                 UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
>> +		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>> +		    UNIWILL_FEATURE_AC_AUTO_BOOT |
>> +		    UNIWILL_FEATURE_USB_POWERSHARE,
>> +	.kbd_led_single_color =3D false,
>> +	.kbd_led_max_brightness =3D 4,
>> +};
>> +
>>   static struct uniwill_device_descriptor machenike_l16p_descriptor __i=
nitdata =3D {
>>   	.features =3D UNIWILL_FEATURE_FN_LOCK |
>>   		    UNIWILL_FEATURE_SUPER_KEY |
>> @@ -3075,6 +3089,14 @@ static const struct dmi_system_id uniwill_dmi_ta=
ble[] __initconst =3D {
>>   		},
>>   		.driver_data =3D &x4sp4nal_descriptor,
>>   	},
>> +	{
>> +		.ident =3D "MECHREVO WUJIE Series 15 X Pro",
>> +		.matches =3D {
>> +			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
>> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-X5SP4NAG"),
>> +		},
>> +		.driver_data =3D &series_x5sp4nag_descriptor,
>> +	},
>>   	{
>>   		.ident =3D "MACHENIKE L16 Pro",
>>   		.matches =3D {
>> --=20
>> 2.56.0
>=20
>=20

