Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992213;
	b=twHojMeMALwmwmcSoaBRzGdKT8ucY/2c7jR+8npJeKyIUH7VbH6LAW6ij2Dvb50SgW1h
	 luf6CGcoym07EvazEm0qWxGbKRRqMlliApSVKmg0bGRE5AHtZXBqyh0RvMqrWjB5yi/9N
	 rtvR4M4tC5SeZjjQuLPveRnRt3v9JNzKS2orC+qcvER3WlNLqN2dCO+fO7WHrOXTV+YzD
	 0qOM3CV4P0hZKmtO3/ziOlnuQEMHm79LJU3hPJmwjI0c+FF3V/UCqOfb1S+LcPcKiiEH8
	 15NfEjiip0vfcRsOFPhLpVX2+1KVSfOOLyfmBXm2tJQAI1WraqSvdhl84djds8p6tlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992213;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Do4w+wW0Zfoi8jvOsneLAYlARq5HuziVCvDTiwskxBk=;
	b=os4nUsg/jqJBSHTLV2QV8aiqHcU+5uiFeFekhxwZOXts2jg6g4FS9bkcUg33zLv7+l30
	 cvkvOnIG1hSoxp1sKelpsLrwM/9NENMa2wJBGEs9m7hmBEzdEVZIIMGCiaPehGRq2aXs2
	 fbMqLJdQzhecE5PWGNBUos6CoUEPcPJEC2Vh5c1bV9ZwbrWlSUt0lvdpinZ0uXfM+BTwl
	 K+A6XxZUxkqQoZZMFKIdwazWW3LL8K5CnJSwaUw2QRYJhUwvxRBkA/ZyRHRV6LqPlfuXg
	 Hs2/RiDVkzKehkR6EIQQ9Rj1Zqi0h2OZBTbmFqtLs5724UDQiy+T2dS6y+CvumWmUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NpFs5BRf;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29624606A329;
	Fri, 11 Dec 2026 12:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29624606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NpFs5BRf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992213; x=1828528213;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Do4w+wW0Zfoi8jvOsneLAYlARq5HuziVCvDTiwskxBk=;
  b=NpFs5BRfgBlKhCyTqtiE5J/DfWdZIBl7CAwBfHS0WiAVUjPoV0uhScnp
   n2pAnM7foUSx5XiLdTEhj+SDgeT1aghMvDRrNFu3xo+bmGy1DXqAZl4rL
   OJqDdIZpLNO/BmRrsiCuX/JPAGgH98sA4S2bJqrb2MB6d3AJeB/5bRWzZ
   aTgPaKH0588cIH0+VsrJs9H2WHLsgQ71d44bqmJ58ZgtuxjP7fGJ6l7nB
   OEjKcIxTijq4AE1HI/ziDFyikaiIpuDJsbepye+MsOmpWkncYpgf9tc9Q
   rT07ChEAzulsOz/cmpw3aRDi1fgAA0gW2TJFUNVEhVg283Iv+CmvcSm1T
   Q==;
X-CSE-ConnectionGUID: h0ENbluoTxqGJhhuhWltug==
X-CSE-MsgGUID: pRFUKlyQQ+Ws246VlvevhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5991156"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5991156"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:30:13 -0800
X-CSE-ConnectionGUID: 4Y8ZKQ3jQSiu7SfyB33OBA==
X-CSE-MsgGUID: Z/kjImhBS02UZnDDbN3Viw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15735327"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:30:10 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 14:30:06 +0200 (EET)
To: "David E. Box" <david.e.box@linux.intel.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 5/6] platform/x86/intel/pmt/discovery: Validate feature
 table against the BAR
In-Reply-To: <20261031012939.377995-6-david.e.box@linux.intel.com>
Message-ID: <ceb93286-170a-393e-3df8-c83a0b6a5ced@linux.intel.com>
References: <20261031012939.377995-1-david.e.box@linux.intel.com> <20261031012939.377995-6-david.e.box@linux.intel.com>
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

> For ACCESS_LOCAL features, the feature table resource is built from the
> discovery table's offset and size fields, which are both read from the
> device. The offset is a 32-bit value applied past the end of the discovery
> region and the size is a 16-bit dword count, yet the resulting range is
> never checked against the BAR the discovery table lives in. A malicious or
> broken device can therefore direct the driver to map and read MMIO outside
> of its BAR.
> 
> Use intel_vsec_check_bar_resource() to reject feature tables that do not
> fit within the discovery BAR recorded by the vsec driver before mapping
> them.
> 
> Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
> Signed-off-by: David E. Box <david.e.box@linux.intel.com>
> ---
>  drivers/platform/x86/intel/pmt/discovery.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/x86/intel/pmt/discovery.c
> index 24ba7211e59d..6717121dc6f2 100644
> --- a/drivers/platform/x86/intel/pmt/discovery.c
> +++ b/drivers/platform/x86/intel/pmt/discovery.c
> @@ -376,6 +376,7 @@ static int
>  pmt_feature_get_feature_table(struct pmt_features_priv *priv,
>  			      struct feature *feature,
>  			      struct feature_discovery_table *disc_tbl,
> +			      struct intel_vsec_device *ivdev,
>  			      struct resource *disc_res)
>  {
>  	struct feature_table *feat_tbl = &feature->table;
> @@ -404,6 +405,10 @@ pmt_feature_get_feature_table(struct pmt_features_priv *priv,
>  		 */
>  		res = DEFINE_RES_MEM(disc_res->end + disc_tbl->offset + 1,
>  				     disc_tbl->size * sizeof(u32));
> +
> +		if (intel_vsec_check_bar_resource(ivdev, ivdev->tbir, &res))
> +			return dev_err_probe(priv->dev, -EINVAL,
> +					     "Feature table %pR outside of BAR\n", &res);

Braces.

>  		break;
>  
>  	default:
> @@ -494,7 +499,7 @@ static int pmt_features_discovery(struct pmt_features_priv *priv,
>  	if (ret)
>  		return ret;
>  
> -	ret = pmt_feature_get_feature_table(priv, feature, &disc_tbl, disc_res);
> +	ret = pmt_feature_get_feature_table(priv, feature, &disc_tbl, ivdev, disc_res);
>  	if (ret)
>  		return ret;
>  
> @@ -653,3 +658,4 @@ MODULE_AUTHOR("David E. Box <david.e.box@linux.intel.com>");
>  MODULE_DESCRIPTION("Intel PMT Discovery driver");
>  MODULE_LICENSE("GPL");
>  MODULE_IMPORT_NS("INTEL_PMT");
> +MODULE_IMPORT_NS("INTEL_VSEC");
> 

-- 
 i.

