Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102374;
	b=FVWrdKOAVTZG+L6wTzQgftIuzgW/cktHkikavinOtGUf4t1+kDWsXZ5xARw4xt1NXDqz
	 0I43jbUQONtUk7aMVLh5CfcsG2LIpXzjWA66W9w/hSAFSYOIq3hK8LVcygdb1v1KL23bA
	 zWdY++IMJNPaRv6+Dl66fqRIrjgH6FwOFv+RYm8sMRbAmHcaY/mWOyCcH7ybfDpM89KIV
	 Zt2/ImUhEZNZejirag2lR7UVHmivctUynaPfSlHq7Q3Hal6tcR/Pin8IsIbt6sRcyG4XD
	 MXs21PDMP15zCHwrHcaCHykePvrTQqb0xhFQzDEVpig1+/UTxSKs2Omg1Zad7g+YaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xo5JEqYhrYKcvRNtRUOoBy4xhpoEQf73SlDN4F+PiCI=;
	b=ercN1YKiaEi0XaWp+6e622oJAURaWHAAkHhem8pWI06TUu31PxQAPn6912Qwnhi4yHAu
	 LGeDgcemOdSu6YMbF7m4u3cLlk/2QPw0i2fsPwwK0WRR17VUsv34Q9w42ov/qch7w5lVx
	 TcW/PeVxe+TVKxa4Yw8jCyb2goYMVRKVAR/ZsFZVme5x9ekpzbRqsUBrV/rxChgJv0uzI
	 rJy2N9hxITqbuSyXRMw2QDOC/0YYg97MtNIFLUy5t7V3KguDkc4DgOTTiDmYsnEuZ5Geq
	 ciV6EeNwhuoOoFbHSeT9bhINSlif9xX5oHtMoVbXmzIbRcU9ykPKp9PpGJwlSQjuSKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNwGnwTB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F77606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 19:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNwGnwTB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso21094055e9.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 11:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102371; x=1797707171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xo5JEqYhrYKcvRNtRUOoBy4xhpoEQf73SlDN4F+PiCI=;
        b=DNwGnwTB/sZ5STXOPA/Z8lC7+gZpepLcOUNZSUrAqoMVWg1tZELEGZQtLKKSIef/yw
         B46i9FANCv31kRwurfUfT+3LpazosD4rDaz/zvBvp1waQfydC5Ipjt1FH0qXJZUEh6VU
         IL3+5jP3siCfoqXW414oDzblcRKS8Mz54efMMAZ19TNaxps2ArBMIgLU/9K5iOjFCSRQ
         OKTEe+X8adxJXzlnNH9Q5H6JTURnzj4CJhBPCidlbgcepp4wkIA7mb7OdjpkQze9hxsA
         ICbLnRQvx0IVvkE13GJgN6fmgLz6XINXeOFX4FAIwsjtTNdM/UsDzmtf8cK5x6ZEvWqK
         /AcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102371; x=1797707171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xo5JEqYhrYKcvRNtRUOoBy4xhpoEQf73SlDN4F+PiCI=;
        b=lYZNQR9PfTc6tGypfU7e5/roIW50+6ulPWPZcSyuYE4ux9AE+ED9e5s7kO59oZUAQQ
         fnJkFKH81Y1rSzWjHP9nDyBZnubXw/KjV84e0QuzawVeFFU6hyRLq+xm+h6qgEjaRnRg
         lTIPcVnqPKJMNIVIr2tOKNWnNICUcjqoreDW3Yg8o99qdvy3jmH0NtNkvZZoaQXAR88v
         YaGwVg1qR59ikZET8bGU5NlXuxn1AiiSVd4q9pL0V4qG5EgdELkzPpI7JCHaEdCFSw3h
         iFxQcLp+WfTPrS/q6F9Bh+HHwnx5RhlTwjcrE6ruupj5+as76TmWTo1QbsH4o1LTMY3M
         tg+w==
X-Forwarded-Encrypted: i=1; AL+hErGUkYrPO+8jAdxkIgNS3Phz6VIpinPOqVCxL0jvg930m4um5NklmJZvs79Nokeg79R5CQNcx7KJohcLp9C7e3upNb3D@vger.kernel.org
X-Gm-Message-State: APuU4Z9aMeORQYLWsmRF+53uwfaShB8y8SppKK0LHKl7NBg/kExgY+S3
	EBf1U1qepmUIeKLM0B27oBGVL7rWL0paBmuqWhA80XpNid+z6b8DsGr+
