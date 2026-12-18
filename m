Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621108;
	b=P0NqJdPmO5+Lrikgxbh1EgsAXfQL4hjnlcTNP4Ol4OCWgaCCqNGuLZxljjQQfyXuQBI4
	 x9OvznHj/c18h1dMU2nDEDacIjIIMXqGWWWChGY7K6NkO4EvQBadlSzBcOCv//H5OdFbs
	 dT5sr5Sso9TP08/6xkL7kzroeNW+yxAGCOhiz0xYb1ZufzegX8nUfz7TNw8YyMtG6ebBM
	 JJqUeICwPC8w1BKUOrCHm4UU9flYEQfU3oj96fL71J9zRm0ucm6DsddlOYkUYBnqNHKgW
	 yZziiq8UH9Mi8QoEArNQRRBZbXrVBseXhhsxV+jCqOO3iFp6O2IfBqeakd5oqZ1AfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621108;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=uyvPbukDLrn6WbMbtNF7OFRwpNPdyZ3AOwqAf+7Tp+4=;
	b=I/z88okjI82sPsZt1htpY1mCJXWQZloPH0xPYpqToA+n/ikFAq3CtB68uVjlVlS2YAu/
	 ilSKUDsHIivzcgKhTB1WHYc3hgYHtfQsnLNNrduNdZ/Dh6/2v5vhRPdRAhzXnipqSEsXU
	 Lb2Han3HCG0hSpp6Ub81xRvUqDY6w30M+kpGWnhAQy6QT700KmGslsfNUA8a7plRgF/+/
	 E9pZ/ptE6Nn+lR9fV8lrGd6ha3/YHo5N8+PEBgE1FGINjvOm/qhmADtxJ92MRyaxtNcx/
	 T/h1SaGGY9YdRhTvHx/WxTadGetqdx2pumoHVZpBTjlCTi5wK3hvsIdZBvHpYyGRhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pbHg292g;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785AF606A338
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 19:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785AF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pbHg292g
DKIM2-Signature:  i=1; m=1; t=1797621105;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:JWeojc8H0wjwO3E1CMpKheZCzF+s
   C8qIcCZ+o7ee0aUlF29k+TpxKIjgg4/lCY/dLq/fvqHnzK2fjycVAXSm/BSp2KofQsQPxDR/SYs
   ejcqQdOvkg33rfxE/zsIhsKvfNca4Lpjuxr9QFQ4IEtfxhiWWSXj9yv91Os5oK3anzX/x82ssrz
   kHbd/4ztQzTchCNYBm4qZPGwtYHhsl8o794rb+r/ZHL1u04Df0WHqpyrZ+86zSYJviSjXGQNU+6
   C7YGW6OSQA+ksZ8BK4ZawtETklHanUmfjlgLZ7W5HFLLRt/mewZlnW6C0KS74uVsMCOCJ4DqEAX
   Flg6vrA+/QJWNA==;
Message-Instance:  m=1;
 h=sha256:
   22u+6iyEakkaF817Me/lG9hsf9T9k090gOist4iEvic=:
   tktyYMcMhsADzZx35wGRND+cett0hEqmczoBjBoRBxo=,
  sha512:
   2lsRkvIvfZCzGxFOxIn9MPQBGmxD1OPPRYKZDA3uQJV84J5H56zcTu9PVnTmPP/ZoqGOuKUsiMt2aMffVS/n2w==:
   ke27u1H1+S1F6QN5yvuK1PYBicFMHyNUA1X2d5XZb02+b5s9fkIjSMtBdtWwnAUMgWyJGsLRs7m7e8RSmNjPQg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797621101; x=1798225901; i=w_armin@gmx.de;
	bh=uyvPbukDLrn6WbMbtNF7OFRwpNPdyZ3AOwqAf+7Tp+4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=pbHg292gUCJZCr+lVveecMGdicqX3C5vJbN6mEqgC4S5LZsC1Ptcga1I94uncZK/
	 8I8tBVM7GAkvEzdtxd7XJ2F0MlAlxbBLV1FZViUkd9ZDWDGMk0xqVTdSK4SGMK5VC
	 4DDCWaSeoTJZGKJ+htFJkaOK8c4P4FNHFKxSHZY9tJ8EB50ZBgRF/YAVOqtvYZ7pR
	 GyaTBWk9i76SjNL6j9otftvyaBKoY6YeR7mxvNfJkAjGqdAWQtgfx8TJFMiFsqx5W
	 yjSmlJbUvBtLHb+MWLJsg2uzAecFB9L5X0lKS3MOyQMAqT6CUA2JxoDvhQkgT9cbi
	 34Jm6emp9Dpt7eaTGg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MHXBp-1xa0ey2dyT-00GuvG; Fri, 18
 Dec 2026 20:11:41 +0100
Message-ID: <5e03b017-a0fc-4919-a49a-4b5f2dca0cbe@gmx.de>
Date: Fri, 18 Dec 2026 20:11:39 +0100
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
Subject: Re: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK
 Executive features
