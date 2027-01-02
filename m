Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890321;
	b=hUIc1HZtrpCA9JyQgOhZUIZVSQoELrGITH+22wnN0XL/MfYajwmRf4nq8oRwuSMllyJJ
	 xMKjLC9UHh8+0FqI7Z9eeSz4m54FDN1MoKmbY4Mia4iQLyTRJyLz44VPjiSuAIhPINMEs
	 9pGJ8iWIfZPVXqwhpavP28FfQoTBecPXBPvA7Wxq6s+EaujymwG3gpqqUEKPU8aYX7Dkm
	 uWae0qLdRo56Yg4/opq4Nag6adp57ZHgXATuJpNCscPwt3GQauhkdesy0Q3TapTY8V/lp
	 4rHS0CvLP1afbV8eUbuSu3f8N6LMpnUMCy1DfgOycocTp59DIznUWDO21mjojmKP2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890321;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JXIAm/Gg55ysqJ1ggVst9G4C94teJbiRqNBQkAPHmAA=;
	b=NNtCxVTsEcVE9AD9wGDT+PgcI7p+6d7euehFOlTbPpxCKYXuuZMJBxfWmnlr5tLg0fn5
	 /IMrm7oaNjL1vSkL3ZXcCALV0CNieclbjwp1Dabs2rZeOLKKRxoysBzzXpYMScKF06FTR
	 YzySc5xtkhKt/DJmLcE3pcbFLvRfW/cWyXz2dq87pgdzQqQC0/0LgJTvjY07jl5Zh15fK
	 FfgdKuTYWlTKimEagsOloyrSqpsvdLBuL8GxOtWFIObV4ZQByO8cKSU+rZK1XJy94y5U6
	 1TyQov6KxBuL3rWty0ATWGCQZ6Q57wUUT5Yh4D/91Ob6+T1wK+1hCNyqFn+5MHcijfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=pass smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=StOU8n5a;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SQM83WQq;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D940C606A685
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 11:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D940C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=StOU8n5a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SQM83WQq
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id D05E4EC0086
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 06:45:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sat, 02 Jan 2027 06:45:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vdwaa.nl; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1798890318;
	 x=1798976718; bh=JXIAm/Gg55ysqJ1ggVst9G4C94teJbiRqNBQkAPHmAA=; b=
	StOU8n5aWdcNonUQ2O7hbQ4raGTMiFIlz8NcqvdUVzG7owJX0172dMBWuurwSYG2
	z4SMcx6XtRYokISl4cboCeP54LoRT7tt4LNf05vlKIhCU+XUD1g7Y3/6DQyB6f41
	3PznISjd8wIEA4cQFDEqMirCATFWwjKEo3cwRXVkn0kPpPIgBcscZ4eaAuk9ePbZ
	DPDEtD5WUCFyACLcTB4fbDaGfaId1qG0tWBCKtkbs85zd7+Afa9nMuw9OnpqlJpI
	bKrhMZ8wcHAzErvxExh3L0yKPk/UgJk2VNx1XYWO5j12FG6NQlh9KV2hGLU7iFAY
	hlFCegGG/gzd2inQq7Z+kA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798890318; x=1798976718; bh=J
	XIAm/Gg55ysqJ1ggVst9G4C94teJbiRqNBQkAPHmAA=; b=SQM83WQqQMlWZPKeH
	Phrf263a1X0is76Xz5v4dxJO1ByiXU8JmKv5ochhWwCld0/Ug8t8wjNijuhKl4Ed
	4XnA0OC1xi+qdOD0dO09eAEulatE65scyXcMV8mPFT1N0iyzB8lW4jUajZ19Lrf1
	RG/nPKpZnp8OLKwihPD79C+q7xdtpAzH7DLD5VhaFHY6C8WI9oxk7f6XV7jdKJ9/
	4Vrozzzk2OEEidytS8lYfZP7JpE9o/+zOWvZn88rUpmaqTamySIJx0Hp2rD6RRc/
	28BwC4MglaHImkW9dpHxMZPhB0Kir957azz9bmN+7J2Y+JJAf9bJpP1lIsaIblEP
	ebbmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=vdwaa.nl a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798890318; d=vdwaa.nl;
	mf=PGplbGxlQHZkd2FhLm5sPg==;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:U1Eu0PJseSQLbOB0Ii9OAnKAYeTZv0KUomlkn34pGDTo/bS
	toiaTyHBy4BSx+eeUjt6rnzdTz3zI7zWS5oiivQ8oCxpQf5vKFua70zuVZlW2NUa
	K4eiccNvBK8b57Lg4a9yb48ODZZRmGEXE18LfvWGFsFuFMxKNKhj+V+m1QFNa4oF
	p//wjSnmzkc++GQyd2ikHGCDWrcR99YsPTgsi76cQcjN2eLOHzU2Kzll2eNkngZL
	Rja0FNeIfMjj1jsUoIpgO6gU6EGsuFydZ48oIVira2+rbjzTqefvTg/jhRPlLUE0
	xEXGLadMgKvumE1EBPH2xPNMxzGj8To8VaDDX8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xh8/6OeZma/sX7U0v7Mz+xPEZZczEVWToP9fep0Bje0=:sg1alGRhVJPAj0KzFZaJQxXTnswJ/BPFF7BRKdSdJDI=;