X-Gm-Gg: AZFdTZcdqY9/rDf3pRmgr/iDO/zm841LYRh1X4+7hc8oJMeSYE7hcDmYgATD4Mf/CHl
	PW4bEYW1Q994wOTpz3Hob5bPyZkVla9i7sZUGBeOHzlznR/gIZ/5oR7yTt9q3BotcZ8fxWCcqJ0
	cfD+whXRUHMzA6uDQXeYgvPcX7P48rnJHPy8f39oOwQclWMWx4ehbYT1GSRgx5hetUWihzJ33qu
	sirtOkw3VCCCcXtW9uI4h5aODB7I1h70UA8qzpjwaC/p+cESVXwOtLl3RMvceSQTK5zXuXFvWYW
	Lnk+1faTzMj8m6HDN+jTDuePku0JdDxiRuxYQV/Q5m3nagXAlxi6MbHZuq47kgpO0478w3lCqHi
	R62hJ7QGR6uwbieCQ7RWruRN+oLnMGVCr8YjfZQWufMO8GueL9wvGv/uc5nTlhqH4YtNKhWOcoL
	p0eR9u5WotLyd8OmrKMKnKIiaoLKJnT5xAi/zfomFP9IOB7XKPLcUreD8nqF6mbT68xCUUxfOpk
	FcVq5PCtY/yUlZ/3OJ9wSC/DpmaJ5tcpY8rD7Fg8svq7BOp+ekk0G9/LVYMMQ9SI2A0DaojJquX
	cylL6X4qqoIdD7QCk/3CzZ3XFzBAG/CACE0jsm6ci2BefJjxzXhEBOZC9nPiW1kkEQtTDkHVvLf
	f+Yvy
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr32064125e9.22.1797102371125;
        Sat, 12 Dec 2026 11:06:11 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm212510225e9.5.2026.12.12.11.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:06:10 -0800 (PST)
Message-ID: <8fd76f8d-094b-450f-bb30-7047730e78cd@gmail.com>
Date: Sat, 12 Dec 2026 11:06:07 -0800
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
Subject: Re: [PATCH v2 2/5] platform/x86/amd/hsmp: Add amd_hsmp class with
 per-socket devices
To: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Erwan Velu <e.velu@criteo.com>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
 <20261116155147.769630-3-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-3-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/16/26 07:51, Erwan Velu wrote:

