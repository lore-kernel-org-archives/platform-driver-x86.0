Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905368;
	b=LlP0418dk0ffqVjGzX4vhCW095CzCOoXy5SeUqGjyHkGZKB3O01Fi/7pDS04xaBQDPB8
	 CqDBafmkjdwia+9f2h4Z/vvqj1+g/rJt3eD4VY9Yv949zypsEDQJ1qulUig070UHGl1ZP
	 aga3GI+U+jRmbiUHP1WTn0EUFiWzK1EYlW62JnOvQjFzZCLat+Ofl591iiv91ADT21kvr
	 BOL4vX6LAsS2qhxm0QYJlW/JGwaOYQZwWoRSafkT//k3hfD9nCHKs36/4dOJVIr65hjcL
	 l5G/ZXaZAnLwLoww9YnGtXjrd7Cm0cLR0iZy5D56+UiRTrfuz1g7RuQcVlKyJ7lKCHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=SJwRHfw+81NJ4AtdkiqkzI/xQ8Ma3gXUxcBT1IzKitw=;
	b=s2egDDZIGhi2vvs2MnKp0ZL5GRTvMfrScmjlskqvi5gEdpgqLV128TD1FM8qo4iiFkeZ
	 0avHASms3wGM7tQ4VY018kwZKxesyN/SyljOp8HFKc/0JlylxFSzkdlYLNSD+aW7QZVkq
	 QwdRerK/b/IQsA7VJ02MjyAs3vdf6r3PHY6Y29Dek96TA5bkpIF4VxW/sAHJjMq++YSi3
	 41HqlBaKrhZNRsL63FELytYiRXdrUiW4aVx0mGwOi182ZG6vZD5LSCMVC6vdkpKNzCP5X
	 XcBPXCXyMAYEChTreNcIvM5vUiSYPMtEWPNi+lnfJn+mYh/XaiFs+H86DIEFBaTK7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=An7tKyn7;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CD6606A330;
	Thu, 10 Dec 2026 12:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CD6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=An7tKyn7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905369; x=1828441369;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=SJwRHfw+81NJ4AtdkiqkzI/xQ8Ma3gXUxcBT1IzKitw=;
  b=An7tKyn7tKM1LBnXiVACtBPCCoc9bP1e/33dR+GamXRj+1QIzuOd87AI
   pCNtpDy8cVMcgrXbTTNJlXns8uqtTAy6Hh5poHWfcDrrVYbKJ+VZPAhWz
   w/JkeVYsQv56cp8iZiJ2BIxOxACHedKe7wOXvn4fUE7uvtzC5W520nmZ8
   BSEG5+ULcQCyB2waIKDlt0WaR02tgXAyxzXzBdPb5v9vCnSfjpDgR1Gvj
   Ooz3krUTAwuVyFJm+C1ajT/tHGZ2cxEYR5V1CTXl4umlnA7qxkli7K/NC
   Sruqj0VI5HdlZenfSKdwP964BRMZCyXS0RgqhKQjCWjoD6wLV4F9GPUQO
   w==;
X-CSE-ConnectionGUID: 0OjOTo+XSTuPmKTFlwI0vg==
X-CSE-MsgGUID: N80V1tMMSiy/4vKfldFTdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5809943"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5809943"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:48 -0800
X-CSE-ConnectionGUID: Mbp0pRpZT7KNERLPL/5JBQ==
X-CSE-MsgGUID: PFfzq+8/TFye+3J/J3wN6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15766518"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Tero Kristo <tero.kristo@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 xlpang@linux.alibaba.com
In-Reply-To: <20261125092244.3641945-1-qinyuntan@linux.alibaba.com>
References: <20261125092244.3641945-1-qinyuntan@linux.alibaba.com>
Subject: Re: [PATCH] platform/x86/intel/tpmi/plr: Fix CPU selection on
 partitioned systems
Message-Id: <179690535859.7055.15966900648131779101.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:22:38 +0200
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

On Wed, 25 Nov 2026 17:22:44 +0800, Qinyun Tan wrote:

> When a package has multiple TPMI partitions, PLR can report the same
> CPUs in more than one partition. For example, on a single-package
> system with 72 logical CPUs and two TPMI partitions, both partitions
> list CPUs 0-35 in their PLR status files. CPUs 36-71 are missing.
> 
> Each partition numbers its PLR resources from zero. The driver compares
> that index with the CPU's power domain ID from MSR_PM_LOGICAL_ID, which
> is unique within the package. As a result, both partitions select the
> same CPUs. A mailbox read or clear on the second partition then uses a
> module ID taken from a CPU in the first partition.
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
[1/1] platform/x86/intel/tpmi/plr: Fix CPU selection on partitioned systems
      commit: 3be46620b9fc829dd094d04be68d2e0ed27a82a1

--
 i.

