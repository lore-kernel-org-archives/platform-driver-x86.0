Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430597;
	b=D6Q9MuP4ViurrhmvD0cCinzoWl+ftB3PDr7YAWE6j0/6NkYkB5y7mA7LrkSJ9TIig3zn
	 7AUM/GThSfe3HjTcS1MozVpGUMf+/uSK71temGbxLwx02rtHv2jBX43t/nEtE1qHz7my2
	 Md6rzsddhTKVTGnFc7ANeXCQk6YZMWyr5z/rHJ2tGRdQN7yAkb0OUzQpWyLxS5y44T4Y8
	 4KVOMktUDyEtGSaPCQxuMG4hDeHzAg4X807foDgbIaP9JSSfOpTt3ihm52l+q7ZdW9EGb
	 jhN0ZTGN2r9su+zUGYLIZdAk4zkakVOFbDFhErXK8jVqh6jBel7rrZqoAYniAFDYbeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=5k4yn268xgR75oaK5P+i9qYfBGgSDK1pV+bX/6moFHg=;
	b=SpIvukCHI2SYEfFIJ0vd3gOMramMmz8Q2BOfl7RV6xA4ZBXvrHDdFHitpsPW2a72Itv/
	 cy9sVnPWAlOJo9cRG+yOzX36AexTBH1M5DsM0a5LAWHv2x/bX7rOkPcpqkLXiChmF90F5
	 zQ8Hi/qx76+M7YQPhSGhNKEN+PvrWnrL3GP+EvhCaqr9OYd1lnRN5F9OVZx67sNtTcFYF
	 VjDRPcqOq1IXn7DYIk3GHAcGlhf1fWM315s9C+Xgn3ON8nkRMhPgSKhAtPxyc0qF4FenI
	 kbwegu6M/H9IgkGm6kB978TwOwGa/fbEzd8Pk0gluUuCKMOJh6rrr6eP4r1m4ckhYrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dXlIvGQR;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3952D606A31D;
	Wed, 16 Dec 2026 14:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3952D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dXlIvGQR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430598; x=1828966598;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=5k4yn268xgR75oaK5P+i9qYfBGgSDK1pV+bX/6moFHg=;
  b=dXlIvGQRhJIxxDhHR/FDAqhq4sHud0ui9JXjbFj3iNyGGe05g3tR05oJ
   qqfHm4xOonPJfykAaW2rDF2HvC13DGQgl6LTARNQ0MGWgm5py5n73ioNH
   imh4Eu5hd31ex2UHKEdhnSBfE2rsmpVEBZJu+aBtUHsuKc6rlAJhDtS/8
   bzME0rjdjyAza8MUk1tguWao2T1U8PY3X1LVQYqZqAI4G9JwC36p7CmuH
   gS60nV6pmrIDkCUK8wAkHid+7dbYey+OyhJiVFvSpJ2JeLKKNFENbO+Gc
   3SuIj4LqcGBsxFyyGBa+atq82C6ISYBnOPbjFHwtnQe39ql5seppK3kb9
   Q==;
X-CSE-ConnectionGUID: 2GvDYgZxT2iT7GPnrEg8ng==
X-CSE-MsgGUID: r4W3ukuSSruZ2i616PfULw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6559524"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6559524"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:37 -0800
X-CSE-ConnectionGUID: XaA+HTNDTxGP6L4b5Sb6eA==
X-CSE-MsgGUID: qLJOS/Y7TM+GoKD98CdFVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17602911"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:32 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: ibm-acpi-devel@lists.sourceforge.net, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel test robot <lkp@intel.com>
In-Reply-To: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
References: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close
 under HOTKEY_POLL
Message-Id: <179743058706.6729.16321912483872954074.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:27 +0200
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

On Sun, 13 Dec 2026 17:09:44 -0800, Dmitry Torokhov wrote:

> When CONFIG_THINKPAD_ACPI_HOTKEY_POLL is disabled, hotkey_poll_setup()
> is an empty stub, so hotkey_input_enabled is written in
> hotkey_inputdev_open() and hotkey_inputdev_close() without ever being
> read. With Clang and W=1 this triggers a -Wunused-but-set-global
> warning.
> 
> Because the open and close callbacks only exist to toggle NVRAM hotkey
> polling, move hotkey_input_enabled, hotkey_inputdev_open(), and
> hotkey_inputdev_close() under CONFIG_THINKPAD_ACPI_HOTKEY_POLL and
> define the callbacks as NULL when polling is disabled.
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
[1/1] platform/x86: thinkpad_acpi: guard hotkey open/close under HOTKEY_POLL
      commit: e5741c3e4ec02052721448348aff300c3c56e4f9

--
 i.

