Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666988;
	b=thHTtzjjoYmy6sXiUaxvUR28xCH64Beiusm8hLoB9DF/AIXPhB6K1cmnkS4ZyjMT+KxO
	 R+p2cbVOPwqZ0vm53PyDhurHA/Io+j3Jf/WtK7otUYbgXCDwShxtl8AJ3lEM0n6VLEeHa
	 Oz9fA24oTInASe7moCz+5FSgQa41vwghG/UyDK2J0/MvSrrBZXzXAOy1XZYbsaZh6q3nE
	 q7PLCdQQd8n98ltD/44+avo2v4w94Egte8BWVJR2AxUsuAvwRNu1apKsInxcQby7BlsXG
	 Fzat8g9HiSJT0UdigvLemgEVgGhyOP48uKHqvG4Kx9rpeRWWpg53/5G3pWmyrHeLYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VkBMgwII7vvEUFv4oNxXch8I0JDpXvdg7FpMJNNVaB8=;
	b=cvoo5sPl10At61tUajm34oS4/TbQgX/auFQpJGGlKo2AuWSRrsOuZieQpZi5UeiXakeV
	 MEJ9d8F2Znz6o/JBhBi1PQQMlxL6Y1VKPTOj3RmFsDzq6I0W/efTJcJuk4EX03WD+SgNH
	 EE69Vw7hyRddZiBtZ4JBPfTPlb5nTX9xNmkuAzeX4rv6om9xJf/t3Yt6TnfYDdbY+qe/O
	 I1bGZf5kQ1V7tfaCp6VJmu5rIhWO43KmxdJ4NxiS6TvXQGhQkBYBrZIl4HG6gU4YzQHwU
	 iIdQEul3QJjG4EGyNfuJdZAUaKbwoaMHHttaqVK1yhotgsJZJOZixtdkoNED4SWTnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqsvmhh4;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737E1606A685
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 18:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737E1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqsvmhh4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso30876835e9.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 10:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666986; x=1797271786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:cc:to:subject:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkBMgwII7vvEUFv4oNxXch8I0JDpXvdg7FpMJNNVaB8=;
        b=Wqsvmhh4pcCEw3/3DJy/L7rMsfz+kzcPuHQnsBgQpr3UzkRawShbRXx3YHDhnU1LEH
         oOhJeoAuWR9awQeIU3VfbFj2RbJ3CYBBpNM11d2yDeSFoqVQMbhZ7WstJU2zCsnHlZWr
         ZkuZ3isTTuo11VM2GxoyNruiest6Rb4mRme23nOeRZI9RT3qZ6FYdZN6O1DtQdiIaFDR
         JDVaD52I/8j7ScLMBdpE4mKD0/c8FkAuQiT2W7CPyvYyr/NHQ/Na56yhgB5A3G7l9KOC
         tAlp+E2mYJ9qHn9Ht8GqFggbgRxYyd6/IDz6A3kLp7OzAxwtVLczvAwtfJSbkaMHPR77
         eybA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666986; x=1797271786;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:cc:to:subject:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkBMgwII7vvEUFv4oNxXch8I0JDpXvdg7FpMJNNVaB8=;
        b=WnnlVPdMTLr0MTupWyC0YgwgQ4kNwMSx/EW1Gz+PFpCIwL7ACNGalnOSCWsi6QPVex
         XQYBNQjGWxPGmBdC/qAC20/Pv0+agiyLNeqYmrlE6ynajJT+6+HwvZFuaDd8fsq9gZZC
         l2nInB3DM2Ku3n1AygnYkVBYzE5HWfsS+HLo8XYYIQfiCoNLbegZMeQwIVoKMyi7V9Ru
         Wn6jOLRqS0VzSlRasuTrDf18ZAzOcAPhlsV2kuvr75/sN72mBb2eQiHEkel6/xSbDwps
         GiK4QW4pFbFEPEE9a7gHQ0OvedmqFWHg5v4gNzmu4beW3S2kCUefTglUXUdXg7X++233
         lA+A==