X-ME-Sender: <xms:TuM4a05ff04y55U_kdcrIUA01O5H10o0IXgSXV8_zdEIfsUlRWlJhQ>
    <xme:TuM4a828YwJP26X7tYW3FlcmmxLZtYKaGkgU6waXsyQvCSEs5B-Ahe4yD5GgPfaIy
    NXdDUnTo_XjvQntGZNtHnyVzPHxgb7phvCo14d3JhqyW4C9scMS3s4>
X-ME-Received: <xmr:TuM4a5H8Ne_qMvKa64luHivTmDZeryIQ8Nz65mlPZpEDveR9hsWiQW6sBwxKFu5_cEodAJbvbtq7RPYnSUd5SQCmnlYd>
X-ME-Proxy-Cause: dmFkZTECGT156WkmB1Sfq/MDE8iVq2HdBz7btgKvNrXf+UwuUsyBbsiRQXuqoulWw7wU1X
    ruB29I0zCeFCo1pdd0bAbH6XhAkLF64/ZPJC+HZomJp6pfDaw7SiFAD2j50WBzjC6hs2xT
    OjYnRY7XgSjGkMtWCDGAYecKpB0ScYxHhtI49IjH2QGfnaLLSR9Wiv0lKJsCbyMnjqWCE/
    HO7gU3pM4Yx6LOOuFTXIWciel2smLC6UFf/XGBFML3cuIyYPKkLx6x+RwPyj0TsY+FgJ0n
    4eoZ+Ud6yZRKpFg7Q4XxdBa83JMoE+7V/RFNU8ZmHwXYqIdHPSTPi9aiDqEhjzmdOP2lHH
    RkerSBA36ViOTS12iZbP5cStnYFp3a/WrMj7b1ThJRC9UNR2bdN0Kty9seFDvp006n752R
    hv4qfB+ZHlRBRKH24LQuK06f9isUmFIvdpBdZebA0fHu3JO+NXD71Tx1a5VfOlQELj20Ld
    efUJjoU6KQP5tHXvp0GXxpfTafjXDLSIe+DVbKWe2zo+VnBlM4Lla7ZXzPRyn6XE1dCzDJ
    UdQ1jCbOy/KulB7wHwlXlu5jJh6ZU1/Vr4XYAFW5WIZ0X+4i4T/oPU3NNfhM05cDAWISYl
    bkvmW9hFnaIZyjFgGTnA4kLav32+Dlb2z8tF/Jso5Ksf078w9k3PxQMjRuEQ
