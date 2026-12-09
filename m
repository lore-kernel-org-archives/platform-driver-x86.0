Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775643;
	b=YYxRIdH7YJj134OBIjgBFg59J09jGqmo7XJV5REbSNQ2M2e/tPMJztdlVsbLQu/2xIcF
	 UF+7lqBC2FeV+cjhuEfSiycJma1yhbE627DjR5avO7WQXcxqgckJzx6QhO1sk9VpeHt4M
	 S9qlRp1BX6sqDtOow4V+Bz5TDdKaEjE3TS4QnD6HOV9uqaUdWLs0e7hvQBS8LNcJHuleH
	 ty+pLIRGFAekW+czLaSs+TANS94UL0TuK4n/tSi4Z23VQri3wS+fwfvCXGJ9YRBapMUYl
	 /8Or+set0T6mvHz+GoLswdB7xgiNKVjaMR0C6N8plVuF7B23me3GanuOi0Yt8j5OJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=oXqTQjw8EEGCdOZ+Pl9bLs9dm1nlZBo9bzX/XjX1GIU=;
	b=ZnxOqr68MzFl76tV2c3FWPEt50WNnrVUCGZBNy69CjOK4GN6gpN55g67KvLmBWcsmvXt
	 x00ZsuI0Za1LEOGKt4tTrIpkqjvuOmSvDy4sF1uW5/lUlvSfgvxDIh3ykESZtRF56ZRzV
	 wRwIoRwHovOB0H0VQS1k74lkzYyIuC0KUnxUr1S+xD9QwKWcUtSNAn1NcbhDXzBdUM8en
	 sp0G3F9Z/kdgeeoDczWk4AsPpxayxWkh68YhWvYY9bl12pY5a+IMQ519UwIV9kbTnrP6W
	 8TjPgOPaq2anG65MOm9ewMa7+DqVRkULpQ6u6PcParTUuvWy2VyfO1BeaiSwTqQLemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MrQBwx59;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7DD606A32F;
	Wed,  9 Dec 2026 00:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MrQBwx59
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796775643; x=1828311643;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=oXqTQjw8EEGCdOZ+Pl9bLs9dm1nlZBo9bzX/XjX1GIU=;
  b=MrQBwx59CBOUB3auCvjhn7q+MzdFnuktW0blRmAldRBIKjyOoAG6DIPC
   h1YPRvFSUYcxcemcbcDsRZoEPuDUHl3i3EiA2TFXKW3jbtlyv9sPF/UvR
   tAvXTutaHjY2nJsw9RS4Cu28Ewt84CSjgoMc8s09+2XHrsM5zI6pms+Nq
   kGB0DoI9VplSkqySxJo09a5a4OSFhtUAtrzUhhBWRgQ3SpyzQaf3blxfj
   TApa0WcCstRZAsqM7tyXfCgfjK6jIbhiRBHgueDi7UU73VMa0f0My28Zi
   StMKMzkVSZKWOmJkuY8wqfAxDNtGu9Gdzc0N8NyXZFGQuqwhdVdzuiuHU
   Q==;
X-CSE-ConnectionGUID: oV1ABrawRUGERBK1PykKGg==
X-CSE-MsgGUID: XoWabEcfRCKYuBfb0biR3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5741308"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5741308"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:20:42 -0800
X-CSE-ConnectionGUID: R04spMeoQIGNBxHHVNReFQ==
X-CSE-MsgGUID: WfcvvQ8ySGSzveQGweb79w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17092603"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.204])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:20:38 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 9 Dec 2026 02:20:35 +0200 (EET)
To: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
cc: "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
    "hansg@kernel.org" <hansg@kernel.org>, 
    "Rodrigues, Filipe" <filipe.rodrigues@hp.com>, 
    "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
    "prasanth.ksr@dell.com" <prasanth.ksr@dell.com>, 
    "mpearson-lenovo@squebb.ca" <mpearson-lenovo@squebb.ca>, 
    "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>
Subject: Re: [PATCH 2/3] platform/x86: hp-bioscfg: Add EpSC bootlog evidence
 interface
In-Reply-To: <LV3PR84MB347704C89E80AE1561C3DEE7F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Message-ID: <3288d6bc-0177-8e04-db5a-2541afe87fa3@linux.intel.com>
References: <LV3PR84MB347704C89E80AE1561C3DEE7F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 9 Dec 2026, Pinheiro, Endrigo wrote:

> From: Endrigo Pinheiro <endrigo.pinheiro@hp.com>
> 
> HP EpSC bootlog evidence is served through the BIOS WMI method that the
> driver already uses for its queries (command 0x20018 with a 32-byte
> nonce), but nothing exposes it to userspace on Linux, while Windows
> reaches it through WMI.
> 
> Add a root-only epsc_evidence binary attribute to the firmware-attributes
> device. Writing a 32-byte nonce and reading the file back returns the
> evidence the EpSC produced for that nonce. Document the new file in the
> firmware-attributes ABI.
> 
> Tested on an HP ZBook Ultra G1a.
> 
> Link: https://h20195.www2.hp.com/v2/GetDocument.aspx?docname=4AA8-5831ENW
> Signed-off-by: Endrigo Pinheiro <endrigo.pinheiro@hp.com>
> ---
>  .../testing/sysfs-class-firmware-attributes   | 15 +++
>  drivers/platform/x86/hp/hp-bioscfg/Makefile   |  1 +
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  4 +
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  4 +
>  .../x86/hp/hp-bioscfg/epsc-evidence.c         | 97 +++++++++++++++++++
>  5 files changed, 121 insertions(+)
>  create mode 100644 drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Documentation/ABI/testing/sysfs-class-firmware-attributes
> index 40e35fe97..e5474467a 100644
> --- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
> +++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
> @@ -495,3 +495,18 @@ Description:
>  		log entry size identifies audit log size for the current BIOS version.
>  		The current size is 16 bytes but it can be up to 128 bytes long in future BIOS
>  		versions.
> +
> +What:		/sys/class/firmware-attributes/*/epsc_evidence
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	"Endrigo Pinheiro" <endrigo.pinheiro@hp.com>
> +Description:
> +		'epsc_evidence' is a root-only binary file that returns the bootlog
> +		evidence produced by the HP Endpoint Security Controller (EpSC).
> +
> +		Write a 32-byte nonce to the file, then seek to offset 0 and read it
> +		back. The read returns the 645-byte evidence structure that the EpSC
> +		generated for that nonce. Writes of any other size fail with
> +		-EINVAL and reading before a nonce was written fails with -ENODATA.
> +		If the BIOS does not support the query, the read fails with -EOPNOTSUPP;
> +		other BIOS errors are returned as -EINVAL, -EACCES or -EIO.
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/Makefile b/drivers/platform/x86/hp/hp-bioscfg/Makefile
> index 7d23649b3..7111a7272 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/Makefile
> +++ b/drivers/platform/x86/hp/hp-bioscfg/Makefile
> @@ -8,4 +8,5 @@ hp-bioscfg-y := bioscfg.o	\
>  	passwdobj-attributes.o	\
>  	spmobj-attributes.o	\
>  	string-attributes.o	\
> +	epsc-evidence.o		\
>  	surestart-attributes.o
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> index 1ef0388b6..c09cf1bb6 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -1123,6 +1123,10 @@ static int __init hp_init(void)
>  	if (ret)
>  		pr_debug("Failed to populate sure start object type attribute\n");
>  
> +	ret = hp_populate_epsc_evidence();
> +	if (ret)
> +		pr_warn("Failed to create EpSC evidence file\n");
> +
>  	return 0;
>  
>  err_release_attributes_data:
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> index 43bd1fc2e..f4c9a80a8 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> @@ -85,6 +85,7 @@ enum hp_wmi_command {
>  	HPWMI_SURESTART		= 0x20006,
>  	HPWMI_GM		= 0x20008,
>  	HPWMI_SECUREPLATFORM	= 0x20010,
> +	HPWMI_GET_DEVICE_IDENTITY = 0x20018,
>  };
>  
>  struct bios_return {
> @@ -467,6 +468,9 @@ int hp_wmi_set_bios_setting(u16 *input_buffer, u32 input_size);
>  int hp_wmi_perform_query(int query, enum hp_wmi_command command,
>  			 void *buffer, u32 insize, u32 outsize);
>  
> +/* EpSC evidence */
> +int hp_populate_epsc_evidence(void);
> +
>  /* Sure Start attributes */
>  void hp_exit_sure_start_attributes(void);
>  int hp_populate_sure_start_data(struct kobject *attr_name_kobj);
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c b/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c
> new file mode 100644
> index 000000000..7b64cc9cf
> --- /dev/null
> +++ b/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c
> @@ -0,0 +1,97 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * EpSC bootlog evidence interface for use with hp-bioscfg driver.
> + *
> + * Writing a 32-byte nonce to epsc_evidence and reading the file back returns
> + * the evidence the HP Endpoint Security Controller produced for that nonce.
> + *
> + * Copyright (c) 2026 HP Development Company, L.P.
> + */
> +
> +#include "bioscfg.h"

