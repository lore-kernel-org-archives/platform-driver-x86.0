Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409827;
	b=i0XDODyEuLBl909FlE1u0r5YeUG20DcBCxGWYDPmZ+TaLrKcoRY+XRmVDavLTyH5eMle
	 ZMk8gjoJmZT33QoA6pPYaw3p99J0xv1LUn3sSd45idZGU4oVqbdRS2SQsrmKMHKZQsElR
	 zkE3KBj+gtIk1Pf2wRbwqT3Mylzch14UAmBbJnWNXDD+EQfuIto8oICpONoK+Z1Qr7//Y
	 ikBzQKQ0Tvf1gaMPQCU+I+46RYTdTaE3oXrHvybH6Iow69WEbIEuV6z8nnKiIWWpMngC3
	 4DA1yopRwwqj076iEtFSfvd6F44QTtfwRQXku0Tld4k1YDw+VGsF7M5+gkeHp7NWD1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409827;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DW1rsvlsQge7epDaXjYnjWpFD0FLL5FKBsXUAiIN9+M=;
	b=22apuBdqf/5VOMTQ/SUmcJ/n2zoOcsB3dCKceAG1wgL23Gx+xfwrzA0Ew6TddOuAvqM8
	 Lam94m1H64HAIf0HMiKuJBB1a1hL9u+HSFKGTkvBmG5hnutALtz6o7MpKzjbNpD151lTW
	 rry9Cqc64tBazTnxkvRyLy8ELHC6BpDOegSudH9fpieL2uyKj06cr2tQ19nVOeMnh3269
	 3gogK2GlQdJAHsFLNP7S08c3yICE1VbndjuzJ3hLENYCUmzDZMR/IDr5p52t8LyMb6Gap
	 V29PV3HDeAm7CJEUFE5O9rKyKCrgMuTNYByBf/MveWfUF6vrbhXAw9sZ5i4fgR/ZNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NkgCk8W8;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A894E606A322;
	Fri,  4 Dec 2026 18:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A894E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NkgCk8W8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409827; x=1827945827;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=DW1rsvlsQge7epDaXjYnjWpFD0FLL5FKBsXUAiIN9+M=;
  b=NkgCk8W8QVcxg8A4jHijdk5v70DpzxeWWV8EAaHEqorIR9N+62s99J3X
   AlmVp8E+xt2zq5OaaOf6fQpq8peqWOD5UmthBv6M60w6OXvcbbgpIJKdO
   SNuS4Z04ByUrFcJC7NCMm2iPAwUQsjIWZRfEx/8i2jtlX4U8+hE9gN9Od
   TFF/pYVW85dD8kA1Qm6lZqUA7ZuOMnxkSPBe+OYXkk1PkyCOf489uK5z6
   665O2Jee0kZMWbVtVygfuieFX8gljXPTDug/6VkFAATKzJf+LTic9eQx/
   xD+Ny755/AJqDy3Ht6QfnvN8okicNhE3RjAXAUJPcwxQ7953ff88rezhd
   w==;
X-CSE-ConnectionGUID: R9zvWeoAQtmJ925jBL51LA==
X-CSE-MsgGUID: uVbX9yiTScSSNjqT7J/ojw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313177"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313177"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:47 -0800
X-CSE-ConnectionGUID: 46iDDZcGTZ2pcC2YYyn44Q==
X-CSE-MsgGUID: 5O7uKaxETW60vc1FUzft+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14045879"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Hans de Goede <hansg@kernel.org>, Ma Jun <Jun.Ma2@amd.com>, 
 Evan Quan <quanliangl@hotmail.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261120-superm1-wbrf-v3-0-f6c872816dbb@amd.com>
References: <20261120-superm1-wbrf-v3-0-f6c872816dbb@amd.com>
Subject: Re: [PATCH v3 0/2] platform/x86/amd: send WBRF DSM payload as
 buffer
Message-Id: <179640981840.24655.15122678612156433167.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:38 +0200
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

On Fri, 20 Nov 2026 11:52:23 -0600, Mario Limonciello wrote:

> 


Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86/amd: Add missing includes to wbrf
      commit: 4f204d0198f3f999cc88b96045fa7e4cba607d74
[2/2] platform/x86/amd: send WBRF DSM payload as buffer
      commit: ec087afdd6681b536f5f05875fa6918de4da6283

--
 i.