X-ME-Proxy: <xmx:TuM4a-RQCFcVODqJHy2SydcT4qOA-MamuKDg1Hc00mlK_m7UyjXalQ>
    <xmx:TuM4a4A-jHLHUySIIPdZv_9_txqxYn6ZIut112mPgaZCRPr6LwwUpg>
    <xmx:TuM4a22JiCX1bmBCm34W6xDvGlnxYNL211gXmFWQeS6kBJ-tkNRrZg>
    <xmx:TuM4a-V6FextACBkIdnX-NsZxVdPYgjTH4akP9mC1J8KweJL-sC6Kg>
    <xmx:TuM4a1ahArP4ScxsF3yPYTOJewKNxIW-ws8AarC_F-FqYPdGQufgUmMd>
Feedback-ID: i2d0446dd:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <platform-driver-x86@vger.kernel.org>; Sat,
 2 Jan 2027 06:45:18 -0500 (EST)
Message-ID: <bdb62612-5d96-4500-9a2d-766623896a92@vdwaa.nl>
Date: Sat, 2 Jan 2027 12:45:16 +0100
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
Subject: Re: [PATCH v3] platform/x86: acer-wmi-battery: Add battery
 calibration and ANV16-71 support
To: platform-driver-x86@vger.kernel.org
References: <20261228104039.47556-1-qapkyy3@gmail.com>
Content-Language: en-US
From: Jelle van der Waa <jelle@vdwaa.nl>
Autocrypt: addr=jelle@vdwaa.nl; keydata=
 xsBNBE6QLAIBCAC3O6LmF+GKvOh7IV00TG+EKAQHAwjESnHGJOW58lKK7eAYn62ZM1uy0+6h
 yCMu5PD7+ND6U1gcgTTHYwNK8AaJt7yY4FRssgdcJk59uJBwROZtllotClJ893CuB6Wgr68b
 07gIRbENYrB8rEoGfpUG//8/ep7sY8PS03jnFb4ll6mPlUE2oQVdYOlXgF4f9qkkIi4SQeE2
 MTuERaOrDuUNDlroJ7Yfx3J/rL5Qjn578/TKCAxg0pns6VIA/P9spRGmLhT4zP+OxZXeSZme
 IxcwFdJJXHr4oGaZvqe1yHlMmKR98rrIfPWhkw2Ls/XIZIxf6prT0XyczbzBnC2y1JyNABEB
 AAHNIkplbGxlIHZhbiBkZXIgV2FhIDxqZWxsZUB2ZHdhYS5ubD7CwHsEEwECACUCGwMGCwkI
 BwMCBhUIAgkKCwQWAgMBAh4BAheABQJUX8WhAhkBAAoJEMBghjN8UHc+mFwH/jjN+Qob4O36
 YiieajRwVLGuYdUDt9Z655oQYU8V4qbWf2tjUtqTYXrxLnaY6xQoYouRz9yFbh9dIKZb67ir
 7AeVgCOtWVesGxAlGH6EY5JBZcsN0v0ScsivqQAv/Mv+4HK+XM57YlyRagD8tkprYskioWHg
 OwQfXAO6nlm4BJHWO9bHJUMgiGs7I190IKQG7iLBnJuGjsOFuy5KTLpnv+w7twmz0H+pkUPe
 jVHfJlJWdN4v1PigpgpjOR6ZepSIggMk7dHsa6GNLUOzi61yYVFe60+EGXhwyJIqSt56a4oR
 jMUcXaOugGr+JwC8Eq7Pg2+aFk+8fbe0oUzZJucHGnDOwE0ETpAsAgEIAK4Usb7B00WRxCZG
 HtM973F7V4OhOKv4kZKduxtu71bVUZsTuzn4h+m8guJ51uY/I2icUrN9gJG5aEzRqPuQi2L7
 KmZUjs3pscZWgUgiT8UZFDR6RuQ4k3CcWobsRCjYZdSblSZ8ccrLJE7xSbwKMXjAh2PEiaQT
 lS6wQbn6mHv4y3H9QVHs7+jXbmfHCxnVcwLqRmpuegSmezDaL5TlSc102voiXinhrWEZUvAB
 KDh6VuJ/60Y6zelCXVsEjRaApz90iXY1nifLhkHM8B2wG7Pum3V3X0Y0QTVD+z3EL1iq5mFu
 epKp//IOeeJN5iwHcRSJGy2s1oOzjRDyPv6v1AUAEQEAAcLAXwQYAQIACQUCTpAsAgIbDAAK
 CRDAYIYzfFB3PvDuB/0dI13hSYHW27c2Rq8BaGbIhXYYETtPD5B25/P1JJ5OQZkPmVq+vSHw
 uzUaDZHy3ZcwE+xFXzlkwXGdWos07JUGo74zV3HfeZxVEPv0HB9ACqQVU/JKjLZNj2SfhgzL
 4F+O4Zgdsf0YaZG09F5PbMvbhoCZLfAaKWz/4fLEfhrDJLhrphUyPDXosn0UxPkDv0iiixn4
 V+bEZ5/wd8dRWi58R/iND+gRGsBREm5SpzdhnsarwoX6YdsQ449379enDNUN7jV4C3Gkon2s
 VwI2ZZbS10cY8rFSAV/CJA2E9daRoz40DI0tgXgLBAVhy7y5HWZJsDZexU0HFKJfkDi7RUPj
