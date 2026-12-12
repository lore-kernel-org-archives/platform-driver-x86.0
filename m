Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094299;
	b=m28C0E7uzuoJIxtpz1mwBo+uLJWW/d/5B0lK+tfTZu5UMPW4a0FbRS8rwfGvE12Nn7J4
	 dwsBsvjBCeaRVlXT6adQMHhZjAdISJa9P+nT8HJYQcYu4ich/cM/U9Ns3T8e3b710djRQ
	 p2u9+rq6BjsmkxVzywv3HuxL35FxmONfCoWa4OxpODzvn+vM9P9xDSfcebO3cQoK/qyKZ
	 1rDSoztjjFJnmCA82SqiaAY0YnQ2RL+oqfspLiouRDCRvrdSBbVpdgO6RIZwBTtjnpTBy
	 YfN7/WtxcGb0D8QpuhwCxME7YRN2FzgOvYRaVb5/c5GQFYqIAxnIOVZ85HxK/S0LFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094299;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=VmEKxWq0LGqjKfbBIayxEV5YlP4LWbubfUYd9xMfLXE=;
	b=wxhdadlIMqLWnRZfdw3nagHQiZaRBRT+b9nQ1dXI1epfnP49y9smEGvo3XQkSQtqAELO
	 FIRxg/uZSUNNUWcFRZLOhYYTrcnrgpcohVG7Lz/tLz8n22EwQN72HePHyAAFVEp2AzDIF
	 ww+nmiu7/YI97A1K25a6MmzkILIAWrEbGcsBxuLZB/xIQWw73o/VY5cuHEGWiYKvMDs4h
	 GvZlroMbahrgDDYMQN5w0kj37/prb6HyXpn3JWsjOLOh9hEXfjOUJGVWgl0XuKKlMaLj+
	 ayqLZDGO61bbvvxvlo/W9fd8nLA+Mp9RwZk65CA6gmTGP4v+R0DIbYqCw06qkOxqkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sgkzvjMa;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B74E606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 16:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B74E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sgkzvjMa
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id c4udxmyqtX1kwcQJuxQEzj; Sat, 12 Dec 2026 16:51:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQJuxq0lZZHbucQJuxY8y6; Sat, 12 Dec 2026 16:51:38 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1d7b9a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=wcMQMrKKAAAA:8
 a=pGLkceISAAAA:8 a=oSm4KYxRvxiEoEOHdq4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ruBZECXodCprBXHM8TkG:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=VmEKxWq0LGqjKfbBIayxEV5YlP4LWbubfUYd9xMfLXE=; b=sgkzvjMaKnJt
	smlC5//wJ7pGDmyB3lHbgHczgebGTE58qH6Vrz2f/DoHLIdaHyFmT3c2+oM0U+z4KtgGySNqMDuo1
	bxwEsrlNwzd/bfJuiFTWUnd9JT9Ih6SW7hQjBl5nT7YfSeGm/sPhGuDbURYl6TCi6w9BQbSZVuahs
	FQrvcDXRLR85GSscCORcDByWyR/KUU3D2L1TF1T4ltcrMcH5NOmjox/BNk75eSysnOH/6r2AqJ3cn
	Y09S4UW6qc3zepXbos+mEEviOStVhoj8P9JhAk4oB4p8fA0luIdEK5C8iknVjsezAH+xhxC7FmZ7i
	DTKCCDFc4X34chN+gmtHIw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55386)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQJt-000000012ok-38eq;
	Sat, 12 Dec 2026 22:21:37 +0530
