Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255443;
	b=qxJkJ9Bk14VvsMKH8UJME6QicEX3T/+kcE4NZRzlKbnTESfoikkr/+hOkdrbp8/6f6Em
	 JrLYQZ0I2n4Di5k8xGIjPmydiDQ7wwL2595BHcWPfGeSspECJQBjdebS05wSE4oyvc12E
	 vjEhZZq5VUSxKcpzadA0ntz0UEF5r2ntxX9KtNbSSFmYGWBmivzF8cu+19PXECDqseP+K
	 ZjLF5gxQUdBNhIuv9C5ZnEAu/iANeusyzjLsmjMk9QRTXxHoye4J4OErKo58ECPgjRTqE
	 ++r/HuqFJytrHgDuEM+vFdC4eIOe+IPvxKX85uJv745mOPxRzcEAXoQ1lbv4ULNRcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=UyB/ml0XjAD6eFE6NyRMAg+jnDQAuZKn4GGSxCw7B74=;
	b=iQmAdHj3sJ+ZXZPdyjKdVp35n/i3TPz+qzleLr+/GMySu4Ki+OYPg6hVGGax1BrZP270
	 ESXrlvVIdi1xSdgGBfx7l+Xpc0Vyt2rSJ5ntl5bmrxUoj9DDG74lIyMbL/uQXmAy1qhT0
	 BesFt45fJsFm7YLNaxhXSNbsyqTIhOIoBiHclAI9RZHEsVhobs7M7YInILk4mP3/1lHUW
	 9ikHOp6GvgpVG+PGZvl8oMEDk/bZmBLGXFYf+ILClMAaKUs5OEROuNhd1EnVqv577nWNY
	 w2AlWNOsg8ZzvJj09f0d99tMEsNuw1R3LP6OAaZSbXkfzA824rbMmii2A7QizgP+DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5cBzp2G;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BF9606A334;
	Mon, 14 Dec 2026 13:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BF9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5cBzp2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255443; x=1828791443;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=b3Iev4nJNl5uchmZA8HrRSUv2MpPI4Bd4zLche0XkLU=;
  b=i5cBzp2GFnCtyhrDSJ5enPNY/ivc8gIQH6ubdhYgxTZz2pnL7UJuTOJb
   k03Ks+z8Ijdk7EuzQ++ejzTZZuTFEdMewf2g7KLCsGo+tnW5W+fZHp5/u
   L+LggGeOSdSxACLAZ9X4cGMWzcVQ0pIw9TN/n6AniXAS/pMJreEZHsCAs
   P8OLrj7L4U+dFkDXyLJEG2EdgJoliQzS9JoSrNem51HK0j/g+wv84kpoz
   Ejfcyqc3f3muBTyirsZulwanLsIoQArQIzKzTQHQU+2wpVxe5xGIEYnaX
   g43ysFajPp0fyzkiwxKPYLlBTU2CIOLRezTPPFFSbeuXVoeWM2hv3kJBP
   g==;
X-CSE-ConnectionGUID: +Or/xAYKSEiZLOVWkr5YIg==
X-CSE-MsgGUID: KZN0fLaPR3WX2pBDbIHXcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="130370"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="130370"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:16 -0800
X-CSE-ConnectionGUID: pPv8W2RAR8mYM8KUmoQ+4g==
X-CSE-MsgGUID: LxWQIsiZTz+8NF5GxMiheA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16578494"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:14 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Alireza Ahani <alirezaahani1386@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 krishna.chomal108@gmail.com
In-Reply-To: <20261021223430.26229-1-alirezaahani1386@gmail.com>
References: <20261021223430.26229-1-alirezaahani1386@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Ignore status bits in thermal
 profile query
Message-Id: <179725542882.15050.13029303563890596049.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:37:08 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 22 Oct 2026 02:04:30 +0330, Alireza Ahani wrote:

> On the HP OmniBook X Flip 14-fm0xxx (board 8D9F, BIOS F.20) every read of
> the platform profile fails:
> 
>   platform_profile: Failed to get profile for handler hp-wmi
> 
> and /sys/firmware/acpi/platform_profile returns -EINVAL.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: hp-wmi: Ignore status bits in thermal profile query
      commit: 129cd9be33ef5d393476f36b09096768211858f1

--
 i.

