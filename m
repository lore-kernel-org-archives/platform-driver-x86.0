Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309886;
	b=AEew4qC6073AObXRIIYYT1hmqZ9ZwWNZSfrT07pBjOCjzqlhNCy/1dbVqsJ9FQq0XSHu
	 +AR7wHUo1rHoxmfwywGHkyQahHzmU15CaPbiPZuiXTcTArh1IEPkF+741HUXwUFM3Ly5c
	 8KL5uiBgzWkvaaNtqbDKmIw2Ytd7LbMFBQ2rGtl6GOp6Hl/CI59Xa3KLZOAQBYf0hdVXv
	 8hfzcAmhCOMvdKn9wdXkN33anFYzFs/p6DagfXoGFyI27e84erEyO5Hx3Xuc/pDD+Uu/X
	 bO12ydVYwONAkdAnAKTPj9YR9JaFr6DTRpx6pTgErXD+tz1c9zs6bzxZSSTrNkSG7KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309886;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ziAh3FGfKI9Q5LZMznnvZSfak6Q+4a0rKPz2uXY2bHE=;
	b=MqViqbrL5f5qr3jM7P1INKBynAcZ+26q1MkjRIc/BGZBwzxIxMhxBo5ZWOL+U9n76h4i
	 6FlFFk809Yf4g2mJg+cm7UXaBta+4n8pc2EX3oESVEuLd2W0R2Sb1aGzFnQMWtfKfH2n0
	 MbuSVAil9yfJm/Rf24ahPfmDtWwzsE5BetppAkvsaFGz36Ky+wrv+fE2dtC2NmA4RxsY1
	 6p6g5xWrdYlZn01JpWHhZ/1fIip0wdftzES1OXscgD5pYag6AnnwHsp1sBmQyYyjswFZJ
	 mf8hQLim0kPQBSn2FXKPTay2z5nz93M1XKu8Swk024y8loHJ3etouiAVingLkA5ydvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AelJTGZb;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555F3606A339
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555F3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AelJTGZb
DKIM2-Signature:  i=1; m=1; t=1796309883;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:PnyJNX+BgYBH1RRdp+jLGXpFUTvl
   bqw7VjIHJ/BsLUTElAZpZJrUg5PwRvydX66vTK3SR257kXQfM1Yr1Uh6QRR4kJ1SEtEhgfg+f35
   Cq8gcyDGa3lUd5vvUFCuV6LFD1dDGV4AMfKMeugLCgX88rvYLsuAveG/TBROYOKlVShXQBjyPyY
   OCBHq9vyT582+89qEaWb1nwItM12S6WmOIn6QAeDhcOQlzGjuaYiAzLJsItfDvKELnDHU8hdZEI
   63YlgvBVnqFXUfZH4TWRZtP0LBNmKPXbgn13YC3KzELrsi5J6JwQkjwjtsWHBF4dLqfPc08OJYT
   +GeHHXdIuTy4Ig==;
Message-Instance:  m=1;
 h=sha256:
   ZXIwb5MuX7wg18rMShpEOI9pYtSU4QJ/wRSpexHpd00=:
   ziAh3FGfKI9Q5LZMznnvZSfak6Q+4a0rKPz2uXY2bHE=,
  sha512:
   lBRjsbathuPyFBLRFQ/blRPfZh9W9h1hMJ/mdzJVJoaSfA6EmzO8fiaxEmAcBi3H91znM7FnNggBLtiAHYgKHw==:
   0u5bARIrG6DBsBEJThhUcUlksYTNJFuUp5dp2lRzzC+x5ISUY880xadw73sf/whpi3IrIxgCagnwhArl4zJ3Rw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796309879; x=1796914679; i=w_armin@gmx.de;
	bh=ziAh3FGfKI9Q5LZMznnvZSfak6Q+4a0rKPz2uXY2bHE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=AelJTGZb8NHIxYmA/Lq4oqllXhuU/ruhCnM2CFyp9I9UQ2YgO8pI0mLr0ZDtIeIx
	 MVPwNRA/rHaIgdEyXU646ItyQtIcT83QGBPnRAlPPuoQ+7FNxIrSny8ImsLd7pnmT
	 4RR9JCVt9n9Glik7SkKTpI3Mzvi6CnA5/rzVowzNuT4TN8PPw+ub9GAdjCMf4Nrvp
	 8KRi46cFLLW070NsQRS7Y2eAYr0l2TAxFHue/gd0lyFAawFYa/UrWHoGcvmiVDzdX
	 ywgNmKaN6amzEjWrIWlAd0/R5lOyzaOJVV0AtgkJHo3pE+YSc84m870dkdxkMjYRD
	 C8BRM+ibfkFWzcWi+g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MGQjH-1xgcUl3VFt-004PDm; Thu, 03
 Dec 2026 15:57:58 +0100
