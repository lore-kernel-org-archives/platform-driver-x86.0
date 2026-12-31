Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798725342;
	b=eLYiz+dWZ0QyFx7TmTHQ/E3o3UAkAY1f1E9YyMhz15+EhBHnTxZcCx9189gKKHZ/dhyi
	 TNEyN58qgAjBAQdsz7AxdnmUeKWQiQQMCOFlxe8vul7hq6YAd3MqvtirW0FK5/+H7X7rO
	 eBanbB9JWPi17DMqjk1gFOioQKcmjTuRyO2OY41MpY8vrL2bmsASir0+TQto5/wsBSeLQ
	 hYawlNzUh8Zw1KWlqo8rGEo2Er3prREzLCy27qlY+bpkydHc3SMOcfYz4KJgsfaO0BZXR
	 7cJFhM4UaC3O2KpqOlVrci89sDeMMssoQO+XnHLJswgt9cKI9h52XyIm4OM5NJz08AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
	b=F9Wj+/EMzVxyW59GB6qNO6y5mXNf5Hzdy8zKwm/Z9cNm9CGQp/W/ARs7jLR2m++jDA8a
	 Nzc+TAzaGS52Tax/F8z4WbbGTLEENgVNHUXsDuW8rAPumlsRq24nFbGUM5EiMg+If0oHo
	 dSislhhndaDTkQHxoRxxQ52xIHuo0N55vQ2uVaP+JwbHZCMQ+EVFbOE8fj6wWgF8OawLK
	 3mXu15DvLvWzyr6t3A0L5wmuZ79TSwhAQ5xOXgGNNEt4LZVKrA7Emhjs7SWsm+kBACTem
	 HYUaubMZ6lIb6gO85zWbSvOfVt4kRrOyO7MRW12BjlDYojRbb4uDSzQPCTpFeFZPMhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlT1XX5B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B795F606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 13:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B795F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlT1XX5B
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so3843706241.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 05:55:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798725340; cv=none;
        d=google.com; s=arc-20260327;
        b=P5T+W7teQ/ZDk1R7eIJqjuh6pFv58SjZex5w+2JjTNzs36kvTMlum/Pik3gAQ6U5jb
         32zrq3+N26URjCdde8NtB3aYCJBCM1518lwVWDHFv0ypIk2I9/S58Yb8fCnwsJckRJOs
         BFTm/XZaRwCsJiH768YCHcJFwjUYEL3X/dpsrVlyJqGWi2deTuBGMSg9NLSarXrmUgdZ
         /KJdM1gB23slZHSIIVRgJ1ERWczTUp+Ze371ZR2JlQct0cmCgCilwa6B+H7nUxwfFqCn
         mNjPOUu9/r69sSj+qSedLzkl+jI/q04MJ4t4QEZH6JzHW0qT9Vjgxsod+UqFFuOALoiO
         z9Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        fh=V9c1GwG22gfcghpGfAKYEquqBjfMm90Il6FnT8Mg9HU=;
        b=pFQbU25+CUX+QNWC4KL9G8tezxQXkKgreIHAH0QXMuYU3Af2A4kHiOuvyZD468yDf2
         J/nnUs20/zuNIGQk2tBH5aBwKfOIJzWMXHNCo7dRPitEfkSgMHST19H9SIa/lJqr547W
         /Izq5Oy6Qe3XAjO3h26z4Loyrj51FjG8vRW2yPffojobAezZ9302kQagEcopi+U+umlW
         MS78QnAikJWJd/zx6LTHlNil+5C2sh7w6nXfG5rgSy6ESphmDkjTfkc1K5TxBKF8XMBH
         46tQ90444bA0S7OYhSjGiCzHX73fyJYp6/o7u3p6YbrGBsT4zdxjsyyASxUAF7De/rdk
         DE+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725340; x=1799330140; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        b=rlT1XX5BVTE0yB0FjYlbeGd3jLw3Qf65WahqB5Q4o7jVLtKEKPmjL9WU5qk/7FJ1m2
         ynfWvud1mA1wZE4vy3Sng4wVcU5nfDvzNDXJwmdqv7UkcyfhuAtlqedlseEi4VXvmz0d
         JPZ4dselLogmBaRsOTxS2MYSGysVElKA4JyBqXnokpaVFe/1jXhVx77lF2Bj/bZ02msU
         tR3Hfley8EjEEHMOl66HwmD/W9MaFYFT8f7dMbT1iUw/mEg7yPSPARJpxJpZSNh03S1L
         CrcgA9HYUpdTeLdnKEuFgUDVWnafPoh8EtpQkBXB+jf7uGg3+yOPFnNITqmIbki/NScC
         uESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725340; x=1799330140;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        b=Sd2hs2XEtGuZNJAKyZjGGE2zss0irQqGPX57xmTOVhbB3IUDhlKLoDyAqSot4fqecm
         wr7TUFSRidqKzvZ38egZvarcpHpa4nqP/07PkrzsV/PZ38tB97rlzAnyPqszbmJto9jK
         lq5kWB7mt4Fnjupia2ANC8tnodQY7PmyQ+/WfDmjaf3ZOaJPpNQj2v3Z6QyR2k7U+s47
         97nRXLPJk9km1y+QLERjeiVGc0rqJmnQ/PlsM5E91AivvtJzwLK5HjPI7oYfuvQ8mgcm
         ngT5f5kej4O9xhkRCWzwzafm7R8VYGotui+MS9b8EhZPcKav1iqNPZVX9PEiu/3aN1Gx
         z4pg==
