Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409912;
	b=UQu1hZBM53CRh7w9DXtp1ITScM2Jf7khxIU/52W+cwDWlcUSnQqIcNxFdprCGoLFe1Id
	 5Sdy/ZSzGirMj4Q57cRokw5DiDfy0G7Pzn28u5rzA+AZ6h2HPmlBOWh8O5TgcqtKUDXIx
	 XXcXgngVOdZQsKydvMLsgwpeJO0qGAPbKGJ+vPgoehXWOjHthdYRzRgwPVwEIHsD38suW
	 feovt/I8VMVV6MuPc2GH/V+ZtPEFLuswp84/RmTkCWuhrUovZ5Jgj962zjkPukWFQ8xT4
	 VqqkbOPaGEkP7UCvYxelMUFLhbvwiheKJfK/O06AzBYkAJY4VLnc6y6tfLZFDNbAm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409912;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=a2Kzl3St6J8ulQx5smu4xvy70g8z5CImR2kFzhw0Feg=;
	b=mKsNNqlD1mkvGIIiR6xKFdF/idFG2B8qwpiW5+SYzeiV+hHqnC+UUXtOyVHPq0u4TViS
	 eVL2J5RYykSCFnzYWt6MEMFX0g6KU/qr/uBdrh2JA3AirL05NYiTyiXDF601OgxY5Kmip
	 qQiIp5mASlDXJrqSJKUxf9HOl6R3XFoQG2t7qcSXe1X8ojV/BztNVFg1NXz1LoCIqcRDq
	 zNQu9/Ks24pLDTiG8kFQ2cjzDnWSXJnIrb88z3Yof3B+qZUugsFvwNoiQJW1u6gO6Ow6O
	 8/ULm7ZxSMlDS9ctnn+DQOsC+Ev0P9J0N7IF/cgtp8P/lgm7uzwr7VD4OwnWT87kMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZC56p/Qr";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B306606A682;
	Fri,  4 Dec 2026 18:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B306606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZC56p/Qr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409913; x=1827945913;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=a2Kzl3St6J8ulQx5smu4xvy70g8z5CImR2kFzhw0Feg=;
  b=ZC56p/Qr+iADkcMclPNgYPzDyCxzVN4rJY0LNQ+9BO+4IRQycMKcYkz8
   fto8bBcn3l6jtrHi9Eb7lvYsNUqFjq3XYa5NqekFgFT+Q7ClUU1hxRl8e
   fCrKy65xKqQgejhq8JXTjUCHEKiWc3Pa893E4dTv9IQpj0vMn2ygRCI6y
   EtCWf540d+nw9O5lNsqRUHZQA+ZSfSRsx4aE+h8enj+qdNzG7A9rRNN6n
   6+KdXOfFyFyw504PDswRQqlxF5b/FIlkxkpPdJSxPmh/EyTeQJW3wUloM
   tYZ+Z+iTD65mDJswJof/W/2kLpLrAg/qH5wRZEvBvaGb46CBsrkjBovkY
   w==;
X-CSE-ConnectionGUID: Adq2ZL9qTMux9UxfZ8b1fg==
X-CSE-MsgGUID: U8i28gi1QWKzxs0Zz8Auhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313325"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313325"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:12 -0800
X-CSE-ConnectionGUID: RS8Qb4t/SQWpNgpPJZSbZQ==
X-CSE-MsgGUID: t9l1L9CiSxSCoH0Ng6um3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14200043"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:09 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Maximilian Luz <luzmaximilian@gmail.com>, 
 Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Hans de Goede <hansg@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261102090128.582927-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261102090128.582927-1-gopikrishna.garmidi@oss.qualcomm.com>
Subject: Re: [PATCH] platform/surface: aggregator_registry: Add thermal
 sensors to SL7 group
Message-Id: <179640990452.24655.1364117049850992131.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:45:04 +0200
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

On Mon, 02 Nov 2026 01:01:28 -0800, Gopikrishna Garmidi wrote:

> The surface_temp driver is available since v6.12, so add the thermal
> sensor node for the Surface Laptop 7 and Surface Laptop 8th Edition
> and drop the TODO.
> 
> Tested on a Surface Laptop 8th Edition (13.8").
> 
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
[1/1] platform/surface: aggregator_registry: Add thermal sensors to SL7 group
      commit: 651456dcd86b1c066076ab895490e8557e2dcf9e

--
 i.