Message-ID: <2a661468-ca27-4c54-8787-75f76cb0d678@gmx.de>
Date: Thu, 3 Dec 2026 15:57:57 +0100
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
Subject: Re: [PATCH 1/2] platform/x86: dell: Add new dell-wmi-pega driver
From: Armin Wolf <W_Armin@gmx.de>
To: teolyub@gmail.com
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <848ebb18-b9bf-4747-9403-fa8da4fba2ad@gmx.de>
 <5C8178E2-6BDF-4110-82FA-0AA4628DEFB6@gmail.com>
 <310d09a6-8cef-4ccc-95f2-cd2378e1f27f@gmx.de>
Content-Language: en-US
In-Reply-To: <310d09a6-8cef-4ccc-95f2-cd2378e1f27f@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DPNkN0dqIRp8JWv0e6SxXYEJEEHrDYtXRbSHMHctznLP8yi+Tny
 bSwK3nqirF2ARyZipVDygS4MSbyrI5CoeJ1yFQ1IYnkOJFPfcDS6Z5hDbY1ersEl7ISz+Up
 kLdQwu/eUh/o0/CN7UqTdH3kiVxoeadmo4K+DDgCXrjW3rjA7JI8v1hI647C2qfwxLFVhbn
 AFfD0fCQ8ZAX3IkoDl+tQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Jg/aB+IBGss=;ixxuv8b7BInruwhOG8s8X0tltGd
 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
 lF7H1t

Am 20.11.26 um 22:06 schrieb Armin Wolf:
> Am 18.11.26 um 07:24 schrieb teolyub@gmail.com:
>=20
>> Hi all - please proceed with the patch and thank you all for your work!
>>
>> Sent from my mighty iPhone 13 mini
>=20
> Thanks, did you check the second patch as well? This one was not=20
> included in the
> custom module i send you, so i want to make sure that said patch does=20
> not break
> the event handling.
>=20
> Thanks,
> Armin Wolf

Did you find time to test the second patch?

Thanks,
Armin Wolf