> From: Erwan Velu <e.velu@criteo.com>
>
> The per-socket attributes live in different places depending on the
> driver that probed. With the ACPI driver, they are under
> /sys/devices/platform/AMDI0097:0X/. With the platform driver, the
> per-socket directories are /sys/devices/platform/amd_hsmp/socketN/.
> "modprobe amd_hsmp" picks the right driver, but userspace cannot know
> in advance which of these trees it has to read.
>
> Add an amd_hsmp class, and a socketN device per socket in it that
> carries hsmp_sock_groups. The device is a child of the device of the
> driver that probed the socket, so /sys/class/amd_hsmp/socketN/ is the
> same path whichever driver is in use.
>
> Register the socket devices from the ACPI driver. They are children of
> the AMDI0097:0X devices. The attributes on AMDI0097:0X are kept, as
> they are documented.
>
> The socket device is unregistered before remove takes hsmp_sock_rwsem:
> device_unregister() waits for in-flight sysfs reads, which take the
> rwsem for read.
>
> On a dual socket Zen5 (Family 1Ah) server probed by the ACPI driver,
> this gives:
>
>    $ ls -l /sys/class/amd_hsmp/
>    socket0 -> ../../devices/platform/AMDI0097:00/amd_hsmp/socket0
>    socket1 -> ../../devices/platform/AMDI0097:01/amd_hsmp/socket1
>    $ cat /sys/class/amd_hsmp/socket0/pwr_current_active_freq_limit
>    3120
>
> The amd_hsmp directory below AMDI0097:0X is the glue directory the
> driver core creates for class devices whose parent is not a class
> device. The attributes directly under AMDI0097:0X are unchanged.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Erwan Velu <e.velu@criteo.com>
> ---
>   Documentation/arch/x86/amd_hsmp.rst   | 12 ++++-
>   drivers/platform/x86/amd/hsmp/acpi.c  | 14 ++++++
>   drivers/platform/x86/amd/hsmp/hsmp.c  | 19 +++++++
>   drivers/platform/x86/amd/hsmp/hsmp.h  |  6 +++
>   drivers/platform/x86/amd/hsmp/sysfs.c | 71 ++++++++++++++++++++++++++-
>   5 files changed, 120 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
> index c483c68dcfad..f145ea12af99 100644
> --- a/Documentation/arch/x86/amd_hsmp.rst
> +++ b/Documentation/arch/x86/amd_hsmp.rst
> @@ -65,6 +65,16 @@ In-kernel integration:
>   HSMP sysfs interface
>   ====================
>   
> +Each socket has a socket%d device in the amd_hsmp class, whose parent is the
> +device of the driver that probed the socket. Its per socket sysfs files are
> +therefore available at /sys/class/amd_hsmp/socket%d/, whichever driver
> +probed.
> +
> +With the ACPI driver, the socket devices are children of the ACPI devices,
> +e.g. /sys/devices/platform/AMDI0097:00/amd_hsmp/socket0/. For backward
> +compatibility, the files are also available directly under
> +/sys/devices/platform/AMDI0097:0X/.
> +
>   1. Metrics table binary sysfs
>   
>   AMD MI300A MCM provides GET_METRICS_TABLE message to retrieve
> @@ -88,7 +98,7 @@ The same is defined in the amd_hsmp.h header.
>   
>   2. HSMP telemetry sysfs files
>   
> -Following sysfs files are available at /sys/devices/platform/AMDI0097:0X/.
> +Following sysfs files are available at /sys/class/amd_hsmp/socket%d/.
>   
>   * c0_residency_input: Percentage of cores in C0 state.
>   * prochot_status: Reports 1 if the processor is at thermal threshold value,
> diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
> index a1e13aff9c86..2c9389b8f139 100644
> --- a/drivers/platform/x86/amd/hsmp/acpi.c
> +++ b/drivers/platform/x86/amd/hsmp/acpi.c
> @@ -452,6 +452,14 @@ static int hsmp_acpi_probe(struct platform_device *pdev)
>   		dev_dbg(&pdev->dev, "AMD HSMP ACPI misc device registered\n");
>   	}
>   
> +	/*
> +	 * The attributes stay available on the ACPI device itself, so a
> +	 * failure here is not fatal to the probe.
> +	 */
> +	ret = hsmp_sock_dev_register(&pdev->dev, dev_get_drvdata(&pdev->dev));
> +	if (ret)
> +		dev_warn(&pdev->dev, "Failed to register HSMP socket device: %d\n", ret);
> +
>   	return 0;
>   }
>   
> @@ -459,6 +467,12 @@ static void hsmp_acpi_remove(struct platform_device *pdev)
>   {
>   	struct hsmp_socket *sock = dev_get_drvdata(&pdev->dev);
>   
> +	/*
> +	 * Must run before taking hsmp_sock_rwsem below: unregistering the
> +	 * class device waits for in-flight sysfs reads, which take it for read.
> +	 */
> +	hsmp_sock_dev_unregister(sock);
> +
>   	/*
>   	 * Serialize the kref_put() and any release it triggers against a
>   	 * concurrent probe, and drain the data plane for the whole
> diff --git a/drivers/platform/x86/amd/hsmp/hsmp.c b/drivers/platform/x86/amd/hsmp/hsmp.c
> index 45d20beda946..a498f904f900 100644
> --- a/drivers/platform/x86/amd/hsmp/hsmp.c
> +++ b/drivers/platform/x86/amd/hsmp/hsmp.c
> @@ -16,7 +16,9 @@
>   #include <linux/compiler.h>
>   #include <linux/delay.h>
>   #include <linux/device.h>
> +#include <linux/init.h>
>   #include <linux/io.h>
> +#include <linux/module.h>
>   #include <linux/mutex.h>
>   #include <linux/nospec.h>
>   #include <linux/rwsem.h>
> @@ -857,6 +859,23 @@ struct hsmp_plat_device *get_hsmp_pdev(void)
>   }
>   EXPORT_SYMBOL_NS_GPL(get_hsmp_pdev, "AMD_HSMP");
>   
> +/*
> + * The amd_hsmp class must exist before the ACPI or platform driver probes a
> + * socket. When built in, subsys_initcall() runs it ahead of their
> + * device_initcall()s.
> + */
> +static int __init hsmp_common_init(void)
> +{
> +	return hsmp_sock_class_register();
> +}
> +subsys_initcall(hsmp_common_init);
> +
> +static void __exit hsmp_common_exit(void)
> +{
> +	hsmp_sock_class_unregister();
> +}
> +module_exit(hsmp_common_exit);
> +
>   MODULE_DESCRIPTION("AMD HSMP Common driver");
>   MODULE_VERSION(DRIVER_VERSION);
>   MODULE_LICENSE("GPL");
> diff --git a/drivers/platform/x86/amd/hsmp/hsmp.h b/drivers/platform/x86/amd/hsmp/hsmp.h
> index 7a0e3af67691..35b4e2312bf2 100644
> --- a/drivers/platform/x86/amd/hsmp/hsmp.h
> +++ b/drivers/platform/x86/amd/hsmp/hsmp.h
> @@ -32,6 +32,7 @@
>   
>   #define HSMP_CDEV_NAME		"hsmp_cdev"
>   #define HSMP_DEVNODE_NAME	"hsmp"
> +#define HSMP_CLASS_NAME		"amd_hsmp"
>   #define ACPI_HSMP_DEVICE_HID    "AMDI0097"
>   
>   #define DRIVER_VERSION		"2.6"
> @@ -71,6 +72,7 @@ struct hsmp_socket {
>   	/* Size of the region mapped at @metric_tbl_addr, as reported by SMU */
>   	size_t metric_tbl_size;
>   	void __iomem *virt_base_addr;
> +	struct device *sysfs_dev;
>   	struct semaphore hsmp_sem;
>   	/* Serializes HSMP_GET_METRIC_TABLE fill-and-copy for this socket */
>   	struct mutex metric_read_lock;
> @@ -104,6 +106,10 @@ int hsmp_create_sensor(struct device *dev, u16 sock_ind);
>   static inline int hsmp_create_sensor(struct device *dev, u16 sock_ind) { return 0; }
>   #endif
>   int hsmp_msg_get_nargs(u16 sock_ind, u32 msg_id, u32 *data, u8 num_args);
> +int hsmp_sock_class_register(void);
> +void hsmp_sock_class_unregister(void);
> +int hsmp_sock_dev_register(struct device *parent, struct hsmp_socket *sock);
> +void hsmp_sock_dev_unregister(struct hsmp_socket *sock);
>   extern const struct attribute_group *hsmp_sock_groups[];
>   
>   /*
> diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
> index 06c0a5a02ca2..94670c8e689b 100644
> --- a/drivers/platform/x86/amd/hsmp/sysfs.c
> +++ b/drivers/platform/x86/amd/hsmp/sysfs.c
> @@ -4,7 +4,8 @@
>    * Copyright (c) 2024, AMD.
>    * All Rights Reserved.
>    *
> - * This file provides the per-socket sysfs attributes of the HSMP interface.
> + * This file provides the per-socket sysfs attributes of the HSMP interface
> + * and the amd_hsmp class devices carrying them.
>    */
>   
>   #include <asm/amd/hsmp.h>
> @@ -13,6 +14,9 @@
>   #include <linux/bitfield.h>
>   #include <linux/bits.h>
>   #include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/kdev_t.h>
> +#include <linux/lockdep.h>
>   #include <linux/sysfs.h>
>   
>   #include "hsmp.h"
> @@ -346,3 +350,68 @@ const struct attribute_group *hsmp_sock_groups[] = {
>   	NULL
>   };
>   EXPORT_SYMBOL_NS_GPL(hsmp_sock_groups, "AMD_HSMP");
> +
> +/*
> + * Every socket gets a socket%u device in this class, parented to the device of
> + * the driver that probed it, whichever that driver is. This gives userspace a
> + * single /sys/class/amd_hsmp/socket%u path to the per-socket attributes.
> + */
> +static const struct class hsmp_class = {
> +	.name = HSMP_CLASS_NAME,
> +};
> +
> +int hsmp_sock_class_register(void)
> +{
> +	return class_register(&hsmp_class);
> +}
> +
> +void hsmp_sock_class_unregister(void)
> +{
> +	class_unregister(&hsmp_class);
> +}
> +
> +/**
> + * hsmp_sock_dev_register() - Create the amd_hsmp class device of @sock.
> + * @parent: device of the driver that probed @sock.
> + * @sock: fully probed HSMP socket.
> + *
> + * The device is named socket%u after @sock's index, is a child of @parent and
> + * carries hsmp_sock_groups with @sock as its drvdata, so @sock must stay valid
> + * until hsmp_sock_dev_unregister() returns.
> + *
> + * Return: 0 on success, a negative error code otherwise.
> + */
> +int hsmp_sock_dev_register(struct device *parent, struct hsmp_socket *sock)
> +{
> +	struct device *dev;
> +
> +	dev = device_create_with_groups(&hsmp_class, parent, MKDEV(0, 0), sock,
> +					hsmp_sock_groups, "socket%u", sock->sock_ind);
> +	if (IS_ERR(dev))
> +		return PTR_ERR(dev);
> +
> +	sock->sysfs_dev = dev;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(hsmp_sock_dev_register, "AMD_HSMP");
> +
> +/**
> + * hsmp_sock_dev_unregister() - Remove the amd_hsmp class device of @sock.
> + * @sock: HSMP socket; a no-op if its device was never registered.
> + *
> + * device_unregister() waits for in-flight show/read handlers, which take
> + * hsmp_sock_rwsem for read. The caller must therefore not hold it, or a
> + * concurrent sysfs read would deadlock the teardown.
> + */
> +void hsmp_sock_dev_unregister(struct hsmp_socket *sock)
> +{
> +	lockdep_assert_not_held(&hsmp_sock_rwsem);
> +
> +	if (!sock->sysfs_dev)
> +		return;
> +
> +	device_unregister(sock->sysfs_dev);
> +	sock->sysfs_dev = NULL;
> +}
> +EXPORT_SYMBOL_NS_GPL(hsmp_sock_dev_unregister, "AMD_HSMP");


Reviewed-by: Carlos Bilbao <carlos.bilbao@kernel.org>

