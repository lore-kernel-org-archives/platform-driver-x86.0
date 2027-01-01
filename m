Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798810510;
	b=PMY3lfp/VyGCq4tRT26rgeu6QURfl8XRqD2WAuFbN1EiVHz8lO0vU7kyE0ADjoVwWo0K
	 d5iEtA1RW428CDGVWkaHXv9v+Njlh+2frSwPCgd+S2VAqzVt+65Go8xSC6D0X6t+xWqcY
	 3fTwKCgJMSmG89NDpC3UhitvxJgHR9F45zduTEv/QKnOYk67KM9Mja+bLJAcVWVD7Lu0f
	 HRjiaLR8d0ggMYA3WPtD9J323WffZ/jZFEVQRc6fMmYXwO63q39ypCik3sm3L7LZoaovt
	 Erl090LAfj9VDNj6P3ouO5X6XvKad5ocfShRwYzQcN5+oHsulWX8EoXd8h1Yf4bDMSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l/CmkmYGWNesLZih507KVNoZ2BzUUNprj4B4z2ZiFPU=;
	b=G2YTAZDKdklpSSdLTTy89zcpAF+67f1h1edPLtXjLTkrApR+xEKCtrMd2vdbGmkuHraJ
	 WHXFp7puC7mDzWwjR1Ox+Mx4m1Jhp+mXIaxpWYFPU0QSrWZXTNZG626zjlyNj4JWOWG9u
	 UDxaaACbtrIeY4pUHdipWBkRA6PteoLdYbQSTsQZvgAjw3f1ZmjCT30teZcpIKh6pNcMd
	 YWA9NQqAgIzP0sUX0/s4n4DYqwaJt5d/2C4nmZtdKR6dn7RDjVG8oARrr46QxlWzoP/aJ
	 7J8CcI8UTca3qvzteGRyk3/m69QKTbKVmiMeGQOah06v7mTzopn33v0cuZCZ8GGrvig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZTh9/Xr7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5592606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 13:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5592606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTh9/Xr7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so953620a12.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 05:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798810508; cv=none;
        d=google.com; s=arc-20260327;
        b=f1XK3gTkoH6ugDznBg0LWXaxBETFlXt8z1ihrddv70IIaDWU+A3d9Gsqnj7c/aPiCk
         Ux1LDvgVyDM5yTbjhF1rhNMd+ppO33g5jja3NssCU72JHMmejhbBIx5qKzMJTL/bzXJM
         D/QW0QrWO6j4OC/hlhO5RlfU9ccfomTN5+i9YFL1rUryBiKZwO/ijcyI+GK4nzOi/9Mo
         cmUcOd+IV7tur75ZR4AaN4sosCRqoBADiP/s+LIahnNfvAXAt1QOk/LYBDgS6wDCnEpA
         Y6WNbBn429cx88OkyoyOspOYKcPI1Zyw+1VPvt2SAnAlKPrqKueHleJAoGHWg4xzNBDS
         k/vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l/CmkmYGWNesLZih507KVNoZ2BzUUNprj4B4z2ZiFPU=;
        fh=98Z20JhcCaMZ5wNQeNRxZejzAsla/gc0Os2VzC6gcFg=;
        b=F2ZaZT+/6TJ1W2yqCSSL7ffVqnXfRdBWxioHfV/axRG6HUgDN/DfEhHJQYE1gNpr6n
         H+5ty/LC9P5p6E8EfbsOH1gm0VIY6b7m8Gj0PHcQqyFPz3E0iwQ34MlccVD+YBl/kwk0
         FyDI9WBAig2HyYXk1cHACPaZQ++G7LWm2eey8BNf3sYN2SpA2BhNpKzVFFYViJAzzjuy
         W5uJ6A6/aDE1FU/7UC7+ku7CEcQh+Wd1kLC1uAZu1yOsKLiCJzSwqJk0g/CcCx59J8Pk
         6QSCq3jb/uHlPylMTtg89wk9GIE2pAuBuGmkMIxzeXOt3/yjeQ0khwtiGDYTNAKo8fYX
         32yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810508; x=1799415308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/CmkmYGWNesLZih507KVNoZ2BzUUNprj4B4z2ZiFPU=;
        b=ZTh9/Xr7vH+F7VZJJV8vLYJu6ocsVkwxqYHxwbySHkCmqihUcLd3bIYz6NK8sPAlJi
         ZF3w2SjtdFo3dQ/I9PpkfL+p8ecgr1hcLJcMlEry3X2lowZTkSFkkxuDvSX6exbgbLBI
         zb6sa3RI5cfHF657W53ZZvz9fnc5n0HCpuTjJqNTN45J1W9vkEtaqvJrxgrlmQmV39A3
         E/J+saX4JV1Gt7lxt7kXgzqIzKW2FbcIh+RXFsgF/FS+mU8KW+qP/hFavdP8nmUo5NS+
         mwrXl8R7AjENBCqZf0SqloEGl/kfk0TXPOJLszL9hXfmt31jNHCZTCszVBKF7jhWJS5s
         qeKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810508; x=1799415308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/CmkmYGWNesLZih507KVNoZ2BzUUNprj4B4z2ZiFPU=;
        b=Mdd7QzlXXk8ay22j9/U73prax54ndbexxdNO2+lbXfUmovGIuw+1jlbf1+SWVn0wVd
         Q2KFqzw548NmatrxZDBcZ83/me07ckbm4VYcnMeEWuvRflSqNQaGGmpUC3A7FH3pQDfD
         v0GZzeEEi4UrDgPT9AFUNfceCf2vN5McENWdkfNvit79KOQXbic1WBK24f4NMi7RwEVY
         9ftkbVbfRmR2CogqFYH1AkFBmA+8871IhFixUOgPYvRp8iBmCePup0CPfs1ZLEy0wWBg
         MwrYU+8MQ1KdSQtq8+tVbh0kh1jVMWCr9BuCxJ9pcNSG1Nl4vXaSBUIiqNBsDGseVyn1
         5k1g==