In-Reply-To: <20261228104039.47556-1-qapkyy3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 11:40, Mulky Fauzan wrote:
> Expose POWER_SUPPLY_PROP_CALIBRATE on health mode devices whose firmware
> reports calibration support, and document it in sysfs-class-power.

Thanks for the patch, I was planning to continue working on this later 
this year but you beat me to it :)

> Calibration needs a full charge, so Long_Life is turned off when it
> starts and cannot be selected while it is active. External power is
> required.
<snip>

>   		Valid values: 0 - 100 (percent)
>   
> +What:		/sys/class/power_supply/<supply_name>/calibrate
> +Date:		December 2026
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:
> +		Start or cancel a firmware battery calibration cycle. Writing
> +		1 starts calibration and 0 cancels it. Reading returns whether
> +		calibration is active. This describes acer-wmi-battery; other
> +		drivers (e.g. sc27xx_fuel_gauge) interpret this attribute
> +		differently.
> +
> +		On acer-wmi-battery, starting calibration requires external
> +		power and turns off the "Long Life" charge type, which is not
> +		restored automatically. Selecting "Long Life" while calibration
> +		is active fails with EBUSY.
> +
> +		Access: Read, Write
> +
> +		Valid values: 0, 1

This should use POWER_SUPPLY_PROP_CHARGE_BEHAVIOUR instead, and not a 
custom property. HP and Lenovo laptops already use this, CALIBRATE is 
only use in one fuel gage driver.

