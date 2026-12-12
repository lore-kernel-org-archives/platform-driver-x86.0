Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102778;
	b=Cku75pUzN1uPYkd8wXW8kaSB4QdOFmlE4Z+rmCtzet6wK4WWzMsSxATCf19Y3hYtKXqc
	 95m5fngMoPF21+8nI2lD6R7BancVG+uXzlEPlkqQZr5VNUr2ceYYX4qoODSUe3zb59qb0
	 z2x3QxGWDOKwtVOjOd9Ddew1PT7SAuMCvQWlcd51IlxIOjhuI/2j92teI197hjh21AdZ/
	 rsW8xto1WO+DZ3S6p4U+8vwXH7on/sY4ZiUwPLTmOOD6KZlM4xrF2NPL17xLNJ+LPo+hR
	 B0fvpI3BiYBJN7hPNdzVZongfW5czHKf4Sdc6suGC4SvclX5wKpE24Gxc/CrujswrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
	b=p12biXe/LDmXgUAJWQIBJwqakTwyor96DECa6duM5zyWOhC+vpWo2PqTVl6KQyiqZk4P
	 Ax4GUzef6WagxBoKlZFlTBqlbSCTp/A943jYTZqFR+AWoFH9MAi9ue7Mhg3RY8rt5k5mZ
	 y8q12MhxWy4T1wFBN2HDB8Fi8Y7CujVnvaNhLTFB3CkedSDn5k8zJpBRNmdeuyw9F0w7U
	 WkVu/7s5W/D6SP1oQicdZJkgAQ/BI3Ixo6DG58I4tk/ndYRpWIixuG9lPquylPWH1cmCc
	 ThXQuvPqxiBJtuMsUQXgucxbZWZSDN1LKUQPSWho9qPNF+MW412JYkfPOPyGjaFpzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i+GHZ/Un";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8899606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 19:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8899606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+GHZ/Un
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so7586705e9.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 11:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102776; x=1797707576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
        b=i+GHZ/UnaWZNNnT9UY4sutvnf0J97lFF0EZbeOq2nfClGhLUEMDfBSPGixpx03VYH1
         2e0xlvOgDYYSrqWOgjPFmUZe4ptZZFIjqCS3nyEQuHv8wRMospks25UumlbfnaGy9jVB
         s8VznIsOrGT52/SaTrcvvPdjLD0jHWtdUNBb1LNW7WAdkShf4l8crKJc5uW7qBbkT7pg
         nR53WgVejLjhESTBcM0omDLHkvZvtpGX3cClQykNIFAHCv+l81hsupev6A34ZjdTBdaZ
         T5AFeOEx6bP3YKVeIXPTgIoY0muifMFjRZ+p/1H2RgdBJgOGqrIwcveKBcTfIm8zp2/S
         7OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102776; x=1797707576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
        b=YJBluK0I2WUA2tlu+lf8cBNsBDBsVJDBtxoWcFHqFcaHUtH55QbH9KpGFDX9OFKa1U
         HQv4CjSVceyJ3kBUcDNdUnNJcntn8mmohEdErFCwwhCmWnd5LYk6fDNZkueOAIDXWOUU
         HQso2lhqQgOLnib0qCUEQ+3rUPjXIiFFHSagOv962i2XDWj3CzyWFNVBWeP+F6iyc6Hs
         V3+/X/DGCPnOBgTKuzSk1eYVN3liAxJWuFH3SI2dJ26I6NUya3TsCuKo/NzKD/yQ2PNM
         WUNlgYIayL6CpPecwxksxkAtpU8aLU2+V5B1apl1cYOKpqbkkbctXWpf/OJVhGX9mdzx
         9k+g==
