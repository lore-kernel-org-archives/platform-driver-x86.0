Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432304;
	b=iobztVXdh9bQwqtjJLYsxkoqeaDliIinVr6J5FCA0bIumnuT89FFmDGr4/mV0UT58wql
	 eiJCXt4rMi3DHFQCQn/wpMVT3DEQZezFMsmq2kEcWWQ4VrRQUCnUuykeHts/AUndDChvE
	 igQTVUYUAjAoW5DuNAifOO4ruLCyqPaDYlfcVZSkuIra5aFcOTK7pyVOY+UDO7pmWlEQs
	 ceCjeyTBYWRWGGEq+iUDTHRPEbOq3/JEj+oP/bhh1mwuxPrINJUPkCgP+T2CGkY+mFxMV
	 A8Tp7SUm7621yrAax6fr8F2+L63eZaMBLpbpKoCNf4Bud56bmZKltfB+GdFyfcS0hHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432304;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=LSg1gHX0BCqpcAIJJIZZR2TmbgHjhRidKKDFvLWJfV0=;
	b=qZvfPmpT76un49D8gou+FBQtlXVPPG/yQXsqU1Gk+VI24xZeTuJkqriD7FYDzVrO+/No
	 7eSH2pj1Kqmh5+inYRUJcM9QNZSIq2IbqdJ7LmXLfZAMuOULSWqlPpD7SUeqMJbNfKmB9
	 N9HWluqrQiiBFJhmiJeDkVIoAvc/plWLOGPJ92Qbu5tWmE1FXZnVC6VthsxwYpSfU/PHR
	 uq+PSpwCkBcdrIoJcadidhwgLhQo/Z02V9TPMz0cg7I0Va4G39fG9L6ItOzsZhaDcoON8
	 tr4NUHTucUhXtvm2fafnHDWgoFuHFpALsmLjipOP49CmYfpoiVHAsvuo8mAZR3YbgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+apdHRE;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C55606A329;
	Wed, 16 Dec 2026 14:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+apdHRE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797432303; x=1828968303;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=LSg1gHX0BCqpcAIJJIZZR2TmbgHjhRidKKDFvLWJfV0=;
  b=c+apdHREUj6jDEdsgqB78SziHwjJsezko+cole8Vutf8gNCpf2F7j3NP
   hGyQrgej6vA9voeXy4gXUiECfDtnBUhn3Kn0mmYbdK8l9EMqlTkdYRB9o
   LY5F8SJeG5gW0BPRhb4gdISY6ZqlNKQ53ajMuTmSlRegeCL0V76LON6ij
   j6Q4HctqDorFosvr5dT8Xv6yXHR9RLYWlzkp71Ml889F2vva1waKJ4B7V
   6SBZcX0F6VCfJk6a/jhHo8pzpebUsD4sfEizifFKmWwvNJKjGfEU8aLjc
   0z/pz++6yZp4tryH2t+yQjWuk3wyRDNh3pPxInR1bHM09+KiOoKY6mFXT
   w==;
X-CSE-ConnectionGUID: /Um2G7crS1KtEvMR+EDe9A==
X-CSE-MsgGUID: 0zfHe7fuRTmi2sS5ar7kug==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6465424"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6465424"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:03 -0800
X-CSE-ConnectionGUID: hoUIxu7ISCK5XdYa9Dnopw==
X-CSE-MsgGUID: qRMgQ5ESQTSvYx7rvGNZWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17424188"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:01 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Slava Birin <slavabirin1@yandex.ru>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
References: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
Subject: Re: [PATCH v2 0/2] platform/asus: asus-wmi: Rename PM callbacks
 and restore battery charge threshold
Message-Id: <179743229612.9051.14757266922691922527.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:44:56 +0200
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

On Sun, 13 Dec 2026 17:49:15 +0100, Slava Birin wrote:

> Rename the legacy asus_hotk_* dev_pm_ops callbacks in asus-wmi to
> asus_wmi_* (as they manage power management for the entire driver, not
> just hotkeys), and restore the cached battery charge control threshold
> (ASUS_WMI_DEVID_RSOC) in asus_wmi_restore() after hibernation.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/asus: asus-wmi: Rename asus_hotk_* PM callbacks to asus_wmi_*
      commit: 2666f0dc2a7203000cc3374218481674c15e84ff
[2/2] platform/asus: asus-wmi: Restore battery charge threshold after hibernation
      commit: 9d56099968b232f1b8fba21abf92a8eb9044650b

--
 i.

