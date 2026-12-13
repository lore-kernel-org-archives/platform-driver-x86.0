Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177692;
	b=r2nYxo0AgAuhxe26W+F8LaXhFbdQufG0lEEjyV1CEo/XzIHIww3PvvgERoD/wt60FEP7
	 YFDiFbeeBa9m1xCCoHdrAjP5KWhgpstv2a57LzZkJsfJoggh8zC/M6OpXWfzgn/YmKxj+
	 2uvObxHmWDWO6iZ2MFHBMJBImcuB9jvyqe1XU5/fBDpZWDolsdbL5aFvA3woxX19W6hZW
	 2gQrXecrR04MdRN3qPYBzR9CORsEYQsrI9J0I5yZIBIWqfpyAbfnxqUAI5vDolBO5Ky1F
	 VcM8wakcutj9qBS4xdpB78UYZ5HIOIa10G3/l5dglI7XNWAtFT1ttoZQGNtWMwoymFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177692;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=54Oz3Vas/4Rpf19I66dNJHju62wLjW8I+AdBsB/AwWE=;
	b=sapDpblCQk1+hKH4S6yPnxS9zn91NX47PlKPev+jkE4yBfF4P7x4aLPzUrBMl79Xm20F
	 M1yVLBkfncKkkcZwjxzmG812IDtHnjFI8+fMordvZYBN/EBn8Gbud22ogy3bIsbkBNodZ
	 WSGWcORihcCL/GEhyWqaJfFEDNbtAmESg0v8skUafCcho6cBdMvnpEd0+e7LfdtfjtS9N
	 J6e7pwd9ZlUBP2Hvs0CEUzmZETM5iNvu6DhU8ZZ2hEKWjdf3Fk7JsOQpc6XXXUPK42ORx
	 wmfSJZhe2/7IjfNfTRwa4mwuD0AQVRnHFHHNBNFIG6XPiQnDwSRlWdSWtSzrztZ+uWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RMw7tipT;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF27606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 16:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RMw7tipT
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cFDGxnpHAyb4Ycm0xxZTeW; Sun, 13 Dec 2026 16:01:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cm0wxb0OE2M28cm0wxP8TA; Sun, 13 Dec 2026 16:01:31 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1ec15b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=xNf9USuDAAAA:8 a=cioS2TkaAAAA:8 a=g1tRVodVyQJ8UQeqpegA:9 a=CjuIK1q_8ugA:10
 a=2yfT1j2rbgQkTN9aXmwY:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=54Oz3Vas/4Rpf19I66dNJHju62wLjW8I+AdBsB/AwWE=; b=RMw7tipTfm4aX2/irWRHkGJLem
	2+HaZECTHXWAcGFSOn8LG4x9UWxCzGQT46Ui+aF/+G6CurAME0p+QcFbuRxMESRMANt/btnmXYHfb
	+6SoGOqDBs9ZDCQ6TZ233lkzFS0HTMB//E8+xroi0+uyOpcdKZ5Qfi85bbuRy6won2MmNaovsMHQg
	V30tWnVVreIpC+WrsrHqpT2D+Tnz1FH4pmvIb0vEwEONQClBl6FeLGgiETY1Mm045rrQUG0KwOMQt
	IoL8Z7P3y8aIZuDqOfhwNKK/Kk3lGwRygjNX/yHx6ACi0FU8AHwpp9ZcqC3nn6Q9h2D4l3olkCizr
	Lioj8DHA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34628 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcm0w-00000003UrX-1L8Q;
	Sun, 13 Dec 2026 21:31:30 +0530
Date: Sun, 13 Dec 2026 08:01:29 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Message-ID: <daec4557-a10f-4d95-adaa-6a7bb811fa5d@roeck-us.net>
References: <20261213155048.306862-1-emfox@debian.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213155048.306862-1-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcm0w-00000003UrX-1L8Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34628
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFrbPA8bgEE55E8k/fKDd3P7qY7Q0K2O2T547oiwakAPgRoRS/bjn59laV9DWJk5iXvPrt6VVLZ200x3Zo/T9almbm11e4+kv45jMJx8L4FctJ4ydhng
 0XMTdUTViAY8Zaxdz1B20+zjK5BGo0d66kdx6wnvdV23iO7QwL/khcJ33dw8juj+eGKMQwNnDh2RT2q3ExKXZQPup/Y9BQ1iZYxKRzXqfQ+PR+qR+UZkk8X+

