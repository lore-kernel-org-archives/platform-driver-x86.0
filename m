Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992128;
	b=wk0mKIn20cCN+MhZpTzjAInGvaeI4c9dc4235zB4LTalhbJSO8ElEcii4lA8NxpOQnB2
	 kMd8JZeLPA/rAUAZ12diy7TWjsitBzDfGzAolofU1cNoC6ce+6VmhtBugVQFlX5+bqx5U
	 LXLvOjFMdd3SwVa3HX3/3BxNBsfELMjL3vI1UGJI2LX0HJ33xckRJr8JczJe5EMGr9lF5
	 NKq/+lgSPwu0hY3q/1KAuHa/gAi1fejwbeK/8M81BXLXGvRxxj0wi8hknoMzorwwqWY8b
	 jIrJJsX8Dj2OKeaM51rgjFbI6VLpkqCWZMWzDc6ixb6Ne54RrGusUbC1cqmucV+779g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992128;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=AizYR4eBNRN/vCpY3oxrYmNr3ZnnuzPKoTWENz3ouw4=;
	b=ZkVK9t3ZW7D5S+XWgrakfqfJYuTBwMMrgenwcNyPX8fNWvlmAHsJEQjfnV7yqI4OnAVo
	 bzm4nVYWahrP+WGQDf0isuTnf77RzSHTIoZT6A8yOpN6l1JB90+xiKnVh6d7zEAVSQVfI
	 +n55sIFynsywCZ0/MkugoHNTs9N3dAcCMzvJRLhz70RyA1ljMheLDKM7RRY4pWzL/Cbr/
	 PakvV0RV1m+dwRtKcswmhi4QfKNlBpW7D9PY2pv6jCZ9427I0A2w9hOJD62ka8UWOELxO
	 gopQEZhM4k8Q2jmhZEZyrhz+PlxVj/Ph4GtMlDnFGF7AVya5Q8ccFWLyVQU4lUpb27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MC9QhhIo;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4FB606A338;
	Fri, 11 Dec 2026 12:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4FB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MC9QhhIo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992128; x=1828528128;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=AizYR4eBNRN/vCpY3oxrYmNr3ZnnuzPKoTWENz3ouw4=;
  b=MC9QhhIowIbKHm4gAnK/byiaHKSS0hNKNRD1QN+lggXuGPfvUEbIrIvP
   sypLEHcHeVIXR/FGRQBA3I/yl+Sk1XcluipXzumb7UeaAw4EzRmOQtEx8
   Wt4UYTfIWOe/S+flNRZLZ97qhxLFbA48mD53jtQZC+1eo2DZrapEpmmW1
   VvSebzIuzQx/m9proYAhhZwcK6/cmIMp3PnFKbitZH70v5n3361em1002
   mLrBYiYZ3ecsYsvkQ0/5QlI8ZELWF39lEdHRJbKtejl1h1CFDwURNp+S1
   vDxjJsQ4HXa0LTladLc3oGYP4rTMdZD45Oa12YDz1fEiqY7Z2bwh0OzQj
   Q==;
X-CSE-ConnectionGUID: HFCd4ROXSJ2N/XccAiFqkA==
X-CSE-MsgGUID: DTzbjtlvSeug/Wt0MX037A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6019691"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6019691"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:28:47 -0800
X-CSE-ConnectionGUID: gmpvH19+Rf2cTr8rPZ7FdQ==
X-CSE-MsgGUID: pokTEX6PQXeRDO7sWPVYdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15859556"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:28:45 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 14:28:40 +0200 (EET)
To: "David E. Box" <david.e.box@linux.intel.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 4/6] platform/x86/intel/vsec: Validate discovery table
 bounds against the BAR
In-Reply-To: <20261031012939.377995-5-david.e.box@linux.intel.com>
Message-ID: <8a30f946-45c5-8f16-e9d0-a37a8ab80157@linux.intel.com>
References: <20261031012939.377995-1-david.e.box@linux.intel.com> <20261031012939.377995-5-david.e.box@linux.intel.com>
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

On Fri, 30 Oct 2026, David E. Box wrote:

> The DVSEC/VSEC table offset, entry size, and entry count are read from
> device configuration space, but the resulting resource ranges were never
> checked against the BAR they claim to reside in. A device reporting a
> large offset could produce resources outside its BAR, pointing at unmapped
> physical address gaps or MMIO belonging to other devices.
> 
> Additionally, INTEL_DVSEC_TABLE_BAR() masks the table register to three
> bits, so tbir may be 6 or 7 even though only BARs 0-5 are valid. Those
> values silently selected the ROM BAR or a bridge resource slot.
> 
> Reject headers whose tbir (bar index) is out of range or whose BAR is not a
> populated memory BAR, and any discovery table resource that does not fit
> within that BAR. These rejections cause the capability to not be
> registered, so log them as warnings.
> 
> The PMT drivers also map ranges built from discovery data, but they only
> receive the resolved discovery table resources and cannot tell which BAR
> those came from. Record the discovery BAR index in struct
> intel_vsec_device, along with whether the tables are BAR relative at all,
> and export intel_vsec_check_bar_resource() to check a resource against a
> given BAR.
> 
> Fixes: a3c8f906ed5f ("platform/x86/intel: Move intel_pmt from MFD to Auxiliary Bus")
> Assisted-by: LLM
> Signed-off-by: David E. Box <david.e.box@linux.intel.com>
> ---
>  drivers/platform/x86/intel/vsec.c | 93 +++++++++++++++++++++++++++++--
>  include/linux/intel_vsec.h        |  8 +++
>  2 files changed, 96 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/platform/x86/intel/vsec.c b/drivers/platform/x86/intel/vsec.c
> index 380d8231549f..4395663d8edd 100644
> --- a/drivers/platform/x86/intel/vsec.c
> +++ b/drivers/platform/x86/intel/vsec.c
> @@ -104,6 +104,76 @@ static bool intel_vsec_supported(u16 id, unsigned long caps)
>  	}
>  }
>  
> +/* Return the resource of a populated memory BAR, or NULL if there is none */
> +static const struct resource *intel_vsec_mem_bar(struct pci_dev *pdev,
> +						 unsigned int bar)
> +{
> +	if (bar >= PCI_STD_NUM_BARS)
> +		return NULL;
> +
> +	if (!(pci_resource_flags(pdev, bar) & IORESOURCE_MEM))

Resource type is not defined using bits but is a field so this is wrong, 
but you can use pci_resource_is_mem().

-- 
 i.


> +		return NULL;
> +
> +	return pci_resource_n(pdev, bar);
> +}
> +
> +/**
> + * intel_vsec_check_bar_resource() - Check a resource lies within a PCI BAR
> + * @intel_vsec_dev: vsec device the resource was derived from
> + * @bar:            index of the BAR the device places @res in
> + * @res:            resource to check
> + *
> + * Discovery table locations and the tables they reference are read from the
> + * device, so ranges built from them must be checked against the BAR they
> + * claim to live in before being mapped. For a resource in the same BAR as
> + * the discovery tables, pass @intel_vsec_dev->tbir as @bar.
> + *
> + * Return: 0 if @res is within BAR @bar or the device's tables are not BAR
> + * relative, -EINVAL if @bar is not a valid memory BAR or @res is outside it.
> + */
> +int intel_vsec_check_bar_resource(struct intel_vsec_device *intel_vsec_dev,
> +				  unsigned int bar, const struct resource *res)
> +{
> +	const struct resource *bar_res;
> +
> +	/* ACPI tables are read from _DSD, and a supplied base is not BAR relative */
> +	if (!intel_vsec_dev->bar_relative)
> +		return 0;
> +
> +	bar_res = intel_vsec_mem_bar(to_pci_dev(intel_vsec_dev->dev), bar);
> +	if (!bar_res || !resource_contains(bar_res, res))
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(intel_vsec_check_bar_resource, "INTEL_VSEC");
> +
> +/*
> + * For DVSEC/VSEC discovery the table location is read from device config
> + * space. Check that it names a memory BAR the tables can be checked against.
> + */
> +static int intel_vsec_check_table_bar(struct device *dev,
> +				      const struct intel_vsec_header *header,
> +				      const struct intel_vsec_platform_info *info,
> +				      bool *bar_relative)
> +{
> +	*bar_relative = false;
> +
> +	/* Not BAR relative: ACPI tables come from _DSD, or a base was supplied */
> +	if (info->src == INTEL_VSEC_DISC_ACPI || info->base_addr || !dev_is_pci(dev))
> +		return 0;
> +
> +	if (!intel_vsec_mem_bar(to_pci_dev(dev), header->tbir)) {
> +		dev_warn(dev, "BAR %u is not a valid memory BAR for header id %d\n",
> +			 header->tbir, header->id);
> +		return -EINVAL;
> +	}
> +
> +	*bar_relative = true;
> +
> +	return 0;
> +}
> +
>  static void intel_vsec_remove_aux(void *data)
>  {
>  	auxiliary_device_delete(data);
> @@ -297,7 +367,8 @@ static int intel_vsec_add_dev(struct device *dev, struct intel_vsec_header *head
>  	struct resource *tmp;
>  	struct device *parent;
>  	unsigned long quirks = info->quirks;
> -	int i;
> +	bool bar_relative;
> +	int i, ret;
>  
>  	if (info->parent)
>  		parent = info->parent;
> @@ -317,16 +388,23 @@ static int intel_vsec_add_dev(struct device *dev, struct intel_vsec_header *head
>  		return -EINVAL;
>  	}
>  
> +	if (quirks & VSEC_QUIRK_TABLE_SHIFT)
> +		header->offset >>= TABLE_OFFSET_SHIFT;
> +
> +	ret = intel_vsec_check_table_bar(dev, header, info, &bar_relative);
> +	if (ret)
> +		return ret;
> +
>  	intel_vsec_dev = kzalloc_flex(*intel_vsec_dev, resource, header->num_entries);
>  	if (!intel_vsec_dev)
>  		return -ENOMEM;
>  
>  	intel_vsec_dev->num_resources = header->num_entries;
> +	intel_vsec_dev->dev = dev;
> +	intel_vsec_dev->tbir = header->tbir;
> +	intel_vsec_dev->bar_relative = bar_relative;
>  	res = intel_vsec_dev->resource;
>  
> -	if (quirks & VSEC_QUIRK_TABLE_SHIFT)
> -		header->offset >>= TABLE_OFFSET_SHIFT;
> -
>  	/*
>  	 * The DVSEC/VSEC contains the starting offset and count for a block of
>  	 * discovery tables. Create a resource array of these tables to the
> @@ -344,6 +422,12 @@ static int intel_vsec_add_dev(struct device *dev, struct intel_vsec_header *head
>  		tmp->end = tmp->start + (header->entry_size * sizeof(u32)) - 1;
>  		tmp->flags = IORESOURCE_MEM;
>  
> +		if (intel_vsec_check_bar_resource(intel_vsec_dev, header->tbir, tmp)) {
> +			dev_warn(dev, "Discovery table %d for header id %d exceeds BAR %u\n",
> +				 i, header->id, header->tbir);
> +			return -EINVAL;
> +		}
> +
>  		/* Check resource is not in use */
>  		if (!request_mem_region(tmp->start, resource_size(tmp), ""))
>  			return -EBUSY;
> @@ -351,7 +435,6 @@ static int intel_vsec_add_dev(struct device *dev, struct intel_vsec_header *head
>  		release_mem_region(tmp->start, resource_size(tmp));
>  	}
>  
> -	intel_vsec_dev->dev = dev;
>  	intel_vsec_dev->quirks = info->quirks;
>  	intel_vsec_dev->base_addr = info->base_addr;
>  	intel_vsec_dev->priv_data = info->priv_data;
> diff --git a/include/linux/intel_vsec.h b/include/linux/intel_vsec.h
> index 8686e79c4f75..feb4420617bc 100644
> --- a/include/linux/intel_vsec.h
> +++ b/include/linux/intel_vsec.h
> @@ -160,6 +160,10 @@ struct intel_vsec_platform_info {
>   * @quirks:        specified quirks
>   * @base_addr:     base address of entries (if specified)
>   * @cap_id:        the enumerated id of the vsec feature
> + * @tbir:          PCI BAR index of the discovery tables. Valid only when
> + *                 @bar_relative is set
> + * @bar_relative:  discovery tables are located in PCI BAR @tbir. Not set for
> + *                 ACPI discovery or a supplied base address
>   * @resource:      PCI discovery resources (BAR windows), one per discovery
>   *                 instance. Valid only when @src == INTEL_VSEC_DISC_PCI
>   */
> @@ -176,6 +180,8 @@ struct intel_vsec_device {
>  	unsigned long quirks;
>  	u64 base_addr;
>  	unsigned long cap_id;
> +	u8 tbir;
> +	bool bar_relative;
>  	struct resource resource[] __counted_by(num_resources);
>  };
>  
> @@ -219,6 +225,8 @@ struct pmt_feature_group {
>  int intel_vsec_add_aux(struct device *parent,
>  		       struct intel_vsec_device *intel_vsec_dev,
>  		       const char *name);
> +int intel_vsec_check_bar_resource(struct intel_vsec_device *intel_vsec_dev,
> +				  unsigned int bar, const struct resource *res);
>  
>  static inline struct intel_vsec_device *dev_to_ivdev(struct device *dev)
>  {
> 