> +
>   What:		/sys/class/power_supply/<supply_name>/charge_type
>   Date:		July 2009
>   Contact:	linux-pm@vger.kernel.org
> diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
> index ecdd7a347203..fbc2dd5a21b0 100644
> --- a/drivers/platform/x86/acer-wmi-battery.c
> +++ b/drivers/platform/x86/acer-wmi-battery.c
> @@ -1,10 +1,11 @@
>   // SPDX-License-Identifier: GPL-2.0-or-later
>   /*
> - * acer-wmi-battery.c: Acer battery health control driver
> + * acer-wmi-battery.c: Acer battery calibration and health control driver
>    *
>    * This is a driver for the WMI battery health control interface found
>    * on some Acer laptops.  This interface allows to enable/disable a
> - * battery charge limit ("health mode") and exposes the battery temperature.
> + * battery charge limit ("health mode"), exposes the battery temperature and
> + * battery calibration mode.
>    *
>    * Based on acer-wmi-battery https://github.com/frederik-h/acer-wmi-battery/
>    *
> @@ -17,11 +18,13 @@
>   #include <linux/byteorder/generic.h>
>   #include <linux/cleanup.h>
>   #include <linux/compiler_attributes.h>
> +#include <linux/device.h>
>   #include <linux/dmi.h>
>   #include <linux/init.h>
>   #include <linux/kernel.h>
>   #include <linux/limits.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
>   #include <linux/power_supply.h>
>   #include <linux/slab.h>
>   #include <linux/types.h>
> @@ -45,7 +48,7 @@
>   
>   static bool force;
>   module_param_unsafe(force, bool, 0);
> -MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices");
> +MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");

Please revert this, it was intentionally removed.

>   struct get_battery_health_control_status_input {
>   	u8 battery_no;
> @@ -80,6 +83,9 @@ struct acer_wmi_battery_data {
>   	struct acpi_battery_hook hook;
>   	struct wmi_device *wdev;
>   	const struct power_supply_ext *battery_ext;
> +	/* Serializes health and calibration mode changes */
> +	struct mutex lock;
> +	bool calibration_supported;
>   };
>   
>   static bool health_mode __ro_after_init;
> @@ -103,8 +109,8 @@ static int acer_wmi_battery_get_information(struct acer_wmi_battery_data *data,
>   	return 0;
>   }
>   
> -static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
> -						      bool *health_mode)
> +static int acer_wmi_battery_get_health_control(struct acer_wmi_battery_data *data,
> +				    struct get_battery_health_control_status_output *status)
>   {
>   	/*
>   	 * Acer Care Center seems to always call the WMI method
> @@ -129,10 +135,25 @@ static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_da
>   
>   	struct get_battery_health_control_status_output *status_output __free(kfree) = output.data;
>   
> -	if (!(status_output->function_list & HEALTH_MODE))
> +	*status = *status_output;
> +
> +	return 0;
> +}
> +
> +static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
> +						      bool *state, u8 mode)
> +{
> +	struct get_battery_health_control_status_output status;
> +	int ret;
> +
> +	ret = acer_wmi_battery_get_health_control(data, &status);
> +	if (ret)
> +		return ret;
> +
> +	if (!(status.function_list & mode))
>   		return -EINVAL;
>   
> -	*health_mode = status_output->function_status[0] > 0;
> +	*state = status.function_status[mode - 1] > 0;
>   
>   	return 0;
>   }
> @@ -156,12 +177,79 @@ static int acer_wmi_battery_set_health_control(struct acer_wmi_battery_data *dat
>   		return ret;
>   
>   	struct set_battery_health_control_output *status_output __free(kfree) = output.data;
> +

Please drop this newline

>   	if (le16_to_cpu(status_output->ret) != 0)
>   		return -EIO;
>   
>   	return 0;
>   }
>   
> +static int acer_wmi_battery_set_calibration(struct power_supply *psy,
> +					    struct acer_wmi_battery_data *data,
> +					    bool enable)
> +{
> +	struct get_battery_health_control_status_output status;
> +	bool disable_health;
> +	bool tmp;
> +	int ret;
> +
> +	if (enable && power_supply_is_system_supplied() <= 0)
> +		return -EBUSY;

None of the other drivers have this hard requirement and let the 
firmware decide. This also does not prevent a user from plugging the 
charger

> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = acer_wmi_battery_get_health_control(data, &status);
> +	if (ret)
> +		return ret;
> +
> +	/* The charge limit would keep the battery from reaching 100% */
> +	disable_health = enable && (status.function_list & HEALTH_MODE) &&
> +			 status.function_status[HEALTH_MODE - 1] > 0;

Doesn't the firmware handle this?

> +
> +	if (disable_health) {
> +		ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, false);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = acer_wmi_battery_set_health_control(data, CALIBRATION_MODE, enable);
> +	tmp = ret && disable_health;
> +	if (tmp && acer_wmi_battery_set_health_control(data, HEALTH_MODE, true))
> +		dev_warn(&data->wdev->dev, "Failed to restore health mode\n");
> +


<snip>
>   	data->hook.remove_battery = acer_battery_remove;
> @@ -375,6 +511,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>   			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
>   		},
>   	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV16-71"),
> +		},
> +	},

This makes sense as a separate patch if "health control" already works 
for you and doesn't need to be part of this commit.

>   	{
>   		.matches = {
>   			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Also look at the sashiko comments 
https://sashiko.dev/#/patchset/20261228104039.47556-1-qapkyy3%40gmail.com

