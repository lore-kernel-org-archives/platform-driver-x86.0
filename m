Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638946;
	b=w+mBNwhzTFauD8P4Vx3LQy1gdPqA0UYD7Rmxc4Ndy7TDiIHp7JmJ7yp754ROW5Ym2v7l
	 pfyjXf0R25L2DlAaenVhl0Wzcoqwg885ORZhnCO2yncxgzC0twBkV2ivgiGZahJEdUwtV
	 vxgFJHExgiTK+yo5mo8pP1kmUEuphcrB3EMO1pG7TIKVD4JNw9kmD1CfCoFg+fvMs3yia
	 3rfgXhhyIe5mYbQ2NA8F8uJegEuc5YJ8Ubqii/6Z3pQApU2NuhQmRNH+gzstRxvW7wro+
	 T5m4xxUuyRJ+XrfIYUAdHoHDJFUUI5NOslJFruj9MjUbiRn2qqDOBf0ToHZh8ygHkig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638946;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=LSaujnZZSE+/zywHYzKB0hY6Cr9ZFUnyc3V6LM7Rhjk=;
	b=0+xzSTC2KuYUzUq0PnlB/2tznVPJjk6Ddd2/IK1GF60eZcoVQmOFtpulogMaAhDn9n4N
	 7+CyRuGA6VybYHeddIRYxlsMCCFc1Hm5nvwYTCmv/1ec8NHA/FL7IEwJGD3sEHcbd9FWZ
	 C7geYHcaMV85B7qx7hUcLL6i/D5pZqDNjzI3OeSVb2kBFJVMzAMpt8/ncCyRspf2W/r4i
	 kVZIDCT43E9EZ1Q2kQ2Ho+1ap0A8j1kNQQYrDUP3AZ0uRaocIvB/YZ89iScnX3dYqAApF
	 VcQGOE8nVCv+EK7MKA77JXqVt93bcY+fmIwTLh0mRcHNoDVxvTr7Vm+Gt/u7ep5otsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O7jpOhlT;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367F2606A32E;
	Sat, 19 Dec 2026 00:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367F2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O7jpOhlT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638946; x=1829174946;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=LSaujnZZSE+/zywHYzKB0hY6Cr9ZFUnyc3V6LM7Rhjk=;
  b=O7jpOhlT0ZRICkbt8IPUjPaM/h9MhzXCRSNpBGhlpiGgvyu3E7lmZtqQ
   b+Qk7JPoCy0E+ZvebcS8hhQns8khu34PpD6Wzcf0pc4C0+w3Z7tkNrcna
   Nn1YjDe78cdVMnaH6L3j15XJnxxcGEcEN+vPhP0G+cAOl/9nKeeuFRIrV
   lVB93CXE5uQyISCtmR7AcOFaTjx9ouMFVJ7A5xPesA0uWVpG+7JmMhxt9
   uZ9ROecS1VzL7ntxsk9z/5LZvtvMYshXvj6PbWyaoZ63EDBLi3FVBtprX
   12QXG9nFxFgmG08MPTFOyf+ue8xgVzHM+LQDtq0tXy0UeK7y56rIooizK
   w==;
X-CSE-ConnectionGUID: Zr45d4DySwW/A8DZUIKddA==
X-CSE-MsgGUID: 4wtFdIhoRVKlndTDTOqXEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817734"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817734"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:06 -0800
X-CSE-ConnectionGUID: Sg0ssr6wSum6jjKcSnPE3A==
X-CSE-MsgGUID: p+gpzN/dS26Do9ytefHmUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18194223"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:02 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: corentin.chary@gmail.com, luke@ljones.dev, denis.benato@linux.dev, 
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
References: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH 0/2] platform/asus: Fix ASUS rfkill callback and
 teardown
Message-Id: <179763893809.7007.2600264028686250741.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:08:58 +0200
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

On Sun, 06 Dec 2026 09:56:11 +0800, Tian Xuechen wrote:

> Fix the GPS rfkill callback context in asus-laptop and the lifetime of
> the rfkill hotplug workqueue in asus-wmi. The latter keeps WLAN rfkill
> notifications working when another driver owns the PCI hotplug slot.
> 
> Tian Xuechen (2):
>   platform/asus: asus-laptop: Use the GPS rfkill callback context
>   platform/asus: asus-wmi: Fix rfkill hotplug workqueue lifetime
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
[1/2] platform/asus: asus-laptop: Use the GPS rfkill callback context
      commit: 24e6dbdafc33a4afb2284711cca68f71d505264a
[2/2] platform/asus: asus-wmi: Fix rfkill hotplug workqueue lifetime
      commit: d38c3ca09967c58950a13df75a87375282c1856c

--
 i.

