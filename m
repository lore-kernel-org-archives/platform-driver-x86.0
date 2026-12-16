Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430606;
	b=i3w+EO2Cfy1/2+5FHQdSU5R0z+NzdyHbEe4osTcXASsoIdqEe/bQCCmmnQLHfjDQvUoP
	 dn26wuwtKThnHGPr2Tlw9yj/AAWVCPv63hjY8sjmktdqvvzhoLvPTusqB7gECqOpuaCdW
	 zEmEJDFQNtEXrG4O5kTjYSc592Xw6PMujhLgvXmgSqv2iGsDWbZdBRwzExw8Zpvu8YyfZ
	 FZf1JKEXyzmV7aGxB9nDOXSCQIpb97PjKW0nLpkwp4WL0lq8R+/Qrgzb6OPkKxAOF3sjb
	 ZXxgw/EWNmKCszsBrUYj8r7lkJ1/DVdID0kYRn4o3J0rvRSIBAzLK0fnnirGxdxB6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430606;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=XVNMIA1pu+Xn4RJ8fEc/EhMerqWOVCtJaRiKRvgzMVQ=;
	b=Kp4Wa6TC3JHj8l5ax34moczkWuDzyz6I7BH4JnbC+P2bvjtGrGSmPfRN+zfVDB7evg/g
	 xO3mvnEoxEflHWS/gHvYV+L3fEzXE4bGKJHAvriuuahQbuG3cgeahDkiFpRPo9e+cty15
	 SxIV5pBEK1YRBJzG/0Bw/hwIT+u1b86+Ch3xXOI3UmDOxZXgg2iSV/BUvioO7U3638nhd
	 1JbDAUDq/A3Be49PgGVqoyYVGKZCSlZHxx4HloW4r950tQFFlMdyO4QbjLgwx9tyf49va
	 qQ76/ULcFJggCwMGJAckWDIdLoC3ZiyZAL4xWvqVxEVJ9jOUFqtmnJyWaQz+B5H09ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=muBOSDs1;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7045A606A31D;
	Wed, 16 Dec 2026 14:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7045A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=muBOSDs1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430607; x=1828966607;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=oL2LcFzdha1mfvXcsvXLgTiCZgjXuobYMDJOAx2e8gI=;
  b=muBOSDs1TSPKntv0ucRKEHrg1Mw5/62qM89NWmOuQqURskWPK91pQIUN
   fSzOfFNx9B0xQQ3xvQdoLCouDR8CD4LV0rmNtMQaMec5NeD8YoQXJJDMA
   D/NGyMY5sSq9pN3xbq5tFYT+fQAvTIQxx7fCBQ9pIVIUdVA+A/qJfSkNy
   kev5m9MLYlbBE+dtWfBo52yT3W2bSLwmXpfKqUUOJrnCEZdL4JQgr4q7x
   ImgsdCYYwS9JIZR3Dt8xUpsgeGzP3PWzDM7PckJJJYoau3R0JY4jxqW6y
   vpInf0zAbJL6y7uBy20J6/LCsc4Y1fIk2qY/HvmWLR1B1byLT8zJ3sqqk
   w==;
X-CSE-ConnectionGUID: tpumCQiMSy+aS8rha4FMig==
X-CSE-MsgGUID: 78M4PVgTSziT3vyX5Bii8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="722162"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="722162"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:46 -0800
X-CSE-ConnectionGUID: +2T8uRryTouKJgIKFlKZBg==
X-CSE-MsgGUID: jL7Nx9cXTDKMgg13GIQ+Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17148167"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:42 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, Sourajyoti Basak <wiz28@protonmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215-ideapad-dytc-82ku-v1-1-5a52436d6cef@protonmail.com>
References: <20261215-ideapad-dytc-82ku-v1-1-5a52436d6cef@protonmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Add IdeaPad 3 15ALC6 Ub
 to DYTC v4 list
Message-Id: <179743059626.6729.4980232458541905030.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:36 +0200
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

On Tue, 15 Dec 2026 11:55:03 +0530, Sourajyoti Basak wrote:

> The IdeaPad 3 15ALC6 Ub (82KU) implements DYTC version 4, but it is not
> in ideapad_dytc_v4_allow_table, so no platform profile is registered
> unless ideapad_laptop.allow_v4_dytc=Y is passed. Without it the driver
> logs "DYTC_VERSION 4 support may not work" and desktop tools report that
> power profiles are not supported.
> 
> Add the machine to the allow table. Match on the product version so that
> only the tested variant is covered.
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
[1/1] platform/x86: ideapad-laptop: Add IdeaPad 3 15ALC6 Ub to DYTC v4 list
      commit: bce329d00af5cf79ab2bd17c1c0cf77ee0177ef6

--
 i.