Please add proper includes for things used in this file, not a local one 
that pulls them indirectly.

> +
> +#define EPSC_NONCE_SIZE		32
> +#define EPSC_INPUT_PREFIX	0x01
> +#define EPSC_EVIDENCE_MAX	645
> +#define EPSC_QUERY_OUT_SIZE	1024

SZ_* + header.

> +
> +static DEFINE_MUTEX(epsc_mutex);

All locks must document what they protect.

> +static u8 epsc_nonce[EPSC_NONCE_SIZE];
> +static bool epsc_nonce_set;
> +static u8 epsc_evidence[EPSC_EVIDENCE_MAX];
> +static size_t epsc_evidence_len;

All these including the mutex belong to a priv structure?

> +
> +static ssize_t epsc_evidence_write(struct file *filp, struct kobject *kobj,
> +				   const struct bin_attribute *attr, char *buf,
> +				   loff_t off, size_t count)
> +{
> +	if (off || count != EPSC_NONCE_SIZE)
> +		return -EINVAL;
> +
> +	mutex_lock(&epsc_mutex);
> +	memcpy(epsc_nonce, buf, EPSC_NONCE_SIZE);
> +	epsc_nonce_set = true;
> +	epsc_evidence_len = 0;
> +	mutex_unlock(&epsc_mutex);
> +
> +	return count;
> +}
> +
> +static ssize_t epsc_evidence_read(struct file *filp, struct kobject *kobj,
> +				  const struct bin_attribute *attr, char *buf,
> +				  loff_t off, size_t count)
> +{
> +	u8 *query;
> +	ssize_t ret;
> +
> +	mutex_lock(&epsc_mutex);
> +
> +	if (!epsc_nonce_set) {
> +		ret = -ENODATA;
> +		goto out;

Use guard() to avoid need to do unlock separately. It will cleanup your 
code flow.

> +	}
> +
> +	/* The query runs once per nonce so that paged reads stay consistent. */
> +	if (!epsc_evidence_len) {
> +		query = kzalloc(EPSC_QUERY_OUT_SIZE, GFP_KERNEL);

You can use __free() to avoid having to play reverse logic tricks with 
return value below.

With __free() also declare variable on this line, not up in the local 
variables block. Remember to also keep call and it's error handling 
without a blank line in between (there's a temptation to add the blank 
line in this case).

> +		if (!query) {
> +			ret = -ENOMEM;
> +			goto out;

> +		}
> +
> +		query[0] = EPSC_INPUT_PREFIX;
> +		memcpy(query + 1, epsc_nonce, EPSC_NONCE_SIZE);
> +		ret = hp_wmi_perform_query(0, HPWMI_GET_DEVICE_IDENTITY, query,
> +					   1 + EPSC_NONCE_SIZE,
> +					   EPSC_QUERY_OUT_SIZE);
> +		if (!ret) {

Please handle errors first. Wtih guard() + __free(), you can return right 
away.

> +			memcpy(epsc_evidence, query, EPSC_EVIDENCE_MAX);
> +			epsc_evidence_len = EPSC_EVIDENCE_MAX;
> +		}
> +		kfree(query);
> +		if (ret) {
> +			ret = ret < 0 ? ret : -EIO;
> +			goto out;
> +		}
> +	}
> +
> +	if (off >= epsc_evidence_len) {
> +		ret = 0;
> +		goto out;
> +	}
> +
> +	ret = min_t(size_t, count, epsc_evidence_len - off);
> +	memcpy(buf, epsc_evidence + off, ret);
> +out:
> +	mutex_unlock(&epsc_mutex);
> +	return ret;
> +}
> +
> +static const struct bin_attribute epsc_evidence_attr =
> +	__BIN_ATTR(epsc_evidence, 0600, epsc_evidence_read, epsc_evidence_write,
> +		   EPSC_EVIDENCE_MAX);
> +
> +int hp_populate_epsc_evidence(void)
> +{
> +	return device_create_bin_file(bioscfg_drv.class_dev, &epsc_evidence_attr);
> +}
> 

-- 
 i.