X-Forwarded-Encrypted: i=1; AL+hErHY5j8e/l0ynA779tki4Jnyg/CAL1ul1um6nHxglixjj8XrN9XrP49cYaM+VQtPMqWOSG987tNlRipcYpYoUPwUlOrF@vger.kernel.org
X-Gm-Message-State: APuU4Z8H2xSrifDW2kYdr7hOTgO6UA3QKqijcRoDJKt/8NG4MReqPR0c
	qgHcjoy+r5rGLuUxynLpByIlrYmi78p6oodp3BScKiAmwr4sxr05z3fZOpQgPojs
X-Gm-Gg: AZFdTZeWVQ15ZGMFKd9fWxTGVK+OorJ1L3TOzTqVw5/xHRPr1K7kWOCtOyw5y58yCEc
	q1OVTiFUMBCZ7bH0/etrduvuyCOAYRnAG2iOiS4TGfIsjKhmTJ9Dw+3g7nUz72dKXcUk8qXlmre
	aHbXkOJCECMifXsMNP3TmmZTZAkV6bCadWqo7A+xmmmUwffFAziZmx5pVV8ibCywY1KOx+mlcg2
	JofRMwCC9I6sXDKIEUAMRRw6k3HZQXFQJksleHnIjy/sBUIxsNoCpzZ7z4FfmvwweCfn3TD0FPV
	BK4lw14iKV3i+TNDRO+/1D03rKNVcTkqLp28PCK49ByP04pyVTH3k+ZDPoI3gXuaYc607cWidie
	/P2g7okVMkxs7bZRkAGs549dK1iwoykzTx5ChInr9OUhm2g12VYYN7vH6qgFP3n4YoE2VYSgIYH
	VrS3Zg3yhgTEeos0/rhp0dlxHFBotVYl1iQ/1wUrEZaD5ntddCkUyZGg5/pvhL26t3e+3saxO7+
	RH1+d1qA6g1NecF1wD39+jPy5R2uN++QrR7cyCbF9RXoJnSowF185xBe92W4S9kAfnuTSjQU1nf
	n6l86PfCwas7AmvV4qXAoBfV6dDQEXQCaCs9bctoRSfN+Yxywb/A9Rh4LoIcYjuPn6VLXn9Q9NW
	1fC0p+t8uFXt3vgFUPAAGW0cJeY+QSQ==
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr182767075e9.30.1796666985470;
        Mon, 07 Dec 2026 10:09:45 -0800 (PST)