On Sun, Dec 13, 2026 at 11:50:48PM +0800, Emfox Zhou wrote:
> The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
> default.  Expose it as fan1_min, gated by the has_fan_min property
> added by the platform/surface patch (Message-ID:
> <20261213055006.1963587-1-emfox@debian.org>).
> 
> This is a floor, not a target: the EC keeps its own curve.  Reads
> return the last value written; FAN 0x17 has no response on the tested
> Surface Pro 8.  The payload is __le16; values outside 0..U16_MAX are
> rejected.
> 
> The floor is cleared when the driver is unbound and re-applied after
> resume or hibernation restore.  The Kconfig help now mentions the
> control.
> 
> Tested on a Surface Pro 8: writing 3000 reads back 3000 and fan1_input
> stays around 3000; writing 0 clears the request.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
> 
> Changes in v2:
> - Re-apply the requested floor after resume or hibernation restore.
> - Clear the floor through a devm action after the hwmon device is unregistered.
> - Keep no suspend or shutdown callbacks.
> - Serialize the resume restore with hwmon_lock().
> - Simplify attribute validation and visibility.
> - Update the Kconfig help and documentation.
> Link: https://lore.kernel.org/all/20261213055423.2066831-1-emfox@debian.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-266333@kernel.org/
> 
>  Documentation/hwmon/surface_fan.rst |  19 ++++-
>  drivers/hwmon/Kconfig               |   7 +-
>  drivers/hwmon/surface_fan.c         | 122 ++++++++++++++++++++++++++--
>  3 files changed, 138 insertions(+), 10 deletions(-)
> 
> diff --git a/Documentation/hwmon/surface_fan.rst b/Documentation/hwmon/surface_fan.rst
> index 07942574c..fb2740dbb 100644
> --- a/Documentation/hwmon/surface_fan.rst
> +++ b/Documentation/hwmon/surface_fan.rst
> @@ -5,7 +5,10 @@ Kernel driver surface_fan
>  
>  Supported Devices:
>  
> +  * Microsoft Surface Pro 8
>    * Microsoft Surface Pro 9
> +  * Microsoft Surface Pro 10
> +  * Microsoft Surface Pro 11
>  
>  Author: Ivor Wanders <ivor@iwanders.net>
>  
> @@ -13,7 +16,9 @@ Description
>  -----------
>  
>  This provides monitoring of the fan found in some Microsoft Surface Pro devices,
> -like the Surface Pro 9. The fan is always controlled by the onboard controller.
> +like the Surface Pro 9.  The fan is normally controlled by the onboard
> +controller; on devices that support it, ``fan1_min`` can request a minimum
> +speed floor through the EC.
>  
>  Sysfs interface
>  ---------------
> @@ -22,4 +27,16 @@ Sysfs interface
>  Name                    Perm    Description
>  ======================= ======= =========================================
>  ``fan1_input``          RO      Current fan speed in RPM.
> +``fan1_min``            RW      Requested minimum RPM floor, 0 = default.
>  ======================= ======= =========================================
> +
> +``fan1_min`` is available only where the fan node advertises support
> +for the FAN 0x0b minimum-speed command.  It accepts a 16-bit RPM value; 0
> +restores the EC default.  Reading it returns the last value written by
> +the driver.  The floor is cleared when the driver is unbound and
> +re-applied after resume or hibernation restore; both are best effort.
> +No ``fan1_min_alarm`` attribute is provided: this is a control
> +setting, not an alarm threshold.
> +
> +The driver also binds on Surface Laptop 5/6/7 and Laptop Studio 2, where
> +only ``fan1_input`` is available.
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 18c682e1a..066cef947 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -2326,10 +2326,11 @@ config SENSORS_SURFACE_FAN
>  	  have a fan, like the Surface Pro 9.
>  
>  	  This makes the fan's current speed accessible through the hwmon
> -	  system. It does not provide control over the fan, the firmware is
> -	  responsible for that, this driver merely provides monitoring.
> +	  system.  On devices that support it, fan1_min can request a minimum
> +	  fan speed; the firmware still owns the fan curve.
>  
> -	  Select M or Y here, if you want to be able to read the fan's speed.
> +	  Select M or Y here, if you want to be able to read the fan's speed
> +	  and, on supported devices, set its minimum speed.
>  
>  config SENSORS_SURFACE_TEMP
>  	tristate "Microsoft Surface Thermal Sensor Driver"
> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
> index aafb4ac92..96df9e901 100644
> --- a/drivers/hwmon/surface_fan.c
> +++ b/drivers/hwmon/surface_fan.c
> @@ -9,6 +9,7 @@
>  #include <linux/hwmon.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> +#include <linux/pm.h>
>  #include <linux/surface_aggregator/device.h>
>  #include <linux/types.h>
>  
> @@ -18,15 +19,32 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(__ssam_fan_rpm_get, __le16, {
>  	.command_id      = 0x01,
>  });
>  
> +SSAM_DEFINE_SYNC_REQUEST_CL_W(__ssam_fan_min_rpm_set, __le16, {
> +	.target_category = SSAM_SSH_TC_FAN,
> +	.command_id      = 0x0b,
> +});
> +
> +struct surface_fan {
> +	struct ssam_device *sdev;
> +	struct device *hdev;
> +	u16 min_rpm;
> +	bool has_fan_min;
> +};
> +
>  static int surface_fan_hwmon_read(struct device *dev,
>  				  enum hwmon_sensor_types type, u32 attr,
>  				  int channel, long *val)
>  {
> -	struct ssam_device *sdev = dev_get_drvdata(dev);
> +	struct surface_fan *fan = dev_get_drvdata(dev);
>  	int ret;
>  	__le16 value;
>  
> -	ret = __ssam_fan_rpm_get(sdev, &value);
> +	if (attr == hwmon_fan_min) {
> +		*val = fan->min_rpm;
> +		return 0;
> +	}
> +
> +	ret = __ssam_fan_rpm_get(fan->sdev, &value);
>  	if (ret)
>  		return ret;
>  
> @@ -35,14 +53,51 @@ static int surface_fan_hwmon_read(struct device *dev,
>  	return 0;
>  }
>  
> +static int surface_fan_hwmon_write(struct device *dev,
> +				   enum hwmon_sensor_types type, u32 attr,
> +				   int channel, long val)
> +{
> +	struct surface_fan *fan = dev_get_drvdata(dev);
> +	__le16 value;
> +	int ret;
> +
> +	if (!fan->has_fan_min)
> +		return -EOPNOTSUPP;

This should be covered in is_visible(): The attribute should not be
visible if not supported. Unless I am missing something this already
happens, making this code unnecessary.

> +
> +	if (val < 0 || val > U16_MAX)
> +		return -EINVAL;

Subsystem preference is to clamp, not to return -EINVAL.

Thanks,
Guenter
