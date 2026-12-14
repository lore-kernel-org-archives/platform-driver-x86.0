Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246597;
	b=Zqqe0WDwvA7YaMiMr2Zlox2OmZwhHd+hkb9IUnh67geJbpXhqvNytxVz5mFGhTH3Ff+j
	 knR7lRUtFPKrK5ckW93OtupJyZFfcUPZPZnN0Gs/p1su4xIifqg2tTAdSvWHH8uSyaaK8
	 2JJgHZrdxYT33EODrxAolvBwqRHhTBw2HLtY7/AbUFr546H7OWC9FzQcCDDwu0DipzEM/
	 jat9EDg0SxwD2Yf+vrG0Vlrn/L+G4WGuw2oj89OOYKrikbiiz9MDkt8pPy/UUpy17VDkJ
	 3PDIsgTtmWpbwOaKEoESKZnhjqZmNtCrNoW3nLmOdXOOiCXte2uqXDrId5WsfDgyKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tZlLSsGBrMadxV4ifBsLuQaHiFhFtF6lVpckd36aAnM=;
	b=iBonIWoj41lnjfuJ82czYTKvrIHoWpYnDwkor9u+RBPQEDSqb5MkEAxnP6b0DZMEKLS1
	 rO+AIp4tPXfpVmFMsZIbPr9SE64q6Btta6eFT41NOMpiTxLmokaGc+lEpkozPKHad1+2O
	 eQZDgDNmV1W6mOmXUt6xaOiYpxxjKYaGuFwKogYm8d41MJT3hCLvlnplbdXYuXoNHsY5P
	 y21Izs7RP7zcTf+Pd3O27erSaSafJHSjmLHYup7404u6+Bk0seroe5PecRQhkBB/6E7O7
	 Rsx4jjZaXDCYFYteXaFYsJ6PxQNVwyXbEtAIUr3QIHNcpOwvYwpFs18jaS6qJvHo9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aioFR+I1;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F62606B0CA;
	Mon, 14 Dec 2026 11:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F62606B0CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aioFR+I1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246597; x=1828782597;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=tZlLSsGBrMadxV4ifBsLuQaHiFhFtF6lVpckd36aAnM=;
  b=aioFR+I1ZiDorzPqXlZk8y6O4JxjfI4Kjfb3v1ADK2TMHSYu2ghooyLW
   Eq876AFxYdfpk8AYY4Iu/LxS6LIqqp3L9CAWZ84fKpObo7sqOiCAAfKaI
   1ZOIrkKjtWlZILn4c+UkHlF0BmE6NTQGHlL5xB8j3HZbeQD+liE9pdSzV
   CCeVRUAbwROg60CHZ1nYFZru+AIgBz2gA8Uq94ewRlmJNpIkaVAnyHxwO
   tBY/KdlJP5HrOOVn6N+PADPnMet2W5sA9zTLNWRFiw1oftPY2TTfjmAJJ
   kj3qhchmj45SiZvfUXX0Tqh/vzqKQK9rbbxCVoglTNKSGhfWbuB6GWCew
   Q==;
X-CSE-ConnectionGUID: pyzKsbGoSVm0dtV0tG80YA==
X-CSE-MsgGUID: RtepV22xT3uZnZPuKgPMig==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6282713"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6282713"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:49 -0800
X-CSE-ConnectionGUID: kb0fl+5ARtCCSk8yXCja1A==
X-CSE-MsgGUID: o9qMYIZtRXmMhV/MxZzkww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18332946"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:47 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Muralidhara M K <muralidhara.mk@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 muthusamy.ramalingam@amd.com
In-Reply-To: <20261214062539.3017558-1-muralidhara.mk@amd.com>
References: <20261214062539.3017558-1-muralidhara.mk@amd.com>
Subject: Re: [PATCH v5] platform/x86/amd/hsmp: Validate num_args before the
 fd-mode gate in hsmp_ioctl_msg()
Message-Id: <179724658200.9747.13802009653817040903.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:09:42 +0200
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

On Mon, 14 Dec 2026 11:55:39 +0530, Muralidhara M K wrote:

> is_get_msg() reads msg.args[0]'s CHECK_GET_BIT to tell GET and SET apart
> for HSMP_SET_GET messages, but hsmp_ioctl_msg() calls it before
> validate_message() (reached later through hsmp_send_message()) checks
> that msg.num_args matches desc->num_args. A request with num_args = 0
> for such a message reaches is_get_msg() anyway, so args[0] is read even
> though the request does not carry it.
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
[1/1] platform/x86/amd/hsmp: Validate num_args before the fd-mode gate in hsmp_ioctl_msg()
      commit: 6bca816b86dc4f21d28920567128324249f400f8

--
 i.

