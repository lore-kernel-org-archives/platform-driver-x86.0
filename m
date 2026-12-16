Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433779;
	b=Z/+u/vpua32oQIkIaPPxtaPGjXAAh7rlXKrKb0MPehSKKyjt4PlOJgzB67JqF/4zZD8K
	 lcJiLmJCnkw5UkYzWBFUuURtaM3o0wKkzUi7Qa1k6zSXcl5H08Ct4mRANxwrSG2syxFL1
	 eRYwDF4XLpqzYM8Gcgs7ZWqchi9aMTcHdmarnqETFa/OmxnAIgTYeSjkJ4TKPtY6ZW4Vj
	 NDjOuUVgsDSm20zzLv03bk7bO0MNyRrpqQZsceHbFmsaTP76ioPOghyaMzOe9ClmBjFc6
	 s64kLFNJ26gpr4z+QcjFY+pYUF19s3RGoAe388jQek+hUiM5Fo4QR3Z/39TmiTO4BGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xDlRh7yP6u6A1FDAgtOjci51A9aZFuZ7PQzIcUAPCm0=;
	b=MIjjltEvkMr5H3bKn6Z/mpi+4qWOGa9Xw/NdzpVRBUFWri2XbT2yVG2WXrU1hnDmoAL7
	 B+NhyqKiIlNnnhQ8ADe0/x8ikpO9tgveoimpoPfZi8pCGukhfYG2DmSiwqbstarglDgzG
	 u0WAfhrLSwZuqEGJN84QoyyRlmFb7hqW2HXiIKytedhw9RZuC8QFsYe+2OtGFzxbup4ig
	 XHN160Qv36/i2OeKAPGcJAqIX5IzVlSY190w/0HbJYdkjNKuCtwYs5HD3cnY7cwURg/hH
	 YPI7WXuZ45YFM/DS7OAlhWJbhleEFe2glAqCnQ/UM8OLsAT/9Nb4g3jtcVq+C8+zgKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QDlNW94q;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EB8606A320;
	Wed, 16 Dec 2026 15:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QDlNW94q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797433778; x=1828969778;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=3VHXCp7Cp8Rzy4kc7e72DbxYL7R0641ogiDarvHQEsI=;
  b=QDlNW94qC6ZoSmEY7X+akpT76XtwGEQ8EbB8nhsO9ROjCZvGU6qlybN2
   UELSggx8EPhgVgbX8i+fijR7qpumYfCPkg1l2tYUCGeb/0Z2c3QBkXvno
   AW7+D9uMGX0flwplPdisaX1S4aslFs1osRrWYd2TmOcUhiV6yvq7hX4xK
   Wl4OWLXjp0j9ke85gpPM0o4HA7qZxWbmHb2lA3UPwFfehj/dvWeJzgR+b
   ViGKMbeiXA0z7aGOZtw0wUeTQwZdEkINYm/HKje26r3EXLmnt0WXaXnAZ
   GyxCOx7/fOUysc7Fer/5RbgKN8VFuUdjeerxue9aDUz4IdJw6z/GeFf5V
   Q==;
X-CSE-ConnectionGUID: 0kgwIdcATCSfCUdj4c6nOA==
X-CSE-MsgGUID: cGDNJTelSmK7xeLiMGndWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="155046"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="155046"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:09:37 -0800
X-CSE-ConnectionGUID: oR5Ne6VfQo6+9t5As3LLbg==
X-CSE-MsgGUID: a5I4LkjNRCCQ/L5VUnU5pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427689"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:09:35 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Slava Birin <slavabirin1@yandex.ru>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anton Khirnov <anton@khirnov.net>
In-Reply-To: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
References: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
Subject: Re: [PATCH] platform/asus: asus-wmi: Cycle platform profile on
 Fn+F (0x9d)
Message-Id: <179743377098.10648.5974770234516103790.b4-ty@b4>
Date: Wed, 16 Dec 2026 17:09:30 +0200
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

On Sat, 12 Dec 2026 00:19:32 +0100, Slava Birin wrote:

> On the ASUS Vivobook 15 M1502YA, the Fn+F fan/performance hotkey emits
> WMI event code 0x9d. Commit 3c75dc44ad11 ("platform/x86: asus-wmi: map
> more keys on ExpertBook B9") mapped 0x9d to KEY_FN_F, so pressing it
> only reports a key event without changing the platform profile.
> 
> Call platform_profile_cycle() on 0x9d when the system uses
> ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO, matching how asus-wmi
> already intercepts 0x99 (KEY_PHONE) and 0xae (KEY_FN_F5; see
> commit 601eb4c8e150 ("platform/x86: asus-wmi: Modify behaviour of Fn+F5
> fan key")). Systems without Vivo thermal policy keep reporting
> KEY_FN_F.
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
[1/1] platform/asus: asus-wmi: Cycle platform profile on Fn+F (0x9d)
      commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8

--
 i.