Message-ID: <b6833c90-1ade-4e04-b5c1-b4995803e1f0@roeck-us.net>
Date: Sat, 12 Dec 2026 08:51:36 -0800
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
Subject: Re: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support
To: =?UTF-8?B?0JTQtdC90LjRgSDQr9C60L7QstC70LXQsg==?= <mfthesun@vivaldi.net>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
 =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>,
 Fuwei Xie <12313607@mail.sustech.edu.cn>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <0cf34113373c343b2e68164997230b5e@vivaldi.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <0cf34113373c343b2e68164997230b5e@vivaldi.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQJt-000000012ok-38eq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:55386
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBvFvmSKaeafKN6J1SPEHWKQKX86EuaPdMWxhVLf9F6+8v3179CrMEqDsV96mcukifeIUGEom9M7QY8auz3lTO+6o7h55eMMCCsdu0Ufg3LQnOvkItun
 TZNvzXp9G1r6mBcWt1W3rXRH6O7KmfLeLOs+sbBbV2DFyW1h3Nw+9J8nTdNPNenRJNOPAIhdBsNqgAWyo+5mQzInbI44G7ebKBK5jhEAqqjHLDhohg+YpyES

On 12/12/26 02:02, Денис Яковлев wrote:
>  From f9362d9a32252544e13d125f6ac2288f454fbb94 Mon Sep 17 00:00:00 2001
> From: Denis Yakovlev <mfthesun@vivaldi.net>
> Date: Thu, 10 Dec 2026 09:21:46 +0300
> Subject: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support
> 
> The HONOR MagicBook Pro 16 (DRA-XX) provides the same direct ACPI \GFNS
> interface as the FMI-XX. Fan index is passed in byte 2 and RPM is returned
> as a little-endian 16-bit value.
> 
> Extend the existing honor-fmi driver and its DMI table instead of adding
> a second hwmon implementation to drivers/platform/x86/huawei-wmi.c. This
> keeps fan monitoring in drivers/hwmon/ and preserves the honor_fmi chip
> name without introducing a competing userspace ABI.
> 
> Tested on HONOR MagicBook Pro 16 DRA-XX (fan1_input and fan2_input).
> 
> Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>


I don't see v1..v3 of this patch anywhere in my inbox or in patchwork.
Sashiko doesn't know about it either. There is no change log.

What is going on ?

Guenter

> ---
>   drivers/hwmon/Kconfig     |  4 ++--
>   drivers/hwmon/honor-fmi.c | 10 ++++++++--
>   2 files changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 18c682e1a..f437673a5 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -2867,11 +2867,11 @@ config SENSORS_ASUS_EC
>         will be called asus_ec_sensors.
> 
>   config SENSORS_HONOR_FMI
> -    tristate "HONOR FMI-XX fan monitor"
> +    tristate "HONOR FMI-XX/DRA-XX fan monitor"
>       depends on X86 && ACPI
>       help
>         If you say yes here, you get support for fan speed monitoring on
> -      the HONOR FMI-XX laptop through its firmware ACPI method.
> +      HONOR FMI-XX and DRA-XX laptops through the firmware ACPI method.
> 
>         This driver can also be built as a module. If so, the module
>         will be called honor-fmi.
> diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
> index c43a736b9..0f596cb18 100644
> --- a/drivers/hwmon/honor-fmi.c
> +++ b/drivers/hwmon/honor-fmi.c
> @@ -1,6 +1,6 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   /*
> - * Read-only fan monitoring for the HONOR FMI-XX.
> + * Read-only fan monitoring for the HONOR FMI-XX and DRA-XX.
>    *
>    * The firmware-provided \GFNS ACPI method accepts a three-byte buffer.
>    * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
> @@ -29,6 +29,12 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
>               DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
>           },
>       },
> +    {
> +        .matches = {
> +            DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> +            DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "DRA-XX"),
> +        },
> +    },
>       {}
>   };
>   MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
> @@ -174,5 +180,5 @@ module_init(honor_fmi_init);
>   module_exit(honor_fmi_exit);
> 
>   MODULE_AUTHOR("Nikita Dubrovskih <testname142@gmail.com>");
> -MODULE_DESCRIPTION("HONOR FMI-XX fan speed monitor");
> +MODULE_DESCRIPTION("HONOR FMI-XX/DRA-XX fan speed monitor");
>   MODULE_LICENSE("GPL");

