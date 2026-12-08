Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741243;
	b=FQWK65mS30XjiTcMLffXxdUwqg80iXco4QnzG+ZWDQgPDqU8pIgWkDFPA2PQpCbK+trc
	 AIpcT11xZCUTkxKzA5BwEmOUqFJKGTIi9faKH4yBhbmlGZ8t3HCG+zT1UT7CRo24wV+Qj
	 LPHd28C4FsZtj1MMJdJyvTOqLDUxbswI87ZPXF4PPCU8MUuI+Wijxb2LxfbdHJhu19fIJ
	 f8U8xxgv8Q2ZRbR5cLmnPaxs3TCQsqCxSe+SbXWmdAqhMOvDy/6WfYINqIUysg03F6Y/8
	 V527ArWHAOGm7hngFxbpRi3UMS84jpsDhJWCHQg/5WZZzBQYqQxEfOjYAKfpdn1UMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741243;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=LRh4iqE1/J8Fzv9q+vVYOPgXBmzcnKo1CKCMenU8JLs=;
	b=ugRe9lg2WI718SGWaVe6m6XFGeLA+6cc+p8S6q1jJEYqk+n5DnutWhIl1hGc8SrftkAJ
	 Cwv7OlmJpFTwmVfUyE5HTaSQov6QpndFxPgohMFM4C8MYiGOaTUZK8v4FyAKo1lx3To+q
	 3eL7ZgBa/E6TWfAbj0cUmZFqmUYxFHOI67EMbpjwF0h11rjb+NKQZKFL6bG2cwnVa+DuL
	 0oe2pXStFSswSnBUXoCUvIaWRDkmCTqZOf7la4rzV+v0re7qkKQzAlnu5PyOxRXuZH+V8
	 d92LVFFrT9oAPDlnJPUXHnDVobVJdmdMIkZlak3ETmKBmby4WDDQay2JarzzUG/H3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=o7y7+mC1;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCAD606A6A4
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 14:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCAD606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=o7y7+mC1
DKIM2-Signature:  i=1; m=1; t=1796741240;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:iY1u7xYpWO68I0yFt/k0DlUZzE2y
   s6GlWJgceICU/mDoUXWSoBU11cOIGNpWB7uAJqD8U6XQVAR6U+zAbVqQkdSsgdA9P1YTq55oPIB
   3U+oQYcvGBPDDGPysoAxypHoKEjJsGyy0DHWxgot2lEHPgE3Obtgr0z6taVAkltpvdqyznvXWF6
   dVAQmtB4lwmLTPjuw1aizmc9Wv0e5drpxlIhneKQ8xCQlhDB/S+g2E7v0vkWmMNn/+elLeT2CLz
   6G4OOldYBv7tvrL9hNj2r2N408IOLB6BLyM+sNiZkds0y7tbyuydFVInwYR92huwZF4onNxxJZN
   wJuamfOKBbZLaw==;
Message-Instance:  m=1;
 h=sha256:
   sqi0Vx7Cdvbke8eucAniRusnhyQw86gFBQr28PEXe9A=:
   BjxawS7YVzzjvt3zeXc+k6TH+rIF1eaceZNatl8FSHU=,
  sha512:
   ZVsUN6xnwqnYgyVGX9M63W7LXk2eywB8BgfkjQwFDbnKIBTJMxQ+8GMIBDJPRt/z0vNReg4Qg+FrxZCD6ORC8w==:
   50WoBaqe+gjAEe865q7Jc4xlXdldjJ1xd9P22IcbwWJ8+/C0vcs23bZz597eYt3d2RKnBmF+MK6EPI+EOn5QGA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796741227; x=1797346027; i=w_armin@gmx.de;
	bh=LRh4iqE1/J8Fzv9q+vVYOPgXBmzcnKo1CKCMenU8JLs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=o7y7+mC1uM0E1sxgvL/Jx45k7CbhW7gupNoCzFWQNSgXnjcyGl2AcoPl7k7kQkAB
	 0XC3BQL4ECcLKIv8FfDjX3QcZEFjtvjzRBkNwqgyCcw3XgcK2IQdntegSQZU4RkuR
	 nE+i26QDlsOWiOY3oyG3KMGzvxfc3aA8OXzo/HMYj1gb3ObiAqzJxVahiyK19qUEG
	 ohSD/OP8RP0hj9n0ATINscYDstHCt4jx54QMFwFIWvrwxolz22ZOxc6gu1HeNqxjE
	 tYPacP3Z907neIH2Vu/mYllVJfcxi6ovwcXBHWpY8M/KEh7R370ekuMkpC6ENMs0U
	 0jgcGpOR6aqmSDASEg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M4JmN-1xbDaN3hh3-00CAOu; Tue, 08
 Dec 2026 15:47:06 +0100
