Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638938;
	b=bKLTUmKevFpBGy08pq9rdYUSmnth47j3pS3JkhRfDp5JHH03DLeC7OUrLJPjeKqMQRnk
	 3lO0ULvhrUSEJgGFMr0N5mvTPp9LIL/xCXwJVHP4OiWTQFL/QcF0gyxbqO/pzS70ohiZ+
	 O7+s47c0/83KAvCn8Tgf7PrndLw/W70ASXlEKffNxJP2i0X3BjUBAcNhqlh0TjGFkD2o3
	 6XsmJyVy09A0HWAISvLbT29E5QV9ts2eOk0eyZNwz0Z58/EFvUq+qUelIFYrN4v5/U4d2
	 fMOh7O4pCIH+f/vGv3V5Asqj1V+rNCqlVxW4EbMkdio1pt9DLwZr/dMN4C4WHKTjJ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=/svQ3M3SNFLu2koky/gL2h002+hyDZ81wDkRQFaxDg4=;
	b=3IgEo7qTMCw1zqfBnIfpmNAh+Kw1Js3ji+lfFRjt7XUXZiq22oPoEyjOh1LnuQJD9D3W
	 tqrXkKBmkM1O4NuO3/QO9nTkTwZ9mBcUZrdWjx3hOPenhpYYeMiqSqRzNtyBsxjPBu96d
	 QnK9GOyyeh9gWslFfVvNSv78F6ESFPlGdHKLZ9VmrCwXtW0trvusTsIOR+gM+HfTb2IQy
	 LP02wKvluDvMIdkWvM7I6fgz8/iRWXrai3l4YAU6aU1xHWQ0MVRcljkIvYtcVZaiwstdb
	 i13z+5+mq4HcC7HHAE0CRwaQ5IUmVJJKZwt0pxvqXeMUn5MFusfJuB/4Z7Q8CLr53Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJStsPXV;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1C6606A32D
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 00:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJStsPXV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638939; x=1829174939;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=/svQ3M3SNFLu2koky/gL2h002+hyDZ81wDkRQFaxDg4=;
  b=hJStsPXVoBKv9Hu06YEgweP7aOJ0cqZ7+hPd2M91z0diVfa1vQuvv89/
   /4zBHawrBHFFbFWHsiDvS4F1GV8rYm3Fb9BeexC59fpI1c8zCyfFBLbqc
   7gUxSTEPtpI8FxbBJqYAbxzmJOsa9XuE7T3qMLuQ2HXCEqRt/k7DByT7m
   yfZAKttKEfoErDxS3qZcZ+oEtR0x2TE2RauU8gk2ihzXcqhUfMwFxGKhR
   Nqixxs78YVUiCHc+42YngthDfdrAkTc0I3WiuPbbslR724nKYP58LRFKy
   9etOVhbqgfh0YeQw9YqYUkiqSH1fSJis9SmvIIux7PKvQjd4Hvyr2gvFL
   A==;
X-CSE-ConnectionGUID: zB+3bIKEQoSVggQAH0HKkA==
X-CSE-MsgGUID: IiQ+1OwhQXm+y9/Pl1As8g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6750503"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6750503"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:59 -0800
X-CSE-ConnectionGUID: DIYnsG4dSLi9kWckE+hJsg==
X-CSE-MsgGUID: 5C5iQkSdQ4ufKZQRXDALXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18289098"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:57 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Zicheng Hao <hao.zi.cheng.3.6@qq.com>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <tencent_8B314AECA171B8EF7D1A783A715B3B5C3407@qq.com>
References: <tencent_8B314AECA171B8EF7D1A783A715B3B5C3407@qq.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add DMI for OMEN 16-ap1xxx
 (8F06)
Message-Id: <179763893133.7007.12475816708944774009.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:08:51 +0200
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

On Sat, 19 Dec 2026 01:32:44 +0800, Zicheng Hao wrote:

> The HP HyperX OMEN Gaming Laptop 16-ap1xxx (DMI board 8F06 with AMD
> 9955HX + NVIDIA RTX 5070 Laptop GPU 8GB VRAM) is missing from
> hp_wmi_feature_boards[], so platform_profile is not exposed and the EC
> stays in its default balanced power limit.
> 
> Reading EC offset 0x95 on Windows while switching the power limit in
> OMEN Gaming Hub confirms that it matches omen_v1_legacy_board_params.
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
[1/1] platform/x86: hp-wmi: Add DMI for OMEN 16-ap1xxx (8F06)
      commit: e6e003f3b966d582d3ee1c0b2bd0568f87dc7cac

--
 i.

