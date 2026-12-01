Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136561;
	b=glSSeewJ8/MdPE8EI388aIRznfR7Wu4IJExWvMVTr19NbGCQeoT4fWdXRJMOqUyjOT9O
	 IXavBYh8GUZhIQrTNx6t1hWDqLG16E/MuGiGGvXGE0iml8yy5iVj40dmkt++6qm8cyFQG
	 EUWXTPODQmxp+0dtX0/1AqAVidEKZTb+sRMH0nLtCHlpYJ+ei+FcC7ILLM9zpf93ONAAK
	 tN+6I/WD5TL4XMhKT642Sfw/HGyZfH8DexodAmj5Cgh5yOcklA4H/QtDvrprIka645wNY
	 YS/x8ox9yKInSvYCAWXfxroFUcInNLnRIUWpTcEuNmWKTpvb4Q+8XdODgm9cmJUAaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8RvXNvdLSalRsPEwCxEtDr67/SSqA/VNJYWUPWOZ7AQ=;
	b=lVEWeDkQ7vsOqBVQ5vfjCRLWp3gqfuFyPvg8saX+HOeRAkk0IVpxs9+TrDRtS693ynZ3
	 VBw6PSarF3m51bfFoC8Fk2PCR00A4R8fE84LMjXR0grOma43uvmQBUpwhUGk1nJDeTp7B
	 CXgle0BMfL0X0GcAs0D5OMRNwviFWlRaNWAcduFAcnYWvwUsCV7T+Eh9DKDX7eaq98/TG
	 d/gQBcBwm9UmUZjQQl0ZNeMDbyHmwJUWzLzI3I1eYm1nCGXTf/ER22sOXa/oh8CiIzEX5
	 sZimkWZoKOoKwqaPGO/ug2NJEvYP19C2mHtFKPw5jA1Mh9XrI/0otmuR+5xoQQRxXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LCh6hJYe;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521FA606A31A;
	Tue,  1 Dec 2026 14:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LCh6hJYe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136562; x=1827672562;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=8RvXNvdLSalRsPEwCxEtDr67/SSqA/VNJYWUPWOZ7AQ=;
  b=LCh6hJYeAehhLCOx05GmlFwcHAdUEWNof8fP7yYkY4j2enLOpQ/2YhXH
   nYikNghD5SvawMpiPGXMwzJqtpQqYF6JalapD8LniIJ7Cb+7Zpyn7PYlw
   rzSNnMW7QVP6F6Ojpm7ZZkHkWljVR3HB8sGsH39+u0yZAKTOJZKY0eT9U
   u6lCpOn0G9TQ0S69UauTvazIwTglxY9XET3/5aYfKiUIde+e3APSB74nB
   J1+eicYDbeAJipgDRKA1cd7cBs5RC/Na5TMaY8YaebTgEcp3OFU5WuBAV
   B3gvBWSxVNNMd7hXhH1/SYaAjq7ULvRaLxwjgZe5l0NoFKrJeklxXgBu+
   g==;
X-CSE-ConnectionGUID: hrvp1djYRS6m2ueUchLFFg==
X-CSE-MsgGUID: k8p7b1x3RUGhPI/QztT1BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5022402"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5022402"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:21 -0800
X-CSE-ConnectionGUID: 5rrbmejBSGCYaMHnYbwHOg==
X-CSE-MsgGUID: ZDpFpj2uRGWEjOpIWUSiaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4710102"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:18 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Oleg Keri <okerixx@gmail.com>
Cc: bryan.odonoghue@linaro.org, platform-driver-x86@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261130133327.3015-1-okerixx@gmail.com>
References: <20261130133327.3015-1-okerixx@gmail.com>
Subject: Re: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add the
 mic mute LED
Message-Id: <179613655201.15932.14439891564327832232.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:12 +0200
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

On Mon, 30 Nov 2026 14:33:27 +0100, Oleg Keri wrote:

> The mic mute key of the Yoga Slim 7x Gen 11 has an indicator LED which
> the EC does not drive on its own. The key press is only reported as an
> event and the LED stays dark.
> 
> The vendor ACPI tables implement the SetFeature method of the Lenovo
> hotkey utility WMI interface (CE6C0974-0407-4F50-88BA-4FC3B6559AD8) for
> this LED by setting or clearing bit 6 of the KBLT byte in the EC RAM,
> the same byte that holds the keyboard backlight level in bits 1:0.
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
[1/1] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add the mic mute LED
      commit: 16aec0b7322b118c0877aeb93a2c9cdaf8c66d9c

--
 i.