Received: from ?IPv6:2a05:b100:188e:3c00:4d27:e94f:1af:364b? ([2a05:b100:188e:3c00:4d27:e94f:1af:364b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm25509986f8f.34.2026.12.07.10.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:09:45 -0800 (PST)
Date: Mon, 07 Dec 2026 18:09:38 +0000
From: Teodora <teolyub@gmail.com>
Subject: Re: [PATCH 1/2] platform/x86: dell: Add new dell-wmi-pega driver
To: Armin Wolf <W_Armin@gmx.de>
Cc: Ilpo =?iso-8859-1?q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, LKML
	<linux-kernel@vger.kernel.org>
Message-Id: <24TOPT.VVQ675UOX9WQ@gmail.com>
In-Reply-To: <F3E803EE-4CEE-428B-AFE1-881EC045A972@gmail.com>
References: <2a661468-ca27-4c54-8787-75f76cb0d678@gmx.de>
	<F3E803EE-4CEE-428B-AFE1-881EC045A972@gmail.com>
X-Mailer: geary/46.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi all,


Ignoring event 0xDDF2 seems reasonable to me - I haven't tested this=20
particular patch, but I don't have any objections to the approach.

Thanks again for your work on this!

On Fri, Dec 4 2026 at 11:06:03 +00:00:00, teolyub@gmail.com wrote:
> Hi Armin - apologies for the delay, I=E2=80=99ll find the time by Sunday=20
> and let you know.
>=20
> Sent from my mighty iPhone 13 mini
>=20
>>  On 3 Dec 2026, at 14:57, Armin Wolf <W_Armin@gmx.de> wrote:
>>=20
>>  =EF=BB=BFAm 20.11.26 um 22:06 schrieb Armin Wolf:
>>>>  Am 18.11.26 um 07:24 schrieb teolyub@gmail.com:
>>>>  Hi all - please proceed with the patch and thank you all for your=20
>>>> work!
>>>>=20
>>>>  Sent from my mighty iPhone 13 mini
>>>  Thanks, did you check the second patch as well? This one was not=20
>>> included in the
>>>  custom module i send you, so i want to make sure that said patch=20
>>> does not break
>>>  the event handling.
>>>  Thanks,
>>>  Armin Wolf
>>=20
>>  Did you find time to test the second patch?
>>=20
>>  Thanks,
>>  Armin Wolf
>>=20
>>>>>  On 17 Nov 2026, at 22:31, Armin Wolf <W_Armin@gmx.de> wrote:
>>>>>=20
>>>>>  =EF=BB=BFAm 17.11.26 um 23:17 schrieb Ilpo J=C3=A4rvinen:
>>>>>>>  On Tue, 17 Nov 2026, Armin Wolf wrote:
>>>>>>>  A user has reported that the WMI hotkey events on Dell=20
>>>>>>> All-In-One
>>>>>>>  machines need to be manually enabled on some models thru a=20
>>>>>>> separate
>>>>>>>  WMI device. This WMI device seems to be present on many other=20
>>>>>>> models
>>>>>>>  but has no effect on them.
>>>>>>  Can you rephrase this to not textually depend on "user" or=20
>>>>>> "user's
>>>>>>  report", just state what the problem is, not how you became=20
>>>>>> aware of it.
>>>>>>>  Add a small driver for enabling support for this WMI device.=20
>>>>>>> This
>>>>>>>  enables the HDMI Input key on the Dell OptiPlex 7400 All-in-One
>>>>>>>  machine.
>>>>>>>=20
>>>>>>>  Reported-by: Teodora <teolyub@gmail.com>
>>>>>>>  Closes: https://lore.kernel.org/platform-driver-=20
>>>>>>> x86/0TZENT.54P2IBFQRED22@gmail.com
>>>>>>>  Tested-by: Teodora <teolyub@gmail.com>
>>>>>>>  Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>>>>>>>  ---
>>>>>>>    Documentation/wmi/devices/dell-wmi-pega.rst | 82=20
>>>>>>> ++++++++++++++++++
>>>>>>>    MAINTAINERS                                 |  6 ++
>>>>>>>    drivers/platform/x86/dell/Kconfig           | 13 +++
>>>>>>>    drivers/platform/x86/dell/Makefile          |  1 +
>>>>>>>    drivers/platform/x86/dell/dell-wmi-pega.c   | 93=20
>>>>>>> ++++++++++++++++ +++++
>>>>>>>    5 files changed, 195 insertions(+)
>>>>>>>    create mode 100644=20
>>>>>>> Documentation/wmi/devices/dell-wmi-pega.rst
>>>>>>>    create mode 100644 drivers/platform/x86/dell/dell-wmi-pega.c
>>>>>>>=20
>>>>>>>  diff --git a/Documentation/wmi/devices/dell-wmi-pega.rst b/=20
>>>>>>> Documentation/wmi/devices/dell-wmi-pega.rst
>>>>>>>  new file mode 100644
>>>>>>>  index 000000000000..935c8511594b
>>>>>>>  --- /dev/null
>>>>>>>  +++ b/Documentation/wmi/devices/dell-wmi-pega.rst
>>>>>>>  @@ -0,0 +1,82 @@
>>>>>>>  +.. SPDX-License-Identifier: GPL-2.0-or-later
>>>>>>>  +
>>>>>>>  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>>>>  +Dell All-In-One Series Platform Integration (dell-wmi-pega)
>>>>>>>  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>>>>  +
>>>>>>>  +Introduction
>>>>>>>  +------------
>>>>>>>  +
>>>>>>>  +Many Dell All-In-One devices contain a WMI device for=20
>>>>>>> notifying the underlying platform
>>>>>>>  +of various OS-specific events like power up, shutdown and=20
>>>>>>> backlight brightness control.
>>>>>>>  +
>>>>>>>  +Not implementing support for this WMI device might prevent=20
>>>>>>> hotkeys exposed over WMI from
>>>>>>>  +working on some models.
>>>>>>>  +
>>>>>>>  +WMI interface description
>>>>>>>  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
>>>>>>>  +
>>>>>>>  +The WMI interface description can be decoded from the=20
>>>>>>> embedded binary MOF (bmof)
>>>>>>>  +data using the `bmfdec <https://github.com/pali/bmfdec>`_=20
>>>>>>> utility:
>>>>>>>  +
>>>>>>>  +::
>>>>>>>  +
>>>>>>>  + [WMI, Dynamic, Provider("WmiProv"), Locale("MS\\0x409"),
>>>>>>>  +  Description("Class used to operate method - WMBC"),
>>>>>>>  +  guid("{2D703EE8-36AC-4F88-BDB5-7556CE6B2946}") : ToInstance]
>>>>>>>  + class AcpiOSD_WMBC_method : WMIMethod {
>>>>>>>  +
>>>>>>>  +   [key, read]
>>>>>>>  +   string InstanceName;
>>>>>>>  +
>>>>>>>  +   [read]
>>>>>>>  +   boolean Active;
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(1), Implemented, read, write,
>>>>>>>  +    Description("Invoked by AP when system up.")]
>>>>>>>  +   void PegaOemNotificationStartUp([out, Description("Return=20
>>>>>>> Value")] uint32 RetVal);
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(2), Implemented, read, write,
>>>>>>>  +    Description("Invoked by AP when system is going to off=20
>>>>>>> state.")]
>>>>>>>  +   void PegaOemNotificationStop([out, Description("Return=20
>>>>>>> Value")] uint32 RetVal);
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(3), Implemented, read, write,
>>>>>>>  +    Description("Invoked by Application to tune up=20
>>>>>>> brightness.")]
>>>>>>>  +   void PegaOemNotificationBrightnessUP([out,=20
>>>>>>> Description("Return Value")] uint32 RetVal);
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(4), Implemented, read, write,
>>>>>>>  +    Description("Invoked by Application to tune down=20
>>>>>>> brightness.")]
>>>>>>>  +   void PegaOemNotificationBrightnessDown([out,=20
>>>>>>> Description("Return Value")] uint32 RetVal);
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(5), Implemented, read, write,=20
>>>>>>> Description("Reserved.")]
>>>>>>>  +   void PegaOemNotificationRSVD1([out, Description("Return=20
>>>>>>> Value")] uint32 RetVal);
>>>>>>>  +
>>>>>>>  +   [WmiMethodId(6), Implemented, read, write,=20
>>>>>>> Description("Reserved.")]
>>>>>>>  +   void PegaOemNotificationRSVD2([out, Description("Return=20
>>>>>>> Value")] uint32 RetVal);
>>>>>>>  + };
>>>>>>>  +
>>>>>>>  +The return value of each WMI method should be equal to the=20
>>>>>>> WMI method ID.
>>>>>>>  +
>>>>>>>  +WMI method PegaOemNotificationStartUp()
>>>>>>>  +---------------------------------------
>>>>>>>  +
>>>>>>>  +Notifies the platform that the OS is operational. On some=20
>>>>>>> models this WMI method also enables
>>>>>>>  +reporting of hotkey events over WMI.
>>>>>>>  +
>>>>>>>  +WMI method PegaOemNotificationStop()
>>>>>>>  +------------------------------------
>>>>>>>  +
>>>>>>>  +Notifies the platform that the OS is shutting down.
>>>>>>>  +
>>>>>>>  +WMI method PegaOemNotificationBrightnessUP()
>>>>>>>  +--------------------------------------------
>>>>>>>  +
>>>>>>>  +Notifies the platform that the user wants to increase the=20
>>>>>>> backlight brightness. This WMI method
>>>>>>>  +usually only forwards this request to the acpi-video driver,=20
>>>>>>> so the dell-wmi-pega driver does
>>>>>>>  +not use it.
>>>>>>  Could these paragraphs be reflowed to 80 chars as long textual=20
>>>>>> lines are
>>>>>>  harder to read (eye movement required).
>>>>>  Sure, will do.
>>>>>=20
>>>>>>>  +WMI method PegaOemNotificationBrightnessDown()
>>>>>>>  +----------------------------------------------
>>>>>>>  +
>>>>>>>  +Notifies the platform that the user wants to decrease the=20
>>>>>>> backlight brightness. See
>>>>>>>  +``PegaOemNotificationBrightnessUP()`` for details.
>>>>>>>  diff --git a/MAINTAINERS b/MAINTAINERS
>>>>>>>  index bd31e734669e..fb9a80f96900 100644
>>>>>>>  --- a/MAINTAINERS
>>>>>>>  +++ b/MAINTAINERS
>>>>>>>  @@ -7534,6 +7534,12 @@ M:    Pali Roh=C3=A1r <pali@kernel.org>
>>>>>>>    S:    Maintained
>>>>>>>    F:    drivers/platform/x86/dell/dell-wmi-base.c
>>>>>>>    +DELL WMI PEGA DRIVER
>>>>>>>  +M:    Armin Wolf <W_Armin@gmx.de>
>>>>>>>  +S:    Odd Fixes
>>>>>>>  +F:    Documentation/wmi/devices/dell-wmi-pega.rst
>>>>>>>  +F:    drivers/platform/x86/dell/dell-wmi-pega.c
>>>>>>>  +
>>>>>>>    DELL WMI SYSMAN DRIVER
>>>>>>>    M:    Prasanth Ksr <prasanth.ksr@dell.com>
>>>>>>>    L:    Dell.Client.Kernel@dell.com
>>>>>>>  diff --git a/drivers/platform/x86/dell/Kconfig=20
>>>>>>> b/drivers/platform/ x86/dell/Kconfig
>>>>>>>  index 9f0016056d7e..289379383ccb 100644
>>>>>>>  --- a/drivers/platform/x86/dell/Kconfig
>>>>>>>  +++ b/drivers/platform/x86/dell/Kconfig
>>>>>>>  @@ -228,6 +228,7 @@ config DELL_WMI_AIO
>>>>>>>        depends on ACPI_WMI
>>>>>>>        depends on INPUT
>>>>>>>        select INPUT_SPARSEKMAP
>>>>>>>  +    imply DELL_WMI_PEGA
>>>>>>>        help
>>>>>>>          Say Y here if you want to support WMI-based hotkeys on=20
>>>>>>> Dell
>>>>>>>          All-In-One machines.
>>>>>>>  @@ -262,6 +263,18 @@ config DELL_WMI_LED
>>>>>>>          This adds support for the Latitude 2100 and similar
>>>>>>>          notebooks that have an external LED.
>>>>>>>    +config DELL_WMI_PEGA
>>>>>>>  +    tristate "Dell WMI AIO Platform Support"
>>>>>>>  +    default m
>>>>>>>  +    depends on ACPI_WMI
>>>>>>>  +    help
>>>>>>>  +      This option adds support for WMI-based platform=20
>>>>>>> integration on Dell All-In-One machines.
>>>>>>>  +      This driver is necessary for enabling the delivery of=20
>>>>>>> hotkey events to the dell-wmi-aio
>>>>>>>  +      driver on some machines.
>>>>>>>  +
>>>>>>>  +      To compile this drivers as a module, choose M here: the=20
>>>>>>> module will be called
>>>>>>>  +      dell-wmi-pega.
>>>>>>>  +
>>>>>>>    config DELL_WMI_SYSMAN
>>>>>>>        tristate "Dell WMI-based Systems management driver"
>>>>>>>        default m
>>>>>>>  diff --git a/drivers/platform/x86/dell/Makefile=20
>>>>>>> b/drivers/platform/ x86/dell/Makefile
>>>>>>>  index 470874c6e6e6..46c91c240a2c 100644
>>>>>>>  --- a/drivers/platform/x86/dell/Makefile
>>>>>>>  +++ b/drivers/platform/x86/dell/Makefile
>>>>>>>  @@ -27,5 +27,6 @@ obj-$(CONFIG_DELL_WMI_AIO)            +=3D=20
>>>>>>> dell- wmi-aio.o
>>>>>>>    obj-$(CONFIG_DELL_WMI_DESCRIPTOR)        +=3D=20
>>>>>>> dell-wmi-descriptor.o
>>>>>>>    obj-$(CONFIG_DELL_WMI_DDV)            +=3D dell-wmi-ddv.o
>>>>>>>    obj-$(CONFIG_DELL_WMI_LED)            +=3D dell-wmi-led.o
>>>>>>>  +obj-$(CONFIG_DELL_WMI_PEGA)            +=3D dell-wmi-pega.o
>>>>>>>    obj-$(CONFIG_DELL_WMI_SYSMAN)            +=3D dell-wmi-sysman/
>>>>>>>    obj-$(CONFIG_DELL_DW5826E_RESET)        +=3D=20
>>>>>>> dell-dw5826e-reset.o
>>>>>>>  diff --git a/drivers/platform/x86/dell/dell-wmi-pega.c=20
>>>>>>> b/drivers/ platform/x86/dell/dell-wmi-pega.c
>>>>>>>  new file mode 100644
>>>>>>>  index 000000000000..ddb1b6cc6b1c
>>>>>>>  --- /dev/null
>>>>>>>  +++ b/drivers/platform/x86/dell/dell-wmi-pega.c
>>>>>>>  @@ -0,0 +1,93 @@
>>>>>>>  +// SPDX-License-Identifier: GPL-2.0-or-later
>>>>>>>  +/*
>>>>>>>  + * WMI platform integration for Dell All-In-One series.
>>>>>>>  + *
>>>>>>>  + * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
>>>>>>>  + *
>>>>>>>  + * Based on earlier work by Teodora <teolyub@gmail.com>.
>>>>>>>  + */
>>>>>>>  +
>>>>>>>  +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>>>>>>  +
>>>>>>>  +#include <linux/cleanup.h>
>>>>>>>  +#include <linux/device.h>
>>>>>>>  +#include <linux/device/driver.h>
>>>>>>>  +#include <linux/dev_printk.h>
>>>>>>>  +#include <linux/kernel.h>
>>>>>>  What for is this?
>>>>>>  I suspect direct device.h include isn't necessary either (and=20
>>>>>> it's
>>>>>>  anyway guaranteed to come through wmi.h).
>>>>>  Good question, i copied it from one of the other WMI drivers.
>>>>>=20
>>>>>  I will remove both includes in the next revision.
>>>>>=20
>>>>>>>  +#include <linux/module.h>
>>>>>>>  +#include <linux/slab.h>
>>>>>>>  +#include <linux/types.h>
>>>>>>>  +#include <linux/wmi.h>
>>>>>>>  +
>>>>>>>  +#define PEGA_GUID    "2D703EE8-36AC-4F88-BDB5-7556CE6B2946"
>>>>>>>  +
>>>>>>>  +enum dell_pega_method {
>>>>>>>  +    DELL_PEGA_NOTIFICATION_STARTUP        =3D 0x01,
>>>>>>>  +    DELL_PEGA_NOTIFICATION_STOP        =3D 0x02,
>>>>>>>  +    DELL_PEGA_NOTIFICATION_BRIGHTNESS_UP    =3D 0x03,
>>>>>>>  +    DELL_PEGA_NOTIFICATION_BRIGHTNESS_DOWN    =3D 0x04,
>>>>>>>  +    DELL_PEGA_NOTIFICATION_RESERVED_1    =3D 0x05,
>>>>>>>  +    DELL_PEGA_NOTIFICATION_RESERVED_2    =3D 0x06,
>>>>>>>  +};
>>>>>>>  +
>>>>>>>  +static int dell_wmi_pega_invoke(struct wmi_device *wdev, enum=20
>>>>>>> dell_pega_method method)
>>>>>>>  +{
>>>>>>>  +    struct wmi_buffer input =3D { };
>>>>>>>  +    struct wmi_buffer output;
>>>>>>>  +    int ret;
>>>>>>>  +
>>>>>>>  +    ret =3D wmidev_invoke_method(wdev, 0x0, method, &input,=20
>>>>>>> &output, sizeof(__le32));
>>>>>>>  +    if (ret < 0)
>>>>>>>  +        return ret;
>>>>>>>  +
>>>>>>>  +    __le32 *result __free(kfree) =3D output.data;
>>>>>>>  +    /* The return value should always be equal to the WMI=20
>>>>>>> method ID */
>>>>>>>  +    if (le32_to_cpu(*result) !=3D method)
>>>>>>  Include for le32_to_cpu()
>>>>>  What would be the correct include for this?
>>>>>=20
>>>>>>>  +        return -EIO;
>>>>>>>  +
>>>>>>>  +    return 0;
>>>>>>>  +}
>>>>>>>  +
>>>>>>>  +static int dell_wmi_pega_probe(struct wmi_device *wdev, const=20
>>>>>>> void *context)
>>>>>>>  +{
>>>>>>>  +    int ret;
>>>>>>>  +
>>>>>>>  +    ret =3D dell_wmi_pega_invoke(wdev,=20
>>>>>>> DELL_PEGA_NOTIFICATION_STARTUP);
>>>>>>>  +    if (ret < 0)
>>>>>>>  +        dev_err(&wdev->dev,
>>>>>>>  +            "Failed to notify platform of startup, some=20
>>>>>>> hotkeys might not work\n");
>>>>>>  braces for multiline constructs.
>>>>>>>  +
>>>>>>>  +    return ret;
>>>>>>>  +}
>>>>>>>  +
>>>>>>>  +static void dell_wmi_pega_shutdown(struct wmi_device *wdev)
>>>>>>>  +{
>>>>>>>  +    int ret;
>>>>>>>  +
>>>>>>>  +    ret =3D dell_wmi_pega_invoke(wdev,=20
>>>>>>> DELL_PEGA_NOTIFICATION_STOP);
>>>>>>>  +    if (ret < 0)
>>>>>>>  +        dev_warn(&wdev->dev, "Failed to notify platform of=20
>>>>>>> shutdown\n");
>>>>>>>  +}
>>>>>>>  +
>>>>>>>  +static const struct wmi_device_id dell_wmi_pega_id_table[] =3D {
>>>>>>>  +    { PEGA_GUID, NULL },
>>>>>>>  +    { }
>>>>>>>  +};
>>>>>>>  +MODULE_DEVICE_TABLE(wmi, dell_wmi_pega_id_table);
>>>>>>>  +
>>>>>>>  +static struct wmi_driver dell_wmi_pega_driver =3D {
>>>>>>>  +    .driver =3D {
>>>>>>>  +        .name =3D "dell-wmi-pega",
>>>>>>>  +        .probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
>>>>>>>  +    },
>>>>>>>  +    .id_table =3D dell_wmi_pega_id_table,
>>>>>>>  +    .probe =3D dell_wmi_pega_probe,
>>>>>>>  +    .remove =3D dell_wmi_pega_shutdown,
>>>>>>>  +    .shutdown =3D dell_wmi_pega_shutdown,
>>>>>>>  +    .no_singleton =3D true,
>>>>>>>  +};
>>>>>>>  +module_wmi_driver(dell_wmi_pega_driver);
>>>>>>>  +
>>>>>>>  +MODULE_AUTHOR("Armin Wolf <W_Armin@gmx.de>");
>>>>>>>  +MODULE_DESCRIPTION("Dell All-In-One series platform=20
>>>>>>> integration");
>>>>>>>  +MODULE_LICENSE("GPL");
>>>>>>  Just the mandatory nitpicking :-), seems fine otherwise.
>>>>>  Thanks,
>>>>>=20
>>>>>  i will wait with sending a v2 until Teodora has tested the=20
>>>>> second patch.
>>>>>=20
>>>>>  Thanks,
>>>>>  Armin Wolf