>=20
>>> On 17 Nov 2026, at 22:31, Armin Wolf <W_Armin@gmx.de> wrote:
>>>
>>> =EF=BB=BFAm 17.11.26 um 23:17 schrieb Ilpo J=C3=A4rvinen:
>>>>> On Tue, 17 Nov 2026, Armin Wolf wrote:
>>>>> A user has reported that the WMI hotkey events on Dell All-In-One
>>>>> machines need to be manually enabled on some models thru a separate
>>>>> WMI device. This WMI device seems to be present on many other models
>>>>> but has no effect on them.
>>>> Can you rephrase this to not textually depend on "user" or "user's
>>>> report", just state what the problem is, not how you became aware of=
=20
>>>> it.
>>>>> Add a small driver for enabling support for this WMI device. This
>>>>> enables the HDMI Input key on the Dell OptiPlex 7400 All-in-One
>>>>> machine.
>>>>>
>>>>> Reported-by: Teodora <teolyub@gmail.com>
>>>>> Closes: https://lore.kernel.org/platform-driver-=20
>>>>> x86/0TZENT.54P2IBFQRED22@gmail.com
>>>>> Tested-by: Teodora <teolyub@gmail.com>
>>>>> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>>>>> ---
>>>>> =C2=A0 Documentation/wmi/devices/dell-wmi-pega.rst | 82 ++++++++++++=
++++++
>>>>> =C2=A0 MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 6 ++
>>>>> =C2=A0 drivers/platform/x86/dell/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 13 +++
>>>>> =C2=A0 drivers/platform/x86/dell/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
>>>>> =C2=A0 drivers/platform/x86/dell/dell-wmi-pega.c=C2=A0=C2=A0 | 93 ++=
++++++++++++++=20
>>>>> +++++
>>>>> =C2=A0 5 files changed, 195 insertions(+)
>>>>> =C2=A0 create mode 100644 Documentation/wmi/devices/dell-wmi-pega.rs=
t
>>>>> =C2=A0 create mode 100644 drivers/platform/x86/dell/dell-wmi-pega.c
>>>>>
>>>>> diff --git a/Documentation/wmi/devices/dell-wmi-pega.rst b/=20
>>>>> Documentation/wmi/devices/dell-wmi-pega.rst
>>>>> new file mode 100644
>>>>> index 000000000000..935c8511594b
>>>>> --- /dev/null
>>>>> +++ b/Documentation/wmi/devices/dell-wmi-pega.rst
>>>>> @@ -0,0 +1,82 @@
>>>>> +.. SPDX-License-Identifier: GPL-2.0-or-later
>>>>> +
>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>> +Dell All-In-One Series Platform Integration (dell-wmi-pega)
>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>> +
>>>>> +Introduction
>>>>> +------------
>>>>> +
>>>>> +Many Dell All-In-One devices contain a WMI device for notifying=20
>>>>> the underlying platform
>>>>> +of various OS-specific events like power up, shutdown and=20
>>>>> backlight brightness control.
>>>>> +
>>>>> +Not implementing support for this WMI device might prevent hotkeys=
=20
>>>>> exposed over WMI from
>>>>> +working on some models.
>>>>> +
>>>>> +WMI interface description
>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
>>>>> +
>>>>> +The WMI interface description can be decoded from the embedded=20
>>>>> binary MOF (bmof)
>>>>> +data using the `bmfdec <https://github.com/pali/bmfdec>`_ utility:
>>>>> +
>>>>> +::
>>>>> +
>>>>> + [WMI, Dynamic, Provider("WmiProv"), Locale("MS\\0x409"),
>>>>> +=C2=A0 Description("Class used to operate method - WMBC"),
>>>>> +=C2=A0 guid("{2D703EE8-36AC-4F88-BDB5-7556CE6B2946}") : ToInstance]
>>>>> + class AcpiOSD_WMBC_method : WMIMethod {
>>>>> +
>>>>> +=C2=A0=C2=A0 [key, read]
>>>>> +=C2=A0=C2=A0 string InstanceName;
>>>>> +
>>>>> +=C2=A0=C2=A0 [read]
>>>>> +=C2=A0=C2=A0 boolean Active;
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(1), Implemented, read, write,
>>>>> +=C2=A0=C2=A0=C2=A0 Description("Invoked by AP when system up.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationStartUp([out, Description("Ret=
urn=20
>>>>> Value")] uint32 RetVal);
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(2), Implemented, read, write,
>>>>> +=C2=A0=C2=A0=C2=A0 Description("Invoked by AP when system is going =
to off state.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationStop([out, Description("Return=
 Value")]=20
>>>>> uint32 RetVal);
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(3), Implemented, read, write,
>>>>> +=C2=A0=C2=A0=C2=A0 Description("Invoked by Application to tune up b=
rightness.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationBrightnessUP([out, Description=
("Return=20
>>>>> Value")] uint32 RetVal);
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(4), Implemented, read, write,
>>>>> +=C2=A0=C2=A0=C2=A0 Description("Invoked by Application to tune down=
 brightness.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationBrightnessDown([out,=20
>>>>> Description("Return Value")] uint32 RetVal);
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(5), Implemented, read, write,=20
>>>>> Description("Reserved.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationRSVD1([out, Description("Retur=
n=20
>>>>> Value")] uint32 RetVal);
>>>>> +
>>>>> +=C2=A0=C2=A0 [WmiMethodId(6), Implemented, read, write,=20
>>>>> Description("Reserved.")]
>>>>> +=C2=A0=C2=A0 void PegaOemNotificationRSVD2([out, Description("Retur=
n=20
>>>>> Value")] uint32 RetVal);
>>>>> + };
>>>>> +
>>>>> +The return value of each WMI method should be equal to the WMI=20
>>>>> method ID.
>>>>> +
>>>>> +WMI method PegaOemNotificationStartUp()
>>>>> +---------------------------------------
>>>>> +
>>>>> +Notifies the platform that the OS is operational. On some models=20
>>>>> this WMI method also enables
>>>>> +reporting of hotkey events over WMI.
>>>>> +
>>>>> +WMI method PegaOemNotificationStop()
>>>>> +------------------------------------
>>>>> +
>>>>> +Notifies the platform that the OS is shutting down.
>>>>> +
>>>>> +WMI method PegaOemNotificationBrightnessUP()
>>>>> +--------------------------------------------
>>>>> +
>>>>> +Notifies the platform that the user wants to increase the=20
>>>>> backlight brightness. This WMI method
>>>>> +usually only forwards this request to the acpi-video driver, so=20
>>>>> the dell-wmi-pega driver does
>>>>> +not use it.
>>>> Could these paragraphs be reflowed to 80 chars as long textual lines=
=20
>>>> are
>>>> harder to read (eye movement required).
>>> Sure, will do.
>>>
>>>>> +WMI method PegaOemNotificationBrightnessDown()
>>>>> +----------------------------------------------
>>>>> +
>>>>> +Notifies the platform that the user wants to decrease the=20
>>>>> backlight brightness. See
>>>>> +``PegaOemNotificationBrightnessUP()`` for details.
>>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>>> index bd31e734669e..fb9a80f96900 100644
>>>>> --- a/MAINTAINERS
>>>>> +++ b/MAINTAINERS
>>>>> @@ -7534,6 +7534,12 @@ M:=C2=A0=C2=A0=C2=A0 Pali Roh=C3=A1r <pali@ke=
rnel.org>
>>>>> =C2=A0 S:=C2=A0=C2=A0=C2=A0 Maintained
>>>>> =C2=A0 F:=C2=A0=C2=A0=C2=A0 drivers/platform/x86/dell/dell-wmi-base.=
c
>>>>> =C2=A0 +DELL WMI PEGA DRIVER
>>>>> +M:=C2=A0=C2=A0=C2=A0 Armin Wolf <W_Armin@gmx.de>
>>>>> +S:=C2=A0=C2=A0=C2=A0 Odd Fixes
>>>>> +F:=C2=A0=C2=A0=C2=A0 Documentation/wmi/devices/dell-wmi-pega.rst
>>>>> +F:=C2=A0=C2=A0=C2=A0 drivers/platform/x86/dell/dell-wmi-pega.c
>>>>> +
>>>>> =C2=A0 DELL WMI SYSMAN DRIVER
>>>>> =C2=A0 M:=C2=A0=C2=A0=C2=A0 Prasanth Ksr <prasanth.ksr@dell.com>
>>>>> =C2=A0 L:=C2=A0=C2=A0=C2=A0 Dell.Client.Kernel@dell.com
>>>>> diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/=
=20
>>>>> x86/dell/Kconfig
>>>>> index 9f0016056d7e..289379383ccb 100644
>>>>> --- a/drivers/platform/x86/dell/Kconfig
>>>>> +++ b/drivers/platform/x86/dell/Kconfig
>>>>> @@ -228,6 +228,7 @@ config DELL_WMI_AIO
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 depends on ACPI_WMI
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 depends on INPUT
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 select INPUT_SPARSEKMAP
>>>>> +=C2=A0=C2=A0=C2=A0 imply DELL_WMI_PEGA
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 help
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Say Y here if you want to=
 support WMI-based hotkeys on Dell
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 All-In-One machines.
>>>>> @@ -262,6 +263,18 @@ config DELL_WMI_LED
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 This adds support for the=
 Latitude 2100 and similar
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 notebooks that have an ex=
ternal LED.
>>>>> =C2=A0 +config DELL_WMI_PEGA
>>>>> +=C2=A0=C2=A0=C2=A0 tristate "Dell WMI AIO Platform Support"
>>>>> +=C2=A0=C2=A0=C2=A0 default m
>>>>> +=C2=A0=C2=A0=C2=A0 depends on ACPI_WMI
>>>>> +=C2=A0=C2=A0=C2=A0 help
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 This option adds support for WMI-bas=
ed platform integration=20
>>>>> on Dell All-In-One machines.
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 This driver is necessary for enablin=
g the delivery of hotkey=20
>>>>> events to the dell-wmi-aio
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 driver on some machines.
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 To compile this drivers as a module,=
 choose M here: the=20
>>>>> module will be called
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dell-wmi-pega.
>>>>> +
>>>>> =C2=A0 config DELL_WMI_SYSMAN
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tristate "Dell WMI-based Systems mana=
gement driver"
>>>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 default m
>>>>> diff --git a/drivers/platform/x86/dell/Makefile b/drivers/platform/=
=20
>>>>> x86/dell/Makefile
>>>>> index 470874c6e6e6..46c91c240a2c 100644
>>>>> --- a/drivers/platform/x86/dell/Makefile
>>>>> +++ b/drivers/platform/x86/dell/Makefile
>>>>> @@ -27,5 +27,6 @@ obj-$(CONFIG_DELL_WMI_AIO)=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D dell-=20
>>>>> wmi-aio.o
>>>>> =C2=A0 obj-$(CONFIG_DELL_WMI_DESCRIPTOR)=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 +=3D dell-wmi-descriptor.o
>>>>> =C2=A0 obj-$(CONFIG_DELL_WMI_DDV)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D dell-wmi-ddv.o
>>>>> =C2=A0 obj-$(CONFIG_DELL_WMI_LED)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D dell-wmi-led.o
>>>>> +obj-$(CONFIG_DELL_WMI_PEGA)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D dell-wmi-pega.o
>>>>> =C2=A0 obj-$(CONFIG_DELL_WMI_SYSMAN)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D dell-wmi-sysman/
>>>>> =C2=A0 obj-$(CONFIG_DELL_DW5826E_RESET)=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 +=3D dell-dw5826e-reset.o
>>>>> diff --git a/drivers/platform/x86/dell/dell-wmi-pega.c b/drivers/=20
>>>>> platform/x86/dell/dell-wmi-pega.c
>>>>> new file mode 100644
>>>>> index 000000000000..ddb1b6cc6b1c
>>>>> --- /dev/null
>>>>> +++ b/drivers/platform/x86/dell/dell-wmi-pega.c
>>>>> @@ -0,0 +1,93 @@
>>>>> +// SPDX-License-Identifier: GPL-2.0-or-later
>>>>> +/*
>>>>> + * WMI platform integration for Dell All-In-One series.
>>>>> + *
>>>>> + * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
>>>>> + *
>>>>> + * Based on earlier work by Teodora <teolyub@gmail.com>.
>>>>> + */
>>>>> +
>>>>> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>>>> +
>>>>> +#include <linux/cleanup.h>
>>>>> +#include <linux/device.h>
>>>>> +#include <linux/device/driver.h>
>>>>> +#include <linux/dev_printk.h>
>>>>> +#include <linux/kernel.h>
>>>> What for is this?
>>>> I suspect direct device.h include isn't necessary either (and it's
>>>> anyway guaranteed to come through wmi.h).
>>> Good question, i copied it from one of the other WMI drivers.
>>>
>>> I will remove both includes in the next revision.
>>>
>>>>> +#include <linux/module.h>
>>>>> +#include <linux/slab.h>
>>>>> +#include <linux/types.h>
>>>>> +#include <linux/wmi.h>
>>>>> +
>>>>> +#define PEGA_GUID=C2=A0=C2=A0=C2=A0 "2D703EE8-36AC-4F88-BDB5-7556CE=
6B2946"
>>>>> +
>>>>> +enum dell_pega_method {
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_STARTUP=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 =3D 0x01,
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_STOP=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 =3D 0x02,
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_BRIGHTNESS_UP=C2=A0=C2=A0=
=C2=A0 =3D 0x03,
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_BRIGHTNESS_DOWN=C2=A0=C2=
=A0=C2=A0 =3D 0x04,
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_RESERVED_1=C2=A0=C2=A0=C2=
=A0 =3D 0x05,
>>>>> +=C2=A0=C2=A0=C2=A0 DELL_PEGA_NOTIFICATION_RESERVED_2=C2=A0=C2=A0=C2=
=A0 =3D 0x06,
>>>>> +};
>>>>> +
>>>>> +static int dell_wmi_pega_invoke(struct wmi_device *wdev, enum=20
>>>>> dell_pega_method method)
>>>>> +{
>>>>> +=C2=A0=C2=A0=C2=A0 struct wmi_buffer input =3D { };
>>>>> +=C2=A0=C2=A0=C2=A0 struct wmi_buffer output;
>>>>> +=C2=A0=C2=A0=C2=A0 int ret;
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 ret =3D wmidev_invoke_method(wdev, 0x0, method, =
&input, &output,=20
>>>>> sizeof(__le32));
>>>>> +=C2=A0=C2=A0=C2=A0 if (ret < 0)
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return ret;
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 __le32 *result __free(kfree) =3D output.data;
>>>>> +=C2=A0=C2=A0=C2=A0 /* The return value should always be equal to th=
e WMI method=20
>>>>> ID */
>>>>> +=C2=A0=C2=A0=C2=A0 if (le32_to_cpu(*result) !=3D method)
>>>> Include for le32_to_cpu()
>>> What would be the correct include for this?
>>>
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -EIO;
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 return 0;
>>>>> +}
>>>>> +
>>>>> +static int dell_wmi_pega_probe(struct wmi_device *wdev, const void=
=20
>>>>> *context)
>>>>> +{
>>>>> +=C2=A0=C2=A0=C2=A0 int ret;
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 ret =3D dell_wmi_pega_invoke(wdev, DELL_PEGA_NOT=
IFICATION_STARTUP);
>>>>> +=C2=A0=C2=A0=C2=A0 if (ret < 0)
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev_err(&wdev->dev,
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
"Failed to notify platform of startup, some hotkeys=20
>>>>> might not work\n");
>>>> braces for multiline constructs.
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 return ret;
>>>>> +}
>>>>> +
>>>>> +static void dell_wmi_pega_shutdown(struct wmi_device *wdev)
>>>>> +{
>>>>> +=C2=A0=C2=A0=C2=A0 int ret;
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 ret =3D dell_wmi_pega_invoke(wdev, DELL_PEGA_NOT=
IFICATION_STOP);
>>>>> +=C2=A0=C2=A0=C2=A0 if (ret < 0)
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev_warn(&wdev->dev, "Fa=
iled to notify platform of=20
>>>>> shutdown\n");
>>>>> +}
>>>>> +
>>>>> +static const struct wmi_device_id dell_wmi_pega_id_table[] =3D {
>>>>> +=C2=A0=C2=A0=C2=A0 { PEGA_GUID, NULL },
>>>>> +=C2=A0=C2=A0=C2=A0 { }
>>>>> +};
>>>>> +MODULE_DEVICE_TABLE(wmi, dell_wmi_pega_id_table);
>>>>> +
>>>>> +static struct wmi_driver dell_wmi_pega_driver =3D {
>>>>> +=C2=A0=C2=A0=C2=A0 .driver =3D {
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .name =3D "dell-wmi-pega=
",
>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .probe_type =3D PROBE_PR=
EFER_ASYNCHRONOUS,
>>>>> +=C2=A0=C2=A0=C2=A0 },
>>>>> +=C2=A0=C2=A0=C2=A0 .id_table =3D dell_wmi_pega_id_table,
>>>>> +=C2=A0=C2=A0=C2=A0 .probe =3D dell_wmi_pega_probe,
>>>>> +=C2=A0=C2=A0=C2=A0 .remove =3D dell_wmi_pega_shutdown,
>>>>> +=C2=A0=C2=A0=C2=A0 .shutdown =3D dell_wmi_pega_shutdown,
>>>>> +=C2=A0=C2=A0=C2=A0 .no_singleton =3D true,
>>>>> +};
>>>>> +module_wmi_driver(dell_wmi_pega_driver);
>>>>> +
>>>>> +MODULE_AUTHOR("Armin Wolf <W_Armin@gmx.de>");
>>>>> +MODULE_DESCRIPTION("Dell All-In-One series platform integration");
>>>>> +MODULE_LICENSE("GPL");
>>>> Just the mandatory nitpicking :-), seems fine otherwise.
>>> Thanks,
>>>
>>> i will wait with sending a v2 until Teodora has tested the second patc=
h.
>>>
>>> Thanks,
>>> Armin Wolf
>=20