X-Forwarded-Encrypted: i=1; AL+hErFRMTxdlhUwOQAhRTCnupaajrHDZIL/Ljs0RLvTw5cQMBbnRS3BWb2wuXi5AiMTdVYpa4p11deGDbv6CWRleHA4ZM+k@vger.kernel.org
X-Gm-Message-State: AB4q+uG335ryKc7KIj0gyExJd/FLxOCL8cmJtNTF7/V6onaVWcR3ACcG
	zqGbQL2Zk1n3lmxdNI8ENUEsgF4VE30VEdh8VvoqzMllSRqCILZzwrjGWeYERIK4sPbLFjszp4X
	bYrP51NyiIvE4S+3kca4Oy2Die8T/6HQ=
X-Gm-Gg: AZFdTZcAO0gIE8Wi8VCH+Go0iIsXKq9PTkIrCO06ifkkqF3KVnmuYicH2CtASEVA9V1
	dPcU+iLOdWhxEypL4yWcNAKLjcujU5ohkKooUyQsLiCRv7nNgBxN9i5PzSDee/PG1SV0uOu49Fn
	F8F6gklIG6ChMVj8igqt5zUZhOrAcjHu9yo4bUaBtNCeplGQVkO9VJbUy0vzhusw0Prc0u64e26
	xv4GDXuRl7bD0iLLNrEUgzuMr5bX4A7K8YNaGUTRvvhukA+E8nWmYiz9JJS3djafrVLnJLdeeVW
	Nf6Biz1PJSB+UqTRCwnWRKF613JfEfJ3uDowgoJJBaUn3hIVaiuYzw5HLZeZ3PT38sEAYLNT9kS
	Y/pq2IZAf2zwZPhIACbglG9FNXouJ3HGZF0u5hIE3UVn1/BdHgbed5oOPaDCSz10wEctg5v2X3F
	i74p3DFTBSw6C9krzNVg==
X-Received: by 2002:a05:6402:3552:b0:6c5:1aad:5b2 with SMTP id
 4fb4d7f45d1cf-6d30083bbe0mr20094157a12.28.1798810507846; Fri, 01 Jan 2027
 05:35:07 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com> <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