X-Forwarded-Encrypted: i=1; AL+hErGkrcx6MIVEVhsvXcDgkste54K89pTiNDw4t/sWl310UxQKA4Q/lHuM93N72kVNMpghIF+ukbcfT7874UpmLu7Qr7K8@vger.kernel.org
X-Gm-Message-State: AB4q+uGfoArxkuDaxCaxPPIV2SH0YTVcd4rFhy8a9gsheHjWb8Pt1xIg
	5kt7QbfsI255Zs68iXFXPIGK2xy9Hnh4k6YmsUlEnVzm9knnVhBDn1CSYH1JtUlQr3JE28a54oL
	MdoWRCnSGJgww4GiFhdrY7dQOv8uMbys=
X-Gm-Gg: AZFdTZdijzHguKZ1BoqDSW3hslJNN6x0crAVZNePayISFFBVpT+LHhV4O/TuJlFpGkS
	EUmaByVjtiECt2kzqS8HKirD3FLW4PtjLPANILTAnlHOUT8mBJqquO8GIZw5YNDErTVZhEBkLAc
	kPKLNUnHljHGMMrD53nLbAraFek4a3Tz6H9Z/QfB+3L9F7bCBiviVt1NjN9VbvB+1DG1omLT9Ki
	249GjMLXVTJuSLfAfoKrdLwH0hYSrPoooTi1ZzjGeRz3I/zo37iJbkS7BE2JkTRiSPiwbKDyg0S
	59/zaYKrS0sdNp+tSkBEe5Q2XJfhtzL/axnHdlIqRIRCcl8CcfGVs88cSULpIA6makUYvF2yPuy
	QD3rF7yrABlhvn2cn+Iddb9u0ZIM/JETvir7btJGRe391p9+2fAjWYQovXyhCoHCFzrecJHjAcx
	2dWuX4lMZULBpMBOrQEy6u6lxCoBNIonClx4kl
X-Received: by 2002:a05:6102:5126:b0:7cc:2cef:b330 with SMTP id
 ada2fe7eead31-7ddc003876amr10283430137.12.1798725340449; Thu, 31 Dec 2026
 05:55:40 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 31 Dec 2026 05:55:39 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com> <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Thu, 31 Dec 2026 05:55:39 -0800
X-Gm-Features: Aa3M54qj3EYcw_mtBTziQNb16EZ_T2s6VYT3DBw7Akiac5Lg2twq9qaWhxfLQSo
Message-ID: <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
To: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com, 
	andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com, 
	dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thanks. I dropped the DMI change, set .gpiochip_type to
