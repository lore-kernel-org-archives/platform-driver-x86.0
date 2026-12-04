Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409898;
	b=BnF5JZrTHm+wy08GGLsa/3JkurGzFZw+IeOtDEiQpSQm5Zej4CCs5WeRj/u/1bL9oCG8
	 R1MebuWJvaMRIXOTuvpNERc8Ur70Ry7mvh2avoHfj3yFAuPjYkbGyAAczX5UicHaQlyTp
	 uhVd5HXZRkxVqfegy+qwRwFHJoiRzDB/ppOCA6Fw1J9WIHvyK7nubYy9mBpeyPAap3BSh
	 wZfZLNDQQMQLpOSAGGnphrh3Y5GKxqYt5TMd30IpsUbGlJxDkvSa8Jr4sHJu6tyHQcttK
	 P+4pdxKnvWeKP3berto2RorHxpxBNBo2nH8I7+xIRm0JSm5wsLg0XMVgAj3EoAL/BxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=5BpOSAhqpdCWPUd3WN69F6UxJJk76qoWbWR2oD7rZyk=;
	b=fidZO9l0rB7hXEnosYN6kuYXxON7o1ZvtdOVJkBAyS3rRMHN77aQMtLpDA6nXTjpFdEu
	 DyvNBBv3eT0AE+HTbqEQpuuAK7PN1lGhJ7wwKslFYOqhXZqTiwq+ukJkYPusvMvRHjA8l
	 GV4Y+JwRY6fx64wLI/5d9XvjfyixJjGx0rgZVrviMADNrA7LBZHTaJv/WJLylxsZtF3K8
	 MZ8Xz8c2HxNWTnHaietAj/VJA2BDaIErmrS8VJhT4EL7V+A3kcEGyXVGUwlmethbgUO/m
	 0inMS2o7TYqmQDtpxw18BRWIvbAdMaqmOLiC59XGSoYR52j5bEXT0JfRxBA8Po/f94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4DzD9JT;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259DD606A32C;
	Fri,  4 Dec 2026 18:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4DzD9JT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409899; x=1827945899;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=5BpOSAhqpdCWPUd3WN69F6UxJJk76qoWbWR2oD7rZyk=;
  b=J4DzD9JTdkTVoVkTEwK0FJyKqkIhHBkdGdajMuowce+jenJRqLJAuvKD
   jJ/gzkyhHj0LQ1+Z6SOqfO9XS0rKCUAW8Sngm9aZopvgtBSDiXHYzlNWO
   4EhPQiomlRt5qGmiKeuj6vZmG040VKKeRrHt0Dn6BJbAsCkYh6pkVnODY
   cwiPLWvlVYglE799Jd5u5e7FO2hT6fd1EZfsHoQxp++XITzPkb+L591XO
   KV1xl6v+TfiSVqnpWrhv1WSiIEZC4YKaSQbsvkvPAfbc4NMUp3l/Lk1oq
   BSbVt6Cgq5459bru87oEvgF6jtcLa006ZjiCCoZ+eOINDPZ3YB+i/Cuvx
   Q==;
X-CSE-ConnectionGUID: 11j5jj8MS4GKUDrXXzijeg==
X-CSE-MsgGUID: 1Z5SAMUZS8e5WrTAMCv3Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313300"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313300"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:58 -0800
X-CSE-ConnectionGUID: 28FUbfrPSnyZvfoIFGLFWQ==
X-CSE-MsgGUID: hkOXULb/S5+DEFO90Nhf0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14199971"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:55 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: "Lee, Chun-Yi" <jlee@suse.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Bekir_=C3=9Cn?= <bekiirun@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261107-acer-nitro-an16-51-v1-1-456278eb4cd0@gmail.com>
References: <20261107-acer-nitro-an16-51-v1-1-456278eb4cd0@gmail.com>
Subject: Re: [PATCH] platform/x86: acer-wmi: Add support for Acer Nitro
 AN16-51
Message-Id: <179640988966.24655.1268765070566218472.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:49 +0200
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Sat, 07 Nov 2026 23:20:02 +0300, Bekir Ün wrote:

> The Acer Nitro AN16-51 supports the same gaming WMI interface as the
> Nitro AN515-58 and AN16-41. Its ACPI tables (WMBH method on GUID
> 7A4DDFE7-5B5D-40B4-8595-4408E0CC7F56) handle the thermal profile misc
> setting 0x0B with the values quiet (0x00), balanced (0x01), performance
> (0x04), turbo (0x05) and eco (0x06), and report the supported sensors
> as 0x0227 (CPU/GPU temperature, CPU/GPU fan speed, external
> temperature 2).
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
[1/1] platform/x86: acer-wmi: Add support for Acer Nitro AN16-51
      commit: feb1d9a649f90670e5a594c177e73fb76de0c872

--
 i.