To: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Werner Sembach <wse@tuxedocomputers.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208023702.3995197-1-christophm30@gmail.com>
 <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
 <CAHB2gtSXVHrjyxgXaeMUePfKmWNpLHR48APOCO9ROC3y3kWUJQ@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CAHB2gtSXVHrjyxgXaeMUePfKmWNpLHR48APOCO9ROC3y3kWUJQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:jwGVjhxX+JJhGS5ce+bzEDj7KnuIOwc0gJnwuwOwq9uGciOwPL5
 G1ojp0cMh02Ouza+KHcM82MVLC9H/oTLXhJEdWRh/FdK2O82nDuiboyh/JRp5qCdXygj8Z9
 sBlsseHum4jYiSIepEcUV2vsEAgzF9Z7fbcj5Tuxyv4h3wp5jmXqPhYehqbaqRN1o3RUZuF
 O79/G6KgmcL1aenyg6nMw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:c4NqA3/DtJo=;wblFWhEdntTpTAHjOWMJMyQ3umA
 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
 gVqS+a

Am 16.12.26 um 00:30 schrieb Christoph M=C3=BCllner:
> On Tue, Dec 8, 2026 at 3:47=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote=
:
>>
>> Am 08.12.26 um 03:37 schrieb Christoph M=C3=BCllner:
>>> The initial support for the SLIMBOOK Executive (13th Gen Intel) only
>>> enabled the battery charge limit. Enable the following features as wel=
l,
>>> which have now been verified on this machine:
>>>
>>> - CPU temperature and both fans (hwmon): the values match the EC
>>>     registers and follow coretemp under load; the machine has two fans
>>> - keyboard backlight: white only, three levels (off/dim/bright) cycled
>>>     by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings a=
s on
>>>     the PHxPxxx devices are used (single color, maximum brightness 2);
>>>     sysfs writes, brightness_hw_changed, suspend/resume and the UPower=
 /
>>>     GNOME idle dimming work
>>> - super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
>>>     the state is restored on resume
>>> - AC auto boot: with the option enabled the machine powers on when the
>>>     DC adapter is plugged in, with the option disabled it does not; th=
e
>>>     setting is retained while powered off
>>> - USB power share: with the option enabled before power off, the left
>>>     USB-C port charges a phone while the machine is off and the USB-A
>>>     ports supply a small amount of power (the phone reports a charging
>>>     problem); the right USB-C port supplies no power. With the option
>>>     disabled, no port supplies power. The EC clears the setting when t=
he
>>>     machine is powered on again.
>>>
>>> Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
>>> toggle gesture), USB-C power priority (0x07CC has a different layout o=
n
>>> this EC: it reports the power source) and the charging profiles (the
>>> BIOS uses the charge limit register) are not enabled. The machine has
>>> no lightbar and no discrete GPU.
>>
>> Hi,
>>
>> this patch looks fine to me, but i am a bit surprised that your device
>> does not support FN lock. Does Fn + ESC work?
>=20
>    No, it doesn't. I logged the AT keyboard, the Uniwill WMI events and =
the
>    EC registers while pressing the keys:
>=20
>    - Fn+Esc does not toggle anything: there is no Fn lock event (0xB8), =
and
>      the Fn lock status bit (0x074E bit 4) stays 0. It never changed in =
any
>      of my EC dumps either.
>    - The F-keys are primary on this keyboard (F1-F12 without Fn, the med=
ia
>      functions with Fn), and I found no key or combination that swaps th=
em.
>    - The only key with a lock icon is Fn+F2, and that is the super key l=
ock:
>      it sends the SUPER_KEY_ENABLE/DISABLE events (0x41/0x40) and toggle=
s
>      0x0768 bit 0. That one is enabled by the patch.
>=20
>    Thanks,
>    Christoph

I see, can you manually enable/disable FN lock thru the sysfs attribute=20
or has this attribute no effect?

Thanks,
Armin Wolf

>=20
>>
>> Thanks,
>> Armin Wolf
>>
>>> Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.
>>>
>>> Signed-off-by: Christoph M=C3=BCllner <christophm30@gmail.com>
>>> ---
>>>    drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
>>>    1 file changed, 10 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/pla=
tform/x86/uniwill/uniwill-acpi.c
>>> index 6403621ae899..c250794fb902 100644
>>> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
>>> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
>>> @@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4na=
l_descriptor __initdata =3D {
>>>    };
>>>
>>>    static struct uniwill_device_descriptor slimbook_executive_rpl_desc=
riptor __initdata =3D {
>>> -     .features =3D UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
>>> +     .features =3D UNIWILL_FEATURE_SUPER_KEY |
>>> +                 UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
>>> +                 UNIWILL_FEATURE_CPU_TEMP |
>>> +                 UNIWILL_FEATURE_PRIMARY_FAN |
>>> +                 UNIWILL_FEATURE_SECONDARY_FAN |
>>> +                 UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>>> +                 UNIWILL_FEATURE_AC_AUTO_BOOT |
>>> +                 UNIWILL_FEATURE_USB_POWERSHARE,
>>> +     .kbd_led_single_color =3D true,
>>> +     .kbd_led_max_brightness =3D 2,
>>>    };
>>>
>>>    static const struct dmi_system_id uniwill_dmi_table[] __initconst =
=3D {
>>
>=20

