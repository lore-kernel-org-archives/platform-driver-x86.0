Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102732;
	b=pLzJhEYb1d667RgW22o0uw8iWfzegspZdLiYlD7cds0Qj9jYxlrf7kXJ7j6MK1xejYpH
	 +1hg3a9aaOkxxRtlJKxVq8xigGNlSrVOytYOGcBtwIuUoLiG8vzo19RX9jDt8uq1+EWXf
	 FfRXhD6s0MibXhv2tXjdHwV2KkZzUI+h365t8gpUWht+Wz+ZyGOs9E6y4DE/GcQh0tPg6
	 0/V1nC4rBuZtBmd09p8d4eJUm71ycNL+7MBTwsMVMKZ+QzchEz650XfDi7+90U0pIgyL4
	 Q7EnObfhJsRju80MrAHc6C3YgcT/xT5RlOSnJ5hMQgbBbovYYADRqXvZqMyS4ImB7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sknIzdrgcesnXee15x2BzDeT2jr+v9ruPPbSLI5jh9w=;
	b=H5mx/bEAA3hiO+5X0gPcgQZktJN7qiCbxQ2LFKatkq+cb4PwqSl9veKu904ra338GVDB
	 pvIZHcG+nQqMQJDYxDsfcgb4HTkz4PBRHBhFt1Mq/3aPbIwRW2n0kgmv+virq1X2nUwfr
	 SvuKI+5HVcmnKKAcSpGu4i4u2oFbpZrL4uQArfVTKs/7LWjrVCJYKmR29c7JxJr6W2UkL
	 5NFZEC5HHfTuyVajmGvXkZBNjRjzdpv+vCCGWgXyNhcLbKcxwMPU2GX2cmF+MscC+NXdd
	 K0EFH0mhKzUWyWgz/9/IHGIjyp2RQaudNY9sZSFfq1Z1jNs+RwN2hns5q2SiqLgoIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8vkIIUy;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2F6606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 19:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8vkIIUy
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so7578455e9.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 11:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102730; x=1797707530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sknIzdrgcesnXee15x2BzDeT2jr+v9ruPPbSLI5jh9w=;
        b=k8vkIIUyxu28QFfp1YK4CGZy86NlQE0puRKunBIi8ROyMV9KtLGuMdEFaW7trDASpS
         Rx8IzEr9LMteR45zxwcv7Nl7/GT8tmn9ynpqOtUuZU+3bbp1Ei9pc91YM2P/mLSdnTli
         JDy+MRF+wM+vNnROJkkVnbRamx4BTmF7iLIS43JOxGTVNRclpyJzhg3TWEqyGGIMzJ27
         OST/4CTms215rCAm5Pez2QOXxRiHoAiZmqAEk95FYKYruznIdSbN9hU5wyArZ2WLHhmh
         7U0sLvK308oi6jTQ/L2lEU/OXtiwaR6WqJoxdVB1iBERtgBVwY++RcheXd/gI8yXuL2B
         SkNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102730; x=1797707530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sknIzdrgcesnXee15x2BzDeT2jr+v9ruPPbSLI5jh9w=;
        b=Nvqd4v4inSTK3HVU+EwOzGN68xjX03pYaWd1eR6F6kOwBoCKjegJzfK0ffMbOi+ZcF
         1RlCj7C1fUfEOSDWj+ZhUHOJk+xip/t3hphbJcDjx2gic/NAWsSiwssTHJwd9vur7QXa
         xHq3GO337xB91td6oCAwESwZHNiUXosxnOtC6zJHk9icBfALG3o9LuezvB+XgirtXSY3
         Oq8im5KZTGp4w4nusAoXQGYmDxSR8qzn859/tVnlDL915cZ+sBuBe2/r5hZJMBo4lSz/
         ajr3WTnB6kWUqklnaxpCUk6gbz76Rl5PTekQTQ36zc6WrgNYFCRS+nTWBjNJFf9qb+9U
         TzZg==