Message-ID: <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
Date: Tue, 8 Dec 2026 15:47:05 +0100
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
To: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208023702.3995197-1-christophm30@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261208023702.3995197-1-christophm30@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JlxXC9F6IvASPK429Bh4+l/UDlohnIgn6N+CRXd9YZzCri3kG3l
 JbCtvH/e61V0y9iVm+w7rwptSahzeWRBLCfaXbQeoMZoKZ15mormsa9lKXY2QiLGlleIvnf
 EVX9wGuvWniYEvGqoLUJjj9L7sqnSMTcSmwcNEUgllN/LLAdb2PHOUFmw4E0Oo45cNXVzNx
 6ryODOXzC0faTlxo8EF0Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WBbDHG83hLQ=;iyLxaUA6SNCg+DSiYIH+b/SXBu4
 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

Am 08.12.26 um 03:37 schrieb Christoph M=C3=BCllner:
> The initial support for the SLIMBOOK Executive (13th Gen Intel) only
> enabled the battery charge limit. Enable the following features as well,
> which have now been verified on this machine:
>=20
> - CPU temperature and both fans (hwmon): the values match the EC
>    registers and follow coretemp under load; the machine has two fans
> - keyboard backlight: white only, three levels (off/dim/bright) cycled
>    by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings as o=
n
>    the PHxPxxx devices are used (single color, maximum brightness 2);
>    sysfs writes, brightness_hw_changed, suspend/resume and the UPower /
>    GNOME idle dimming work
> - super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
>    the state is restored on resume
> - AC auto boot: with the option enabled the machine powers on when the
>    DC adapter is plugged in, with the option disabled it does not; the
>    setting is retained while powered off
> - USB power share: with the option enabled before power off, the left
>    USB-C port charges a phone while the machine is off and the USB-A
>    ports supply a small amount of power (the phone reports a charging
>    problem); the right USB-C port supplies no power. With the option
>    disabled, no port supplies power. The EC clears the setting when the
>    machine is powered on again.
>=20
> Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
> toggle gesture), USB-C power priority (0x07CC has a different layout on
> this EC: it reports the power source) and the charging profiles (the
> BIOS uses the charge limit register) are not enabled. The machine has
> no lightbar and no discrete GPU.

Hi,

this patch looks fine to me, but i am a bit surprised that your device=20
does not support FN lock. Does Fn + ESC work?

Thanks,
Armin Wolf

> Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.
>=20
> Signed-off-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> ---
>   drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platf=
orm/x86/uniwill/uniwill-acpi.c
> index 6403621ae899..c250794fb902 100644
> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> @@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4nal_=
descriptor __initdata =3D {
>   };
>  =20
>   static struct uniwill_device_descriptor slimbook_executive_rpl_descrip=
tor __initdata =3D {
> -	.features =3D UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
> +	.features =3D UNIWILL_FEATURE_SUPER_KEY |
> +		    UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
> +		    UNIWILL_FEATURE_CPU_TEMP |
> +		    UNIWILL_FEATURE_PRIMARY_FAN |
> +		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
> +		    UNIWILL_FEATURE_AC_AUTO_BOOT |
> +		    UNIWILL_FEATURE_USB_POWERSHARE,
> +	.kbd_led_single_color =3D true,
> +	.kbd_led_max_brightness =3D 2,
>   };
>  =20
>   static const struct dmi_system_id uniwill_dmi_table[] __initconst =3D =
{