In-Reply-To: <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
From: Yauhen Kharuzhy <jekhor@gmail.com>
Date: Fri, 1 Jan 2027 15:34:56 +0200
X-Gm-Features: Aa3M54oSDSAXlKtpI8wMjAuA7KYoJlqL221P66K3rmG_QUB4ytoBUHwhnNtPkG0
Message-ID: <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, rafael@kernel.org, 
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, 
	andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com, 
	dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I still didn't dig too deeply into recent YB-related patch waterfall ;)
but I also cannot understand why just registering drv2604l nodes and proper=
ties
like this was done in
https://lore.kernel.org/all/20260611-x86-tablets-yogabook-v3-1-de407672e4df=
@gmail.com/
is not enough... This approach simply worked for me and looks clear.

=D1=87=D1=82, 31 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 15:55, Mau=
rizio Casciano <mauriziocasciano7@gmail.com>:
>
> Hi Hans,
>
> Thanks. I dropped the DMI change, set .gpiochip_type to
> X86_GPIOCHIP_CHERRYVIEW and added both motors to the existing X91
> I2C client array. I tested this with the reviewed supplier fix and
> your ACPI patch. Both motors and the fuel gauge worked on the X91L
> after suspend and resume.
>
> I also saw two failures in KVM with mock providers:
>
> - If I2C4 is absent at probe, registering the second motor fails and
>   the common cleanup removes the gauge on I2C1. With the original
>   board driver on the same kernel the gauge stays registered.
> - If a GPIO provider binds after board setup, both motors initially
>   work. After unloading x86_android_tablets, the corresponding node
>   remains registered and the first reload fails with -EEXIST.
>
> I haven't seen either failure during normal startup on the tablet.
> Would you prefer to keep the board patch as described and investigate
> the reload issue separately? Is late I2C4 registration a configuration
> we should support on this board?
>
> With Best Regards,
> Maurizio Casciano
>
>
> On Thu, 31 Dec 2026 14:15:53 +0100, Hans de Goede <hansg@kernel.org> wrot=
e:
> > Hi Maurizio,
> >
> > On 30-Dec-26 00:17, Maurizio Casciano wrote:
> > > Describe the two DRV2604L controllers under the Halo keyboard as
> > > I2C clients with their enable GPIOs, LRA calibration mode and rated
> > > voltage. This supplies the missing properties before drv260x probes.
> > >
> > > Match the X91F and X91L product names exactly as in the ACPI quirk
> > > to avoid claiming addresses still owned by firmware on other models.
> > >
> > > Register each actuator and its GPIO supplier in the board init hook.
> > > Requiring every Cherryview controller or both I2C adapters would
> > > prevent the fuel gauge on I2C1 from registering if one were missing.
> > > Check the firmware UID because ACPI instance numbers can shift.
> > > Serialize motor registration and removal with the DesignWare
> > > controller driver. Take its device lock before looking up the
> > > adapter or client so controller unbind cannot remove the same
> > > client concurrently.
> > >
> > > Yauhen Kharuzhy previously described the actuator wiring and client
> > > names for the Yoga Book. Use the 1800 mV setting tested on the X91L
> > > and leave the overdrive clamp at the driver default.
> > >
> > > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > > Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de=
407672e4df@gmail.com/
> > > Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@=
kernel.org/
> > > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> >
> > Thank you for your patch.
> >
> > I do not understand why you are making things so complicated here:
> >
> > 1. The DMI change is totally unnecessary please drop it.
> >
> > 2. The x86-android-tablets core code will automatically register
> >    the cherryview_gpiochip_nodes if you add:
> >       .gpiochip_type =3D X86_GPIOCHIP_CHERRYVIEW
> >    to lenovo_yogabook_x91_info {}
> >
> > 3. Instead of manually registering the i2c-clients for the haptics,
> >    they should just be added to lenovo_yogabook_x91_i2c_clients
> >
> > Regards,
> >
> > Hans
> >
> >
> >
> >
> > > ---
> > > I asked OpenAI Codex to simplify the board changes following review,
> > > verify firmware assumptions and test in KVM and on an X91L. It
> > > helped write the code, tests and descriptions and analyze traces.
> > >
> > >  .../platform/x86/x86-android-tablets/core.c   |   8 +-
> > >  .../platform/x86/x86-android-tablets/dmi.c    |  12 +-
> > >  .../platform/x86/x86-android-tablets/lenovo.c | 142 ++++++++++++++++=
++
> > >  .../x86-android-tablets/x86-android-tablets.h |   2 +
> > >  4 files changed, 157 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/driver=
s/platform/x86/x86-android-tablets/core.c
> > > index 54b75bdc60ff5..600a1b340d44b 100644
> > > --- a/drivers/platform/x86/x86-android-tablets/core.c
> > > +++ b/drivers/platform/x86/x86-android-tablets/core.c
> > > @@ -389,8 +389,8 @@ static void gpio_secondary_unregister_node_group(=
void *data)
> > >     software_node_unregister_node_group(nodes);
> > >  }
> > >
> > > -static int gpio_secondary_fwnode_init(struct device *parent,
> > > -                                 const struct software_node * const =
*node_group)
> > > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > > +                              const struct software_node * const *no=
de_group)
> > >  {
> > >     const struct software_node *const *swnode;
> > >     struct fwnode_handle *fwnode;
> > > @@ -507,14 +507,14 @@ static __init int x86_android_tablet_probe(stru=
ct platform_device *pdev)
> > >             break;
> > >     }
> > >
> > > -   ret =3D gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_grou=
p);
> > > +   ret =3D x86_gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_=
group);
> > >     if (ret) {
> > >             x86_android_tablet_remove(pdev);
> > >             return ret;
> > >     }
> > >
> > >     if (dev_info->has_crystalcove) {
> > > -           ret =3D gpio_secondary_fwnode_init(&pdev->dev, crystalcov=
e_gpiochip_node_group);
> > > +           ret =3D x86_gpio_secondary_fwnode_init(&pdev->dev, crysta=
lcove_gpiochip_node_group);
> > >             if (ret) {
> > >                     x86_android_tablet_remove(pdev);
> > >                     return ret;
> > > diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers=
/platform/x86/x86-android-tablets/dmi.c
> > > index 2ab53030e5a40..d4c241937f34c 100644
> > > --- a/drivers/platform/x86/x86-android-tablets/dmi.c
> > > +++ b/drivers/platform/x86/x86-android-tablets/dmi.c
> > > @@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_i=
ds[] __initconst =3D {
> > >             .driver_data =3D (void *)&lenovo_yogabook_x90_info,
> > >     },
> > >     {
> > > -           /* Lenovo Yoga Book X91F / X91L */
> > > +           /* Lenovo Yoga Book X91F */
> > >             .matches =3D {
> > > -                   /* Inexact match to match F + L versions */
> > > -                   DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
> > > +                   DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91=
F"),
> > > +           },
> > > +           .driver_data =3D (void *)&lenovo_yogabook_x91_info,
> > > +   },
> > > +   {
> > > +           /* Lenovo Yoga Book X91L */
> > > +           .matches =3D {
> > > +                   DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91=
L"),
> > >             },
> > >             .driver_data =3D (void *)&lenovo_yogabook_x91_info,
> > >     },
> > > diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/driv=
ers/platform/x86/x86-android-tablets/lenovo.c
> > > index e45188094f030..3dfa6307d196d 100644
> > > --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> > > +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> > > @@ -10,9 +10,11 @@
> > >
> > >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> > >
> > > +#include <linux/acpi.h>
> > >  #include <linux/efi.h>
> > >  #include <linux/gpio/machine.h>
> > >  #include <linux/gpio/property.h>
> > > +#include <linux/i2c.h>
> > >  #include <linux/input-event-codes.h>
> > >  #include <linux/mfd/arizona/pdata.h>
> > >  #include <linux/mfd/arizona/registers.h>
> > > @@ -26,6 +28,8 @@
> > >  #include <linux/rmi.h>
> > >  #include <linux/spi/spi.h>
> > >
> > > +#include <dt-bindings/input/ti-drv260x.h>
> > > +
> > >  #include "shared-psy-info.h"
> > >  #include "x86-android-tablets.h"
> > >
> > > @@ -107,6 +111,30 @@ static const struct software_node lenovo_yb1_x90=
_hideep_ts_node =3D {
> > >     .properties =3D lenovo_yb1_x90_hideep_ts_props,
> > >  };
> > >
> > > +static const struct property_entry lenovo_yb1_right_vibrator_props[]=
 =3D {
> > > +   PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > > +   PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > > +   PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > > +   PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0]=
, 79, GPIO_ACTIVE_HIGH),
> > > +   { }
> > > +};
> > > +
> > > +static const struct software_node lenovo_yb1_right_vibrator_node =3D=
 {
> > > +   .properties =3D lenovo_yb1_right_vibrator_props,
> > > +};
> > > +
> > > +static const struct property_entry lenovo_yb1_left_vibrator_props[] =
=3D {
> > > +   PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > > +   PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > > +   PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > > +   PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1]=
, 47, GPIO_ACTIVE_HIGH),
> > > +   { }
> > > +};
> > > +
> > > +static const struct software_node lenovo_yb1_left_vibrator_node =3D =
{
> > > +   .properties =3D lenovo_yb1_left_vibrator_props,
> > > +};
> > > +
> > >  static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[]=
 __initconst =3D {
> > >     {
> > >             /* BQ27542 fuel-gauge */
> > > @@ -276,9 +304,123 @@ static const struct x86_i2c_client_info lenovo_=
yogabook_x91_i2c_clients[] __init
> > >     },
> > >  };
> > >
> > > +/* Keep each motor independent of the other GPIO controllers. */
> > > +static const struct software_node * const lenovo_yb1_vibrator_gpios[=
][2] =3D {
> > > +   { &cherryview_gpiochip_nodes[0], NULL },
> > > +   { &cherryview_gpiochip_nodes[1], NULL },
> > > +};
> > > +
> > > +static const struct x86_i2c_client_info lenovo_yb1_vibrators[] =3D {
> > > +   {
> > > +           .board_info =3D {
> > > +                   .type =3D "drv2604l",
> > > +                   .addr =3D 0x5a,
> > > +                   .dev_name =3D "drv2604l.0",
> > > +                   .swnode =3D &lenovo_yb1_right_vibrator_node,
> > > +           },
> > > +           .adapter_path =3D "\\_SB_.PCI0.I2C1",
> > > +   }, {
> > > +           .board_info =3D {
> > > +                   .type =3D "drv2604l",
> > > +                   .addr =3D 0x5a,
> > > +                   .dev_name =3D "drv2604l.1",
> > > +                   .swnode =3D &lenovo_yb1_left_vibrator_node,
> > > +           },
> > > +           .adapter_path =3D "\\_SB_.PCI0.I2C4",
> > > +   },
> > > +};
> > > +
> > > +static struct device *lenovo_yb1_controllers[ARRAY_SIZE(lenovo_yb1_v=
ibrators)];
> > > +
> > > +/* A missing actuator adapter must not roll back the fuel gauge on I=
2C1. */
> > > +static int __init lenovo_yb1_x91_init(struct device *dev)
> > > +{
> > > +   const struct x86_i2c_client_info *info;
> > > +   struct i2c_adapter *adap;
> > > +   struct i2c_client *client;
> > > +   acpi_handle handle;
> > > +   int i, ret;
> > > +
> > > +   for (i =3D 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > > +           info =3D &lenovo_yb1_vibrators[i];
> > > +           if (ACPI_FAILURE(acpi_get_handle(NULL, info->adapter_path=
, &handle)))
> > > +                   continue;
> > > +
> > > +           /* A missing controller can shift the INT33FF instance nu=
mbers. */
> > > +           struct device *gpio __free(put_device) =3D
> > > +                   acpi_bus_find_device_by_name(lenovo_yb1_vibrator_=
gpios[i][0]->name);
> > > +           if (!gpio || !acpi_dev_uid_match(to_acpi_device(gpio), i =
+ 1))
> > > +                   continue;
> > > +
> > > +           ret =3D x86_gpio_secondary_fwnode_init(dev, lenovo_yb1_vi=
brator_gpios[i]);
> > > +           if (ret) {
> > > +                   dev_warn(dev, "No enable GPIO for %s: %d\n",
> > > +                            info->board_info.dev_name, ret);
> > > +                   continue;
> > > +           }
> > > +
> > > +           struct device *controller __free(put_device) =3D
> > > +                   bus_find_device(&platform_bus_type, NULL, handle,=
 device_match_acpi_handle);
> > > +           if (!controller)
> > > +                   continue;
> > > +
> > > +           /* Controller removal waits for outstanding adapter refer=
ences. */
> > > +           guard(device)(controller);
> > > +           adap =3D i2c_acpi_find_adapter_by_handle(handle);
> > > +           if (!adap) {
> > > +                   dev_warn(dev, "No adapter for %s\n", info->board_=
info.dev_name);
> > > +                   continue;
> > > +           }
> > > +
> > > +           if (adap->dev.parent !=3D controller) {
> > > +                   put_device(&adap->dev);
> > > +                   continue;
> > > +           }
> > > +
> > > +           client =3D i2c_new_client_device(adap, &info->board_info)=
;
> > > +           put_device(&adap->dev);
> > > +           if (IS_ERR(client)) {
> > > +                   dev_warn(dev, "Failed to register %s: %pe\n",
> > > +                            info->board_info.dev_name, client);
> > > +                   continue;
> > > +           }
> > > +
> > > +           lenovo_yb1_controllers[i] =3D no_free_ptr(controller);
> > > +   }
> > > +
> > > +   return 0;
> > > +}
> > > +
> > > +static void lenovo_yb1_x91_exit(void)
> > > +{
> > > +   const struct software_node *node;
> > > +   struct i2c_client *client;
> > > +   int i;
> > > +
> > > +   for (i =3D 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > > +           struct device *controller __free(put_device) =3D lenovo_y=
b1_controllers[i];
> > > +
> > > +           if (!controller)
> > > +                   continue;
> > > +
> > > +           lenovo_yb1_controllers[i] =3D NULL;
> > > +
> > > +           /* The controller may already have unregistered its clien=
ts. */
> > > +           guard(device)(controller);
> > > +           node =3D lenovo_yb1_vibrators[i].board_info.swnode;
> > > +           client =3D i2c_find_device_by_fwnode(software_node_fwnode=
(node));
> > > +           if (client) {
> > > +                   i2c_unregister_device(client);
> > > +                   put_device(&client->dev);
> > > +           }
> > > +   }
> > > +}
> > > +
> > >  const struct x86_dev_info lenovo_yogabook_x91_info __initconst =3D {
> > >     .i2c_client_info =3D lenovo_yogabook_x91_i2c_clients,
> > >     .i2c_client_count =3D ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients)=
,
> > > +   .init =3D lenovo_yb1_x91_init,
> > > +   .exit =3D lenovo_yb1_x91_exit,
> > >  };
> > >
> > >  /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everythi=
ng hardcoded */
> > > diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tab=
lets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > > index 6e6534f8fa6cb..3e8143a321955 100644
> > > --- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > > +++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > > @@ -104,6 +104,8 @@ int x86_android_tablet_get_gpiod(const char *chip=
, int pin, const char *con_id,
> > >                              bool active_low, enum gpiod_flags dflags=
,
> > >                              struct gpio_desc **desc);
> > >  int x86_acpi_irq_helper_get(const struct x86_acpi_irq_data *data);
> > > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > > +                              const struct software_node * const *no=
de_group);
> > >
> > >  /* Software nodes representing GPIO chips used by various tablets */
> > >  extern const struct software_node baytrail_gpiochip_nodes[];



--=20
Yauhen Kharuzhy
