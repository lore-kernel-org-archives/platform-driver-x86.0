Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905451;
	b=XScwyjvmwrZGmNKFA665HcmzwbHOOrkBLU3M3F9tC2hQunjF7JrL59U/WUz6h9O9y7lE
	 JQpXJvFw8vnn84lBwC88jpKFj4jqxPX8yoVTqEpLXYGdcyJynlSrAUeJYLfJb8zgDqj8x
	 6t3Sku1KycyGLlQe3dncxnJq4bCgywl7RnZ39DH5NAi91On2SiHi01W1aEq2lStZlsvLL
	 m0U33VmyRCN6566CmSBWHXy4nFQl3iC47rtqsPrUNh9iBfX//R3jyhg5kV3lPujy06lz+
	 GsLLGEpdnzNGjR6VfTtD0hl+CbuQ7Mtl0UxiQ9zdlptYVC4NbPbynwhImbzfhA9IdWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Z0rDrfBZ1nwGAw+0nhklOuJox2Bzt0MFi8djOZXFYls=;
	b=dgd2yLcR6xCQDM0Zi96i7sNyfNTHtswtDzm1AxBSgH/yGBbehc3i+bVss2Id1NEm7nKu
	 NWD+uq46dfdmCbD7MeInw6aZ5ALcYgkhNUNDVdYush8kFmvkoSkz/KOXB3ZqRVLzDkV9j
	 xMIL9NARM/yUma52VDmnbUmPmoRbo5wJ8lUAsMN3LgpSxXRegDn4gF38BVQPZZx9jrYlE
	 IeLx0T5oEd4PuO1SeM0Fq9UuNoF4+C3aCbmtg3ohQSb8fOeN533ty7pdOYqvNcP6GYx0P
	 2H+6sWBw8ubpEBLmoDdD9+2JWUrhPm/fnuh86yzkeYTA/8i0JuGbotXglEWUNjG8OBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NoO2uV42;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECA7606A31A;
	Thu, 10 Dec 2026 12:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NoO2uV42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905451; x=1828441451;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Z0rDrfBZ1nwGAw+0nhklOuJox2Bzt0MFi8djOZXFYls=;
  b=NoO2uV42ve5UjOrTPunKSK4LVGuvaqJK9CyJNeJy1JZ1UmVsC5KdeiUZ
   k+FAo9TwRYJm6ZipmR1nEyzqLQaSgscpJU553ZXHEba/PZzoVX/iNVP8+
   UglXYcy6cgXSTaNVV13+zkUhq4bAAOZl0KPH63HgDPZvCRaVleuJmGHTx
   vvT3V510J5I0+tMFCrqpFz4nDnDdbgIjb8IjzogOf2ll9NjDdqHubXggA
   ERfzsSR8MkuAkr1kNIgA0m/lZumFnJexxCby35ITpWf4Z5iITqrXoBS8K
   Vc+P1NRNT/OlVDmFRAJIRjHSGTgRmEF3ytXXOaDB/Zo8M0d0hJGmI7sWF
   Q==;
X-CSE-ConnectionGUID: bPfeaplOSqOcJNA7dnuRZQ==
X-CSE-MsgGUID: LbKChrBnT6Gd7jdMiJ0N0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884794"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884794"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:10 -0800
X-CSE-ConnectionGUID: njbZ1EDqRwaMXOSBqxEQIA==
X-CSE-MsgGUID: HVo0y96vQrajTeMxWjxIxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15530529"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:08 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Muhammad Bilal <meatuni001@gmail.com>
Cc: jorge.lopez2@hp.com, hansg@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <40741d507b6baae4acc20c39888b1cc1069292fa.1796744766.git.meatuni001@gmail.com>
References: <40741d507b6baae4acc20c39888b1cc1069292fa.1796744766.git.meatuni001@gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add myself as reviewer for the HP BIOSCFG
 driver
Message-Id: <179690544297.7055.11243231384077017497.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:24:02 +0200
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

On Tue, 08 Dec 2026 20:53:55 +0500, Muhammad Bilal wrote:

> I have been sending fixes for the hp-bioscfg driver and testing them on
> an HP EliteBook 840 G2. Add myself as reviewer so that I am Cc'd on new
> patches and can help review them.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] MAINTAINERS: add myself as reviewer for the HP BIOSCFG driver
      commit: fd2c64ebc5dc7e9d2829f768ccc271a3fc6badf8

--
 i.