X-Forwarded-Encrypted: i=1; AL+hErGIlUskvK8ZP4OAoxIWzfVpz/PWaFnxhGsmimPQsicRPaHXW186183CGpQk1Kdd5hzsjrzhD7XL8gGw1biGYya0CHF9@vger.kernel.org
X-Gm-Message-State: APuU4Z8WG+gFmfNXGp4HnGxxHAcCgpWC+5ZVYdwROmFsBksqSkilrVb3
	jwDTvtxEuScuSVuTxLdDLECJ0QI5eYJPN9E3x/ZNhcc50u15VxjpcRzu
X-Gm-Gg: AZFdTZfxKysFwkonxRwni04SX1NDnsnD8CTv5/giHJzYRBBdxPSt/3QZJQq6B2vvNbq
	Uw8STsibcV33qAh3c2dPzaX3OkfyegvLWcBPhi375zO+zINYBd8kQVT4Hgc2kdSkAgNxPI5GaY/
	iZC160mvS9ApHvIpsyk+tK2UmmQ0zPhwD89FrIYGiPvdJ3y1b55MmUKyWXXwvyBqupYypulw+K8
	JAgiefhTsoOE3FSH/zGebHhrZnxyt1ekLIZjO1+DGQmAJzQ8/m7hId46QGYb5ZWdtKZfvUZxPdN
	E8GRN+ehHxA7Q7i2Q7EylBgRWZyoRG/6m8WsSpnrB3oZMxXtfLw7OyNQ//rqbwOZz2NLxYSkSQa
	PZiHFaPl9K7Jrc/l6Pk/1UldZ03Os9PawXHc+fcRnb9rcoVk81cAAQqimyZ6DjrDtFRURnR3Q6c
	eVZmT87idjE6nktrdulBPMXBnNRdLmOBm3cKS1BcZRg9YAq0pibU/L7x82fsj/MPjV6a4dJE1ph
	ZB1/7BMp8hXyYPE054n3mafmeUqvQdWCMrEhDDCoj6zQVgRrDKaMVoRUrczmwvlVt/Er6yxb1cJ
	IAjO/yngTc5UTIegERd8It9cjWflQIdcbuZYQ9kns0YT+/ANAZXhHbrddeOw42JyaUio7Q2t5Qb
	3+eRrEw==
X-Received: by 2002:a05:600c:3b86:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bc34ce4b4cmr48913425e9.2.1797102776061;
        Sat, 12 Dec 2026 11:12:56 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b3ff60asm167969f8f.20.2026.12.12.11.12.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:12:55 -0800 (PST)
Message-ID: <a5b58b03-584c-45c5-800d-9cedc97c4b63@gmail.com>
Date: Sat, 12 Dec 2026 11:12:51 -0800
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
Subject: Re: [PATCH v2 5/5] Documentation/ABI: Add sysfs-class-amd_hsmp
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
 <20261116155147.769630-6-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-6-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/16/26 07:51, Erwan Velu wrote:

> From: Erwan Velu <e.velu@criteo.com>
>
> The per-socket HSMP attributes are only described in
> Documentation/arch/x86/amd_hsmp.rst, and have no entry in
> Documentation/ABI/.
>
> Document /sys/class/amd_hsmp/socketX/ and its attributes as the
> interface for userspace, whichever driver probed. The historical
> /sys/devices/platform/AMDI0097:0X/ and
> /sys/devices/platform/amd_hsmp/socketX/ locations keep working.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Erwan Velu <e.velu@criteo.com>


Acked-by: Carlos Bilbao <carlos.bilbao@kernel.org>


