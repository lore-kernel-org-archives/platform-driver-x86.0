Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905427;
	b=Q3PmS/jy/rGtvOlvmGtYkqBAsxqhw8OrOzwUUnqye7k4l4TSBnHNjSIWaIkqnO1eYqUJ
	 W4hkjmzHgHiLP7cVv8ubdiHS/IjotgX7W14so/mex2tyzpnlOdJG5Bsq3N71Y0USZwAQa
	 749qIiyvyaMuucgle0j93lY3aWsZanNU01NtyCgSYaFFUe3E97+XhKtWG4fZb/iOxzNj7
	 JK5GPdkDH/OgOwUJNFdbw+GTd8d2mGQv4ZeAQjqBjyHXX7J82k3UCSK++MJCcxnH8v1O5
	 kwIvb71KQeQk565IIOzUTgRfffKQL8+7rCJEhN9rsLW2sflHsQT3/fau8n4rnYziMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Hvj0fF3mbJPwR0bxKTUDWWeTDPkaphsNT61uj4aN7Wc=;
	b=ouJYZP9/jo5eQsblx4bRz3HBETTGIQ3E6RUJtKs29mdqfa+V9q/QdLCxgyA9T/eOs21d
	 cyKvu6qVzr12xuW+r+E2R15aF9wOC09/FtGgE1Z/Rhl7j8uSWX+Yjsjof/ZM/JVZauaAa
	 R9IMF8RV2DrXrVHDAwl8I6yHttZ6Qc45/L6udgoMtQXeepyEvoQgVVqALLBmISr2ypefl
	 +07Jo4SDbpwqh2/e0WpJcwkKDrfElTct4SV/43cWqT4jS+4kMrQJJMe2uFwoDlIBY7viT
	 3CPZpsEARansYGYr9Qyhb4PJTBleGHDroo50FfZKzhvh07M3GT5q7oGexrqvlhPpgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CiAB1CuY;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561D2606A33A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 12:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561D2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CiAB1CuY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905427; x=1828441427;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Hvj0fF3mbJPwR0bxKTUDWWeTDPkaphsNT61uj4aN7Wc=;
  b=CiAB1CuYUdCZB2KjyJ7JoWh25keRKooiFEqKwvshyc/V4vKO1FIDfn08
   ETzsKA8C8dCP7RR0b8q8weZxzPc8tkua1wlUqegxbQY1CFUJuBHGpM9W4
   rNrlBJrLI3RZfRMzYGZn5ephjBhf+GTPvsxU+D0Q8pSH/xoZSSlEOca6E
   cQ/GWXS6oqMT9uOIr+lMYjAzKLuqsBaO/70vEJaSdt5m5fj+mpN1eKMfz
   RUEdz55Y/Ot/IH9n8GNIKeDDH3vdyNBxrBIvtYZBMyyhv44NIasE95PPv
   vmgfM3E9N7ZVCD7V6jiEfV1rFYE6lMOgXOFYa5aCAzw97aohU+T8aWx7z
   A==;
X-CSE-ConnectionGUID: QumF/Ou+RXSnIxgLzT+s9A==
X-CSE-MsgGUID: 193n2vPGR6+7YHSgGJAAUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884700"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884700"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:47 -0800
X-CSE-ConnectionGUID: V/BVC/QgQmutYaxccaYq9w==
X-CSE-MsgGUID: y0Kq/Y+/TMm2fh/ywIfuWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15594925"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Daniel Dadap <ddadap@nvidia.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Thorsten Blum <blum@kernel.org>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261209131007.141395-2-blum@kernel.org>
References: <20261209131007.141395-2-blum@kernel.org>
Subject: Re: [PATCH v3] platform/x86: nvidia-wmi-ec-backlight: Bound
 brightness values
Message-Id: <179690541921.7055.7680547466071768335.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:39 +0200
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

On Wed, 09 Dec 2026 14:10:07 +0100, Thorsten Blum wrote:

> The driver reads maximum and current brightness as u32, but the
> backlight API uses int values and reserves negative values for errors.
> Validate the values in wmi_brightness_notify() before converting them to
> int and return -ERANGE if they exceed INT_MAX.
> 
> Use a common read_brightness() helper to read the current brightness
> during probe and via the .get_brightness callback. If the brightness
> level fits in an int but exceeds the reported maximum, warn once and
> clamp it to the maximum.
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
[1/1] platform/x86: nvidia-wmi-ec-backlight: Bound brightness values
      commit: 9ef35d9db03955d628b4f1731030f8c434f08b91

--
 i.

