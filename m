Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256179;
	b=hIAGoFuOhOK2bG6Abv0hoYIQnoR6hMNTYAEzE9C+M5wsg0y28Dui8ZQC1EIjOEdhsYpw
	 DR/N+sa/FgekLEtg6g824tCUSEttev98X/yVTk4FvQfUe1P621kc2qTjniwvej03P71wN
	 xvZNWqPNqR/MyrI3mYJv7pSXlZGVGHgIcWw1q5rUotBS9rIzR5XHk9X8vPxxcvGm2G/xY
	 fYnkugj4H9FiDThQwtyh81dul2Idg31nuU+0Cq1muKEfsX27G7DNYHzPbskqWXwRTFmrw
	 BrfZD3mvmG1IgduS3WpOo1CEGLhx5k6OS/k2UVy93xl3aM6v1v4HKFfCfh5uL/b8mBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256179;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=hoh5X0n/1T5I+LjdH4D9K7cEWdU6x1T6KAoHUOKZiqo=;
	b=X31RztTFll6js4hY5+0c+AdjV8M7VwS7Bsy8iazEWcqEcoT5ssHCW8PyKbpqbV2JYh1s
	 qOAQxkB5Ozj3bvxoEDEWLICaqjE0eeMwSiXkXrpMTLmLgWCkO4Iu88nUjcXT6CEK7SdyZ
	 YUxtbt2SZCK4H4O3Vz6ceBs9Ri/MHmoDINnpx9z8AGxEDmCU9PuSEUFtDOcOFx0GBaRa7
	 6O+Kw/jsVg4sdvRLhbkjp9f6clgOnnrwtFOC3dCbWaJwarvX1gsyGLnOfsDmMd0ssrtH8
	 X78r25I00DvNXNsZsbEE9oHIIlLjqi8fIeSLBydzHuqzPnm+n9kbBASfaBTYUuD57DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MIsdyHl9;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C59606A31D;
	Mon, 14 Dec 2026 13:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MIsdyHl9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256179; x=1828792179;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=01Km6n1VRmJxsoDgRWn0hZyhc47E5KliWzsYoiv97dA=;
  b=MIsdyHl9cnL4BsP3Mg/sOI7ssM3C5e1T71ceNggOI/vQZCQkVBqJr24W
   aS+PajiCIZ7HAiTQACBr9UPfzaCwjaRssEJk+gA8nEITTW9aPVruOG0Kx
   nfFGRF17YudJh/kDGq6fAAO5e/I6xTrHpUVBEcTu/En0PunfA2kiRY4ip
   nTLUO591nVlEtYHJYtJj4AzUZObzuyPfJEYoLqtgC1T2J5akcDMYXNdKh
   tBpQHHboM5xH9YAMF1M4/6anUXPro4I7HfXCquSosL4FzRQVtpzuMcgnf
   xVHe2aK+5Z6Ry9rgV1aK+vZ8OjZBvoXTxPzMtPz+eJv4mfBwoLehpHI0i
   w==;
X-CSE-ConnectionGUID: yJxgGYSqSxilEjsM7Xe9lg==
X-CSE-MsgGUID: dCs3lW/6RzuIAbOsIm9lCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="131567"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="131567"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:49:39 -0800
X-CSE-ConnectionGUID: ngfW7PedT9uJbk5+wojcQQ==
X-CSE-MsgGUID: 95592CHcSaep/zffMi1FVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16580171"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:49:37 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Alexander Gruhlke <gruhlke@mailbox.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261116100414.342197-1-gruhlke@mailbox.org>
References: <20261116100414.342197-1-gruhlke@mailbox.org>
Subject: Re: [PATCH] platform/x86: wireless-hotkey: Add support for
 Pegatron airplane button
Message-Id: <179725616962.17416.11222328575161716700.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:49:29 +0200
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

On Mon, 16 Nov 2026 11:04:14 +0100, Alexander Gruhlke wrote:

> The PTK0001 ACPI device is used by the "Pega Radio Switch Device"
> Windows driver on Pegatron-built laptops like the Medion Akoya E6246.
> Its airplane mode hotkey sends an 0x88 ACPI notification instead of
> 0x80.
> 
> Store the expected notification value in the device ID table and add
> support for the PTK0001 ACPI device.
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
[1/1] platform/x86: wireless-hotkey: Add support for Pegatron airplane button
      commit: 94fbde370d577ab416d5dbb9f0a8b604dec14668

--
 i.