X-Forwarded-Encrypted: i=1; AL+hErG4XxDwpLoElDQd14btVmfqAYI7m11KZLFK+I0UOjFkSp3uerZAbT7yTQe3lr/FlpGk3wiHVIQaP2GfZYTeOdtw9o+2@vger.kernel.org
X-Gm-Message-State: APuU4Z8AUQU5JUNlVe9P3J7LDxM83O/7cqJdNCGq0qvd9jDk7gCt2t58
	uZCGXuCrKc6VH3VJMLFYhhHi/LWwLE5hRTsv3vGZMPKwuwV/wsaAjXiL
X-Gm-Gg: AZFdTZeQpou0z/UQGvgdFZFLet1imvzSL6pKKfHljvzSWaJwwDhckKozf6rlIm/jqp3
	j2U8KUUyOym9+OCmTlyZdGsFUwJYwlif+xol6FYEQwSzJ+jiI+DNlZAMPGx0ntE157gQndos4zf
	uadS+OAJemk81PN8oKfH/RmN2zQs6j2H3f/eZFrki7gNNAqtqBB4ypP4wXTMI3Di/2TsrURYXlL
	vA8PfT9SVGneVQIdNUEASRmqQOANrU8IkfqDTAAsOUYXUSNC/bJTbf5PkI8WSh/ft40a+uvTDHT
	y2kKPx5ZtePaF1Cwbs0OSSIHaSFJ7CNbtsA4fAk/UZQGIgLCx7XI8AJ/7IIde+6ErivEElAV89H
	PRPTWMbffQbLJhx//Wp7+yKEp+hlNjX0ld84GJUpPOy8JPynTFpCAiXqJb256igvwhNwYTf6RrY
	NvfOPX1ik2DrzGUVD86pkzYc6M2V1yyMh+qLHFqGMFzkjshk5flO0rjs+62552ZqiXwFadXny00
	L0ZtUmDe46ltOVw6ZdfYLTfDhf8ilndgbHcu7qlLQmun7IkaKe0B+6BHJPkAAMW5dLGqYDZX1UM
	Q13uIdtWSiaDiar8CR9k20iPXpRp14oNcFoJKBH7kZ0u8okgQyNwaPg57ArAG8iDJWUy7k8xQgt
	BVoRv
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr43519165e9.23.1797102729818;
        Sat, 12 Dec 2026 11:12:09 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm150720775e9.1.2026.12.12.11.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:12:09 -0800 (PST)
Message-ID: <61e09230-6562-446d-9dab-681dea2f4f7f@gmail.com>
Date: Sat, 12 Dec 2026 11:12:05 -0800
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
Subject: Re: [PATCH v2 3/5] platform/x86/amd/hsmp: Expose socket attributes
 from the platform driver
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
 <20261116155147.769630-4-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-4-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/16/26 07:51, Erwan Velu wrote:

> From: Erwan Velu <e.velu@criteo.com>
>
> The platform driver creates bare socketN attribute groups on the
> amd_hsmp platform device, which only hold metrics_bin. On systems
> without the HSMP ACPI object, attributes such as
> pwr_current_active_freq_limit are therefore missing, although the
> driver can send the same HSMP messages as the ACPI one.
>
> Register the amd_hsmp class socketN devices from the platform driver,
> as children of the amd_hsmp platform device, and drop the socketN
> attribute groups they replace. The socket devices carry
> hsmp_sock_groups, metrics_bin included, so all the per-socket
> attributes are now available under /sys/class/amd_hsmp/socketN/.
>
> As class devices, they are placed by the driver core in an amd_hsmp
> glue directory below their parent, i.e. in
> /sys/devices/platform/amd_hsmp/amd_hsmp/socketN/. To keep the existing
> /sys/devices/platform/amd_hsmp/socketN/metrics_bin path working, add a
> socketN symlink from the platform device to each socket device.
>
> As the socket devices and their symlinks are now the only way
> metrics_bin is exposed, failing to create one fails the probe. They are
> torn down by a devres action added after hsmp_pltdrv_release(), so they
> are gone before the socket array they reference is released.
>
> Systems running HSMP protocol version 7 or later with the platform
> driver (Family 1Ah model 0x00-0x0F without the HSMP ACPI object) now
> see metrics_bin, as with the ACPI driver: reads return -EOPNOTSUPP and
> point userspace to HSMP_IOCTL_GET_TELEMETRY_DATA, as the version 7
> table does not fit in a sysfs binary attribute. It used to be hidden
> there.
>
> On a single socket Zen4 (Family 19h) server probed by the platform
> driver, this gives:
>
>    $ ls -l /sys/devices/platform/amd_hsmp/
>    drwxr-xr-x amd_hsmp
>    ...
>    lrwxrwxrwx socket0 -> amd_hsmp/socket0
>    $ ls -l /sys/class/amd_hsmp/
>    socket0 -> ../../devices/platform/amd_hsmp/amd_hsmp/socket0
>    $ cat /sys/class/amd_hsmp/socket0/pwr_current_active_freq_limit
>    3100
>
> This system runs HSMP protocol version 5, so metrics_bin is not
> visible, as before this change.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Erwan Velu <e.velu@criteo.com>
> ---
>   Documentation/arch/x86/amd_hsmp.rst  |   8 +-
>   drivers/platform/x86/amd/hsmp/plat.c | 155 +++++++++++----------------
>   2 files changed, 67 insertions(+), 96 deletions(-)
>
> diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
> index f145ea12af99..c4459a9dddc6 100644
> --- a/Documentation/arch/x86/amd_hsmp.rst
> +++ b/Documentation/arch/x86/amd_hsmp.rst
> @@ -75,14 +75,18 @@ e.g. /sys/devices/platform/AMDI0097:00/amd_hsmp/socket0/. For backward
>   compatibility, the files are also available directly under
>   /sys/devices/platform/AMDI0097:0X/.
>   
> +With the plat driver, the socket devices are children of the amd_hsmp
> +platform device, i.e. /sys/devices/platform/amd_hsmp/amd_hsmp/socket%d/.
> +For backward compatibility, /sys/devices/platform/amd_hsmp/socket%d is a
> +symlink to it.
> +
>   1. Metrics table binary sysfs
>   
>   AMD MI300A MCM provides GET_METRICS_TABLE message to retrieve
>   most of the system management information from SMU in one go.
>   
>   The metrics table is made available as hexadecimal sysfs binary file
> -under per socket sysfs directory created at
> -/sys/devices/platform/amd_hsmp/socket%d/metrics_bin
> +/sys/class/amd_hsmp/socket%d/metrics_bin
>   
>   Note: lseek() is not supported as entire metrics table is read.
>   
> diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
> index c3dc7c9f45ac..edcfe82aab2a 100644
> --- a/drivers/platform/x86/amd/hsmp/plat.c
> +++ b/drivers/platform/x86/amd/hsmp/plat.c
> @@ -12,7 +12,6 @@
>   #include <asm/amd/hsmp.h>
>   
>   #include <linux/acpi.h>
> -#include <linux/build_bug.h>
>   #include <linux/cleanup.h>
>   #include <linux/device.h>
>   #include <linux/dev_printk.h>
> @@ -48,98 +47,6 @@ static int amd_hsmp_pci_rdwr(struct hsmp_socket *sock, u32 offset,
>   	return amd_smn_hsmp_rdwr(sock->sock_ind, sock->mbinfo.base_addr + offset, value, write);
>   }
>   
> -static ssize_t hsmp_metric_tbl_plat_read(struct file *filp, struct kobject *kobj,
> -					 const struct bin_attribute *bin_attr, char *buf,
> -					 loff_t off, size_t count)
> -{
> -	struct hsmp_socket *sock;
> -	u16 sock_ind;
> -
> -	sock_ind = (uintptr_t)bin_attr->private;
> -	if (sock_ind >= hsmp_pdev->num_sockets)
> -		return -EINVAL;
> -
> -	sock = &hsmp_pdev->sock[sock_ind];
> -
> -	return hsmp_metric_tbl_read(sock, buf, count);
> -}
> -
> -static umode_t hsmp_is_sock_attr_visible(struct kobject *kobj,
> -					 const struct bin_attribute *battr, int id)
> -{
> -	u16 sock_ind;
> -
> -	sock_ind = (uintptr_t)battr->private;
> -
> -	if (id == 0 && sock_ind >= hsmp_pdev->num_sockets)
> -		return SYSFS_GROUP_INVISIBLE;
> -
> -	if (hsmp_pdev->proto_ver == HSMP_PROTO_VER6)
> -		return battr->attr.mode;
> -
> -	return 0;
> -}
> -
> -/*
> - * AMD supports maximum of 8 sockets in a system.
> - * Static array of 8 + 1(for NULL) elements is created below
> - * to create sysfs groups for sockets.
> - * is_bin_visible function is used to show / hide the necessary groups.
> - *
> - * Validate the maximum number against MAX_AMD_NUM_NODES. If this changes,
> - * then the attributes and groups below must be adjusted.
> - */
> -static_assert(MAX_AMD_NUM_NODES == 8);
> -
> -#define HSMP_BIN_ATTR(index, _list)					\
> -static const struct bin_attribute attr##index = {			\
> -	.attr = { .name = HSMP_METRICS_TABLE_NAME, .mode = 0444},	\
> -	.private = (void *)index,					\
> -	.read = hsmp_metric_tbl_plat_read,				\
> -	.size = sizeof(struct hsmp_metric_table),			\
> -};									\
> -static const struct bin_attribute _list[] = {				\
> -	&attr##index,							\
> -	NULL								\
> -}
> -
> -HSMP_BIN_ATTR(0, *sock0_attr_list);
> -HSMP_BIN_ATTR(1, *sock1_attr_list);
> -HSMP_BIN_ATTR(2, *sock2_attr_list);
> -HSMP_BIN_ATTR(3, *sock3_attr_list);
> -HSMP_BIN_ATTR(4, *sock4_attr_list);
> -HSMP_BIN_ATTR(5, *sock5_attr_list);
> -HSMP_BIN_ATTR(6, *sock6_attr_list);
> -HSMP_BIN_ATTR(7, *sock7_attr_list);
> -
> -#define HSMP_BIN_ATTR_GRP(index, _list, _name)			\
> -static const struct attribute_group sock##index##_attr_grp = {	\
> -	.bin_attrs = _list,					\
> -	.is_bin_visible = hsmp_is_sock_attr_visible,		\
> -	.name = #_name,						\
> -}
> -
> -HSMP_BIN_ATTR_GRP(0, sock0_attr_list, socket0);
> -HSMP_BIN_ATTR_GRP(1, sock1_attr_list, socket1);
> -HSMP_BIN_ATTR_GRP(2, sock2_attr_list, socket2);
> -HSMP_BIN_ATTR_GRP(3, sock3_attr_list, socket3);
> -HSMP_BIN_ATTR_GRP(4, sock4_attr_list, socket4);
> -HSMP_BIN_ATTR_GRP(5, sock5_attr_list, socket5);
> -HSMP_BIN_ATTR_GRP(6, sock6_attr_list, socket6);
> -HSMP_BIN_ATTR_GRP(7, sock7_attr_list, socket7);
> -
> -static const struct attribute_group *hsmp_groups[] = {
> -	&sock0_attr_grp,
> -	&sock1_attr_grp,
> -	&sock2_attr_grp,
> -	&sock3_attr_grp,
> -	&sock4_attr_grp,
> -	&sock5_attr_grp,
> -	&sock6_attr_grp,
> -	&sock7_attr_grp,
> -	NULL
> -};
> -
>   static inline bool is_f1a_m0h(void)
>   {
>   	if (boot_cpu_data.x86 == 0x1A && boot_cpu_data.x86_model <= 0x0F)
> @@ -222,9 +129,49 @@ static void hsmp_pltdrv_release(void *data)
>   	hsmp_pdev->sock = NULL;
>   }
>   
> +/*
> + * The amd_hsmp class devices live in an amd_hsmp glue directory below the
> + * platform device, i.e. /sys/devices/platform/amd_hsmp/amd_hsmp/socket%u.
> + * /sys/devices/platform/amd_hsmp/socket%u used to be a plain attribute group
> + * holding metrics_bin, so keep that path working with a symlink to the socket
> + * device.
> + */
> +static int hsmp_pltdrv_sock_dev_register(struct device *dev, struct hsmp_socket *sock)
> +{
> +	int ret;
> +
> +	ret = hsmp_sock_dev_register(dev, sock);
> +	if (ret)
> +		return ret;


Oops, here there's a discrepancy with 2/5 in that it propagates the error
instead of just doing a dev_warn(). And I actually think you'll need to
change 2/5 to also fail.


> +
> +	ret = sysfs_create_link(&dev->kobj, &sock->sysfs_dev->kobj,
> +				dev_name(sock->sysfs_dev));
> +	if (ret)
> +		hsmp_sock_dev_unregister(sock);
> +
> +	return ret;
> +}
> +
> +static void hsmp_pltdrv_sock_devs_release(void *data)
> +{
> +	struct device *dev = data;
> +	struct hsmp_socket *sock;
> +	u16 i;
> +
> +	for (i = 0; i < hsmp_pdev->num_sockets; i++) {
> +		sock = &hsmp_pdev->sock[i];
> +		if (!sock->sysfs_dev)
> +			continue;
> +
> +		sysfs_remove_link(&dev->kobj, dev_name(sock->sysfs_dev));
> +		hsmp_sock_dev_unregister(sock);
> +	}
> +}
> +
>   static int hsmp_pltdrv_probe(struct platform_device *pdev)
>   {
>   	int ret;
> +	u16 i;
>   
>   	hsmp_pdev->sock = devm_kzalloc_objs(&pdev->dev, *hsmp_pdev->sock,
>   					    hsmp_pdev->num_sockets);
> @@ -252,6 +199,27 @@ static int hsmp_pltdrv_probe(struct platform_device *pdev)
>   		return ret;
>   	}
>   
> +	/*
> +	 * Added after hsmp_pltdrv_release() so that devres removes the socket
> +	 * devices before the socket array they reference is released.
> +	 */
> +	ret = devm_add_action_or_reset(&pdev->dev, hsmp_pltdrv_sock_devs_release, &pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The socket devices and their symlinks are the only way this driver
> +	 * exposes metrics_bin, so failing to create one fails the probe.
> +	 */
> +	for (i = 0; i < hsmp_pdev->num_sockets; i++) {
> +		ret = hsmp_pltdrv_sock_dev_register(&pdev->dev, &hsmp_pdev->sock[i]);


This might be a problem for platforms older than protocol 5, where if a
firmware doesn't implement it, we may get a lot of log errors. Maybe
better to hide those if untested.


> +		if (ret) {
> +			dev_err(&pdev->dev, "Failed to register HSMP socket%u device: %d\n",
> +				i, ret);
> +			return ret;
> +		}
> +	}
> +
>   	ret = hsmp_misc_register(&pdev->dev);
>   	if (ret) {
>   		dev_err(&pdev->dev, "Failed to register misc device\n");
> @@ -272,7 +240,6 @@ static struct platform_driver amd_hsmp_driver = {
>   	.remove		= hsmp_pltdrv_remove,
>   	.driver		= {
>   		.name	= DRIVER_NAME,
> -		.dev_groups = hsmp_groups,
>   	},
>   };
>   