> ---
>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 ++++++++++++++++++
>   MAINTAINERS                                   |   1 +
>   2 files changed, 121 insertions(+)
>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>
> diff --git a/Documentation/ABI/testing/sysfs-class-amd_hsmp b/Documentation/ABI/testing/sysfs-class-amd_hsmp
> new file mode 100644
> index 000000000000..32da798dd2ad
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-amd_hsmp
> @@ -0,0 +1,120 @@
> +What:		/sys/class/amd_hsmp/socketX/
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	One directory per CPU socket exposing the AMD Host System
> +		Management Port (HSMP) per-socket attributes. X is the socket
> +		index, starting at 0.
> +
> +		The directory is a link to a device whose parent is the device
> +		of the driver that probed the socket, so the attributes below
> +		are the same whichever driver is in use:
> +
> +		- ACPI driver:
> +		  /sys/devices/platform/AMDI0097:0X/amd_hsmp/socketX/
> +		- plat driver:
> +		  /sys/devices/platform/amd_hsmp/amd_hsmp/socketX/
> +
> +		The historical /sys/devices/platform/AMDI0097:0X/ attributes
> +		and /sys/devices/platform/amd_hsmp/socketX/ (now a symlink to
> +		the socket device) keep working.
> +
> +		On client platforms, only smu_fw_version and protocol_version
> +		are visible.
> +
> +What:		/sys/class/amd_hsmp/socketX/metrics_bin
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Binary HSMP metrics table of the socket, as defined by
> +		struct hsmp_metric_table in arch/x86/include/uapi/asm/amd_hsmp.h.
> +
> +		Only supported with HSMP protocol version 6. On protocol version
> +		7 and later, a read returns -EOPNOTSUPP and the table must be
> +		read with the HSMP_IOCTL_GET_TELEMETRY_DATA ioctl on /dev/hsmp.
> +		lseek() is not supported, the whole table is read at once.
> +
> +What:		/sys/class/amd_hsmp/socketX/smu_fw_version
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) SMU firmware version, as "major.minor.debug".
> +
> +What:		/sys/class/amd_hsmp/socketX/protocol_version
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) HSMP interface version.
> +
> +What:		/sys/class/amd_hsmp/socketX/c0_residency_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Percentage of cores in C0 state.
> +
> +What:		/sys/class/amd_hsmp/socketX/prochot_status
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) 1 if the processor is at its thermal threshold value
> +		(PROCHOT asserted), 0 otherwise.
> +
> +What:		/sys/class/amd_hsmp/socketX/ddr_max_bw
> +What:		/sys/class/amd_hsmp/socketX/ddr_utilised_bw_input
> +What:		/sys/class/amd_hsmp/socketX/ddr_utilised_bw_perc_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) DDR bandwidth of the socket:
> +
> +		==========================	=================================
> +		ddr_max_bw			Theoretical maximum, in GB/s
> +		ddr_utilised_bw_input		Currently utilized, in GB/s
> +		ddr_utilised_bw_perc_input	Currently utilized, in percent
> +		==========================	=================================
> +
> +What:		/sys/class/amd_hsmp/socketX/mclk_input
> +What:		/sys/class/amd_hsmp/socketX/fclk_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Memory clock (mclk_input) and fabric clock (fclk_input),
> +		in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/clk_fmax
> +What:		/sys/class/amd_hsmp/socketX/clk_fmin
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Maximum (clk_fmax) and minimum (clk_fmin) frequency of
> +		the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/cclk_freq_limit_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Core clock frequency limit of the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Current active frequency limit of the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit_source
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Sources of the current active frequency limit, one name
> +		per line, among: cHTC-Active, PROCHOT, TDC limit, PPT Limit,
> +		OPN Max, Reliability Limit, APML Agent, HSMP Agent.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit_source_raw
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Sources of the current active frequency limit, as a
> +		hexadecimal bitmask (e.g. "0x0003"). Bits 0 to 7 are, in order:
> +		cHTC-Active, PROCHOT, TDC limit, PPT Limit, OPN Max, Reliability
> +		Limit, APML Agent, HSMP Agent. The bit assignment comes from the
> +		HSMP specification: new sources are only appended.
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ccbcdc0799b9..1e23f4e5c902 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1193,6 +1193,7 @@ M:	Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>
>   R:	Carlos Bilbao <carlos.bilbao@kernel.org>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> +F:	Documentation/ABI/testing/sysfs-class-amd_hsmp
>   F:	Documentation/arch/x86/amd_hsmp.rst
>   F:	arch/x86/include/asm/amd/hsmp.h
>   F:	arch/x86/include/uapi/asm/amd_hsmp.h
