Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005837;
	b=xacup8gxcarUrpTLWTQ4BadR+acvPh+LtL6kIaN/P0FS29qJ05/3s/AwGTlw7ehAmXti
	 FKjyn93XrEvKwSRBfCzLqjkkNiuDXnlsFP+Ab0vqDDnzWkAFxoWe7m/WODcrlY2PaAGLI
	 SZX1a9SrbzbjDZQsxbdA01a1eYAF0JAT63XeB5cnCAZ0CfShk+GdT2WXfJ6hQ+EmHf3yr
	 6ByDUxj/BOrKdLO3qwWF6HwXo2lh9JD9iRhTUVEDt/D6vfUaxKQtWfbJgEOUUIcAyn2Pf
	 /usb0Ks9wkfNs7XW+KrhR7h1o4TuZfd0pSNimUjAo62cPC7Xn92SB12VT5KmxTGR//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005837;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=vc0+WOsELofyGwkNFm1kWz3d9cB/jc09RpcOJndS6Dc=;
	b=t94coHZsVLvjqcuwMnBZpgMdPWATj6beiemNywHogqB5F6fNGPPwJUmt99BdL3xbg7fJ
	 CJy3LxNDjpE5VaJo1ksLkZ93OvtJ8srwtRh2ukZzAV68pEW+UhQi5HoYlqi4u+Gfz3Y1S
	 KN3rZHq+n8vxRHwBavkfwT4UtUnH0L2cpwOw4AFS5ukLQaVr6SK2vyDhLwzXnKNpzJk5e
	 tuBTCkWhHttBVaZxHjfki63J8ywOvGRH3vwuG6bEBURC8B5wElqX2P6vS1KVCJIGLFXwA
	 GlFnFHYBeFxeyf5fq5NOJ7U1Oq+ZZ70YWwVtZo2YR5ftZOPIJvqRvRMxi9xzbGlMRRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoqVlTEF;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76681606A68B;
	Fri, 11 Dec 2026 16:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76681606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoqVlTEF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005837; x=1828541837;
  h=from:to:in-reply-to:references:subject:message-id:date:
   mime-version:content-transfer-encoding;
  bh=vc0+WOsELofyGwkNFm1kWz3d9cB/jc09RpcOJndS6Dc=;
  b=EoqVlTEFJ6AYmvcGwIoMCJnL67HSwOBKXakOUlYuOzv4h4hF2rKZhI7T
   wlI/x68maodGVeJzvEhvr9Ee/vGwvqO+WERXRL9vkfO1wYtqVbR9EZ5He
   91slDvQSq8kjkM9TWxewlBXHjqrQT58LNbP5dyxFztUGOZKYmEiVDGKSQ
   Dws9NniY7lBeFMGx1wc7ZjtYnKr+AH8BA6iyo1nhJDh4uOq6kS3SCGlrm
   Q1U337hnFL+obNdG3cJ8huODHc8QUmBjFTg7QHpG1FRYaWAifhuf3klSz
   iW/GOszr7sOks5BY1EQtitjE7SDqP09VWE2qKwpadbQ5OxLqnbwC9E8Ny
   g==;
X-CSE-ConnectionGUID: CUXtnqleS4STEU3PAYKwCw==
X-CSE-MsgGUID: 8QsQjEP1R1OhfiPqz/3ozg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5908880"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5908880"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:17:16 -0800
X-CSE-ConnectionGUID: NgJvh+GXSyu+kmlVctnQOQ==
X-CSE-MsgGUID: AQTowKMYRQiT5R4C6svIFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17601983"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:17:13 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 rodrigo.vivi@intel.com, michael.j.ruhl@intel.com, ayaz.siddiqui@intel.com, 
 syed.abdul.muqthyar.ahmed@intel.com, intel-xe@lists.freedesktop.org, 
 hansg@kernel.org, "David E. Box" <david.e.box@linux.intel.com>
In-Reply-To: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
References: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
Subject: Re: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when
 crashlogs complete
Message-Id: <179700582746.4007.17665405859226652965.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:07 +0200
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

On Tue, 01 Dec 2026 16:03:49 -0800, David E. Box wrote:

> A crashlog may already be complete when the driver binds, or it may
> complete asynchronously after a manual trigger. Userspace currently has to
> poll the status attributes to find out when data is ready.
> 
> Emit a KOBJ_CHANGE uevent on the crashlog<x> device carrying
> INTEL_PMT_CRASHLOG_COMPLETE:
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
[1/1] platform/x86/intel/pmt: Notify userspace when crashlogs complete
      commit: 9fad29f35b5362213345bf0deadd0dce8ecd3318

--
 i.

