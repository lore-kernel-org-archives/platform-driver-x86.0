Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992171;
	b=e+c3zMBaRQKXy1z33Mx5AzX9KI/cD6PEn5xJp7pBfNRhMlEZ2X0HDZPcRYqBeWxFCE5g
	 40//oKcBf1EGRX0c4MVPajYz6xjn5410imaG0Bk5SXzWyus6d8s/SH/NtY6y3FsNAQzNm
	 Nu/CvQYNQSRBu6/tUBElvbC5dCHtXHFR6c6sf7YB9pBsoettb6Yo0i0LYhre2pLQXctOJ
	 7IoTI/atbUpDyfmlzRhIqAeQzVFHwC3yxMOIKX7NNTJ5iTJ46J1UMRYXEQYqlCiN3GvFH
	 dS/U2wV1ATXjqvm6wYkdZUvFQ2A1LeaWXPVc8InRjfVOdySs8Eo92vTaEKGQLHl0A/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=1rcc8kESWrb28OoQMbsj0Bj16p839+BlKkGEeT9fzS0=;
	b=s+umdI6YpJgyPKC1X9FiU6FOeFZIY50ZdbOOkjt4dvDyESAH5V8KBzXghOYXHUckeewc
	 ewcxtTTr/JCXMUXN90AHSeLhRU7bzU45elRK8siFt8lYG9yBOnU+7qTBX7Q/mYo9ubzko
	 e1QlNgQvJeu2NI5K0UBt58lpkOyBi8Lt8DLcE991Twqdull8VyvgU01GR8jMJFBj2TwBw
	 mFr5YYtLbTM3NlEJ2ES3PGtmzFjfpVyLcfJpnSLoNzy8dMjUF0TmdcVb/RnJEYh6Yk8wL
	 OoWFwh6yDaEIp0FfDpDAtFcUfdLHsGCvp2IyD8VqHZ3Ik7mOMLe9uTFPR3xN82Up3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdYH8tiI;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7575D606A325;
	Fri, 11 Dec 2026 12:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7575D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdYH8tiI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992172; x=1828528172;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=1rcc8kESWrb28OoQMbsj0Bj16p839+BlKkGEeT9fzS0=;
  b=FdYH8tiIauVUSW0qdLs9KUNS5m2Msfx93j8evGb4eGJYV4G/SKhH5xOB
   5pnsdRtl/EAyXhlOISSMzI2eqjMMMzuFz9NtP4/A6qdKVoB8n6X323v8R
   5xtRpQKpJgpdCJpXnPQLo4QEyequrENyMyPsqcP24Ovp5+FrQZoLLOSEz
   Wxi7nEaNyQuFl246kTO37RO7z1f20iU+Dy/j0GwndKgkiJy/dIG34PrNi
   wYEIJMqyZGuuU67oL6I8kiyDnVvxEdzzeVLNStyYNaW5KlnJ0v7KZXmHH
   sE4iP3aUWfjfRLhk6D38eeMylVfKzo4/iY/Hub+rgkEtJF2Kq0yPm+iAx
   w==;
X-CSE-ConnectionGUID: I1TjKbeYSgqwLO1+eCLGdw==
X-CSE-MsgGUID: 7sH8grQ5SrmBo0qwMtoW8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6083974"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6083974"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:29:32 -0800
X-CSE-ConnectionGUID: wRMojYLCTE2lYk6vbK1oBQ==
X-CSE-MsgGUID: Ywp9z+/lR8yfq0GLSGabig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7349908"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:29:29 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 14:29:24 +0200 (EET)
To: "David E. Box" <david.e.box@linux.intel.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/6] platform/x86/intel/pmt/discovery: Avoid WARN for
 malformed tables
In-Reply-To: <20261031012939.377995-3-david.e.box@linux.intel.com>
Message-ID: <5ce955ff-63e0-b764-37f8-b85ed8b32733@linux.intel.com>
References: <20261031012939.377995-1-david.e.box@linux.intel.com> <20261031012939.377995-3-david.e.box@linux.intel.com>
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

> The feature table contents are supplied by the device, so an invalid table
> size is an expected probe error. WARN() is not appropriate for malformed
> device data because systems with panic_on_warn set will panic.
> 
> Use dev_err_probe() instead. This preserves the diagnostic and -EINVAL
> return while being a better fit for the probe failure path.
> 
> Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
> Signed-off-by: David E. Box <david.e.box@linux.intel.com>
> ---
>  drivers/platform/x86/intel/pmt/discovery.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/x86/intel/pmt/discovery.c
> index 47a4def6e6b9..143d2b3be562 100644
> --- a/drivers/platform/x86/intel/pmt/discovery.c
> +++ b/drivers/platform/x86/intel/pmt/discovery.c
> @@ -440,8 +440,9 @@ pmt_feature_get_feature_table(struct pmt_features_priv *priv,
>  	size = sizeof(*header) + FEAT_ATTR_SIZE(header->attr_size) +
>  	       PMT_GUID_SIZE(header->num_guids);
>  	res_size = resource_size(&res);
> -	if (WARN(size > res_size, "Bad table size %zu > %pa", size, &res_size))
> -		return -EINVAL;
> +	if (size > res_size)
> +		return dev_err_probe(priv->dev, -EINVAL,
> +				     "Bad table size %zu > %pa\n", size, &res_size);

As you need to respin this series, please add the braces here too as this 
is multiline construct, even if it's just one statement.

>  
>  	/* Get the feature attributes, including capability fields */
>  	tbl_offset += sizeof(*header);
> 

-- 
 i.