X86_GPIOCHIP_CHERRYVIEW and added both motors to the existing X91
I2C client array. I tested this with the reviewed supplier fix and
your ACPI patch. Both motors and the fuel gauge worked on the X91L
after suspend and resume.

I also saw two failures in KVM with mock providers:

- If I2C4 is absent at probe, registering the second motor fails and
  the common cleanup removes the gauge on I2C1. With the original
  board driver on the same kernel the gauge stays registered.
- If a GPIO provider binds after board setup, both motors initially
  work. After unloading x86_android_tablets, the corresponding node
  remains registered and the first reload fails with -EEXIST.

I haven't seen either failure during normal startup on the tablet.
Would you prefer to keep the board patch as described and investigate
the reload issue separately? Is late I2C4 registration a configuration
we should support on this board?

With Best Regards,
Maurizio Casciano


On Thu, 31 Dec 2026 14:15:53 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi Maurizio,
>
> On 30-Dec-26 00:17, Maurizio Casciano wrote:
> > Describe the two DRV2604L controllers under the Halo keyboard as
> > I2C clients with their enable GPIOs, LRA calibration mode and rated
> > voltage. This supplies the missing properties before drv260x probes.
> >
> > Match the X91F and X91L product names exactly as in the ACPI quirk
> > to avoid claiming addresses still owned by firmware on other models.
> >
> > Register each actuator and its GPIO supplier in the board init hook.
> > Requiring every Cherryview controller or both I2C adapters would
> > prevent the fuel gauge on I2C1 from registering if one were missing.
> > Check the firmware UID because ACPI instance numbers can shift.
> > Serialize motor registration and removal with the DesignWare
> > controller driver. Take its device lock before looking up the
> > adapter or client so controller unbind cannot remove the same
> > client concurrently.
> >
> > Yauhen Kharuzhy previously described the actuator wiring and client
> > names for the Yoga Book. Use the 1800 mV setting tested on the X91L
> > and leave the overdrive clamp at the driver default.
> >
> > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> > Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
> > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
>
> Thank you for your patch.
>
> I do not understand why you are making things so complicated here:
>
> 1. The DMI change is totally unnecessary please drop it.
>
> 2. The x86-android-tablets core code will automatically register
>    the cherryview_gpiochip_nodes if you add:
> 	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW
>    to lenovo_yogabook_x91_info {}
>
> 3. Instead of manually registering the i2c-clients for the haptics,
>    they should just be added to lenovo_yogabook_x91_i2c_clients
>
> Regards,
>
> Hans
>
>
>
>
> > ---
> > I asked OpenAI Codex to simplify the board changes following review,
> > verify firmware assumptions and test in KVM and on an X91L. It
> > helped write the code, tests and descriptions and analyze traces.
> >
> >  .../platform/x86/x86-android-tablets/core.c   |   8 +-
> >  .../platform/x86/x86-android-tablets/dmi.c    |  12 +-
> >  .../platform/x86/x86-android-tablets/lenovo.c | 142 ++++++++++++++++++
> >  .../x86-android-tablets/x86-android-tablets.h |   2 +
> >  4 files changed, 157 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> > index 54b75bdc60ff5..600a1b340d44b 100644
> > --- a/drivers/platform/x86/x86-android-tablets/core.c
> > +++ b/drivers/platform/x86/x86-android-tablets/core.c
> > @@ -389,8 +389,8 @@ static void gpio_secondary_unregister_node_group(void *data)
> >  	software_node_unregister_node_group(nodes);
> >  }
> >
> > -static int gpio_secondary_fwnode_init(struct device *parent,
> > -				      const struct software_node * const *node_group)
> > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > +				   const struct software_node * const *node_group)
> >  {
> >  	const struct software_node *const *swnode;
> >  	struct fwnode_handle *fwnode;
> > @@ -507,14 +507,14 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
> >  		break;
> >  	}
> >
> > -	ret = gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
> > +	ret = x86_gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
> >  	if (ret) {
> >  		x86_android_tablet_remove(pdev);
> >  		return ret;
> >  	}
> >
> >  	if (dev_info->has_crystalcove) {
> > -		ret = gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
> > +		ret = x86_gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
> >  		if (ret) {
> >  			x86_android_tablet_remove(pdev);
> >  			return ret;
> > diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers/platform/x86/x86-android-tablets/dmi.c
> > index 2ab53030e5a40..d4c241937f34c 100644
> > --- a/drivers/platform/x86/x86-android-tablets/dmi.c
> > +++ b/drivers/platform/x86/x86-android-tablets/dmi.c
> > @@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_ids[] __initconst = {
> >  		.driver_data = (void *)&lenovo_yogabook_x90_info,
> >  	},
> >  	{
> > -		/* Lenovo Yoga Book X91F / X91L */
> > +		/* Lenovo Yoga Book X91F */
> >  		.matches = {
> > -			/* Inexact match to match F + L versions */
> > -			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
> > +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"),
> > +		},
> > +		.driver_data = (void *)&lenovo_yogabook_x91_info,
> > +	},
> > +	{
> > +		/* Lenovo Yoga Book X91L */
> > +		.matches = {
> > +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91L"),
> >  		},
> >  		.driver_data = (void *)&lenovo_yogabook_x91_info,
> >  	},
> > diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
> > index e45188094f030..3dfa6307d196d 100644
> > --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> > +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> > @@ -10,9 +10,11 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/acpi.h>
> >  #include <linux/efi.h>
> >  #include <linux/gpio/machine.h>
> >  #include <linux/gpio/property.h>
> > +#include <linux/i2c.h>
> >  #include <linux/input-event-codes.h>
> >  #include <linux/mfd/arizona/pdata.h>
> >  #include <linux/mfd/arizona/registers.h>
> > @@ -26,6 +28,8 @@
> >  #include <linux/rmi.h>
> >  #include <linux/spi/spi.h>
> >
> > +#include <dt-bindings/input/ti-drv260x.h>
> > +
> >  #include "shared-psy-info.h"
> >  #include "x86-android-tablets.h"
> >
> > @@ -107,6 +111,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
> >  	.properties = lenovo_yb1_x90_hideep_ts_props,
> >  };
> >
> > +static const struct property_entry lenovo_yb1_right_vibrator_props[] = {
> > +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79, GPIO_ACTIVE_HIGH),
> > +	{ }
> > +};
> > +
> > +static const struct software_node lenovo_yb1_right_vibrator_node = {
> > +	.properties = lenovo_yb1_right_vibrator_props,
> > +};
> > +
> > +static const struct property_entry lenovo_yb1_left_vibrator_props[] = {
> > +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47, GPIO_ACTIVE_HIGH),
> > +	{ }
> > +};
> > +
> > +static const struct software_node lenovo_yb1_left_vibrator_node = {
> > +	.properties = lenovo_yb1_left_vibrator_props,
> > +};
> > +
> >  static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
> >  	{
> >  		/* BQ27542 fuel-gauge */
> > @@ -276,9 +304,123 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
> >  	},
> >  };
> >
> > +/* Keep each motor independent of the other GPIO controllers. */
> > +static const struct software_node * const lenovo_yb1_vibrator_gpios[][2] = {
> > +	{ &cherryview_gpiochip_nodes[0], NULL },
> > +	{ &cherryview_gpiochip_nodes[1], NULL },
> > +};
> > +
> > +static const struct x86_i2c_client_info lenovo_yb1_vibrators[] = {
> > +	{
> > +		.board_info = {
> > +			.type = "drv2604l",
> > +			.addr = 0x5a,
> > +			.dev_name = "drv2604l.0",
> > +			.swnode = &lenovo_yb1_right_vibrator_node,
> > +		},
> > +		.adapter_path = "\\_SB_.PCI0.I2C1",
> > +	}, {
> > +		.board_info = {
> > +			.type = "drv2604l",
> > +			.addr = 0x5a,
> > +			.dev_name = "drv2604l.1",
> > +			.swnode = &lenovo_yb1_left_vibrator_node,
> > +		},
> > +		.adapter_path = "\\_SB_.PCI0.I2C4",
> > +	},
> > +};
> > +
> > +static struct device *lenovo_yb1_controllers[ARRAY_SIZE(lenovo_yb1_vibrators)];
> > +
> > +/* A missing actuator adapter must not roll back the fuel gauge on I2C1. */
> > +static int __init lenovo_yb1_x91_init(struct device *dev)
> > +{
> > +	const struct x86_i2c_client_info *info;
> > +	struct i2c_adapter *adap;
> > +	struct i2c_client *client;
> > +	acpi_handle handle;
> > +	int i, ret;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > +		info = &lenovo_yb1_vibrators[i];
> > +		if (ACPI_FAILURE(acpi_get_handle(NULL, info->adapter_path, &handle)))
> > +			continue;
> > +
> > +		/* A missing controller can shift the INT33FF instance numbers. */
> > +		struct device *gpio __free(put_device) =
> > +			acpi_bus_find_device_by_name(lenovo_yb1_vibrator_gpios[i][0]->name);
> > +		if (!gpio || !acpi_dev_uid_match(to_acpi_device(gpio), i + 1))
> > +			continue;
> > +
> > +		ret = x86_gpio_secondary_fwnode_init(dev, lenovo_yb1_vibrator_gpios[i]);
> > +		if (ret) {
> > +			dev_warn(dev, "No enable GPIO for %s: %d\n",
> > +				 info->board_info.dev_name, ret);
> > +			continue;
> > +		}
> > +
> > +		struct device *controller __free(put_device) =
> > +			bus_find_device(&platform_bus_type, NULL, handle, device_match_acpi_handle);
> > +		if (!controller)
> > +			continue;
> > +
> > +		/* Controller removal waits for outstanding adapter references. */
> > +		guard(device)(controller);
> > +		adap = i2c_acpi_find_adapter_by_handle(handle);
> > +		if (!adap) {
> > +			dev_warn(dev, "No adapter for %s\n", info->board_info.dev_name);
> > +			continue;
> > +		}
> > +
> > +		if (adap->dev.parent != controller) {
> > +			put_device(&adap->dev);
> > +			continue;
> > +		}
> > +
> > +		client = i2c_new_client_device(adap, &info->board_info);
> > +		put_device(&adap->dev);
> > +		if (IS_ERR(client)) {
> > +			dev_warn(dev, "Failed to register %s: %pe\n",
> > +				 info->board_info.dev_name, client);
> > +			continue;
> > +		}
> > +
> > +		lenovo_yb1_controllers[i] = no_free_ptr(controller);
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static void lenovo_yb1_x91_exit(void)
> > +{
> > +	const struct software_node *node;
> > +	struct i2c_client *client;
> > +	int i;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > +		struct device *controller __free(put_device) = lenovo_yb1_controllers[i];
> > +
> > +		if (!controller)
> > +			continue;
> > +
> > +		lenovo_yb1_controllers[i] = NULL;
> > +
> > +		/* The controller may already have unregistered its clients. */
> > +		guard(device)(controller);
> > +		node = lenovo_yb1_vibrators[i].board_info.swnode;
> > +		client = i2c_find_device_by_fwnode(software_node_fwnode(node));
> > +		if (client) {
> > +			i2c_unregister_device(client);
> > +			put_device(&client->dev);
> > +		}
> > +	}
> > +}
> > +
> >  const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
> >  	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
> >  	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
> > +	.init = lenovo_yb1_x91_init,
> > +	.exit = lenovo_yb1_x91_exit,
> >  };
> >
> >  /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
> > diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > index 6e6534f8fa6cb..3e8143a321955 100644
> > --- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > +++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > @@ -104,6 +104,8 @@ int x86_android_tablet_get_gpiod(const char *chip, int pin, const char *con_id,
> >  				 bool active_low, enum gpiod_flags dflags,
> >  				 struct gpio_desc **desc);
> >  int x86_acpi_irq_helper_get(const struct x86_acpi_irq_data *data);
> > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > +				   const struct software_node * const *node_group);
> >
> >  /* Software nodes representing GPIO chips used by various tablets */
> >  extern const struct software_node baytrail_gpiochip_nodes[];
