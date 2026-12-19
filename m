Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638953;
	b=efYM8bw5kGxijF+6z0vjQkOIAIaG9BRMqQCtZhP3pFagg5BkV1bc/dAfrViKD8fhMeId
	 +kDqZkeoQeqYjSbrzmN0l5jVGvKfR9VhOyAvIC9E1YRT+7AhCpx6ldpp1K8EXjORjwezv
	 lA+KERxWKqC9wFolAznQADSrNNEKL1+rZVn+6GQjnTEO1Dtfu735V5oIW+og5kYfK9WsG
	 D2u0dSMK7SLfRjnkSmqhLhnkKMQL5cZkj9CBOfIz0m3GLLOie1yKGT4Y/sVSyF8PTR5Gt
	 MyN/WbrS2pHaAWSETULIiKcChvwK8H4vaJSx9Ds+kums9x6K44sUSLlvvvlCChDDf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638953;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=X8GIOQdtdVqMj8GVKEjl337sly9mkNCAKUR4NW/y9JY=;
	b=lfon7Kidi2D/pW5OwKBd2AkvIpHJ0SHAsMpE3DNthPB0dVACWoTRSjCptJWSZHRYIohv
	 +7oMyyLCHCZXUfKCg4PAehzU1ImHMlB2byQ1RICLMlUg8cSQeErgfog5H2DkzQ6B7Xq3m
	 X3YL+C65s5MvpKmrY93FPQmZFK0T4eYpGSR0/nl31zhstrO+UtdQqJOFmcmkq/czke7WO
	 SgUwNqL3A0m9pNBr+T1fouQ18wOsNwopsUQ6R9KEi8XP2sc0gbFr6HlhmXkbKHohEZezB
	 70ukCxptEMdGnBcz5J0xDjWi5gtyjCfwjNQWIDaZdZOPQqy0YRXLYkZJFwICw1HjhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dthEcZEZ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F4F606A32D;
	Sat, 19 Dec 2026 00:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dthEcZEZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638953; x=1829174953;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=X8GIOQdtdVqMj8GVKEjl337sly9mkNCAKUR4NW/y9JY=;
  b=dthEcZEZUacRC6j9PiALx6NlEm25Qd/7euH7TAz/5u/FTvkOJ3mDQtSM
   IaX7B7L4EG6bhmIp6FTvE/ta8D+1GCTUpsGmkiWzPFcK+fRh2UKbZnGic
   B+nXRiTJaahSFNWoTjFs2j5Vd2lGrWHtClbU9G/glg/HJrtFFNoTB1myp
   wBn59OYzCu4oS9A3ueRH9hWm5NGllQXNbYFmDkZ/gOXbh+KwHrnbaGrX+
   OxRKV697163fj055FzBPcPqEKIKzdN0SCG/7lVdz/ZrtDKmSMsPolxjFO
   SSr0jpXB3Y/ethIYLoexqLxmyq77S/hEqloecGUYtQlcVwyi/+bPBkxqb
   Q==;
X-CSE-ConnectionGUID: Hf1OTXsiQJiXYK0IwowLaA==
X-CSE-MsgGUID: jGUVeInhQyGqE6idrVVscQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817744"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817744"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:12 -0800
X-CSE-ConnectionGUID: +0MAxupQTGmVZ5+EnTU0Mw==
X-CSE-MsgGUID: 09AYKp7jQ2CqB56ogY/CXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18194245"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:10 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Nick Myers <nickbmyers217@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204232357.694549-1-nickbmyers217@gmail.com>
References: <20261204232357.694549-1-nickbmyers217@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add HP HyperX OMEN 16-ap1xxx
 (8F21)
Message-Id: <179763894587.7007.18302444518610337745.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:09:05 +0200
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

On Fri, 04 Dec 2026 17:23:57 -0600, Nick Myers wrote:

> The HP HyperX OMEN Gaming Laptop 16-ap1xxx (DMI board 8F21, AMD Ryzen 9
> 8940HX + NVIDIA GeForce RTX 5060 Laptop GPU, BIOS F.04) is missing from
> hp_wmi_feature_boards[], so platform_profile is not exposed and the EC
> stays in its default balanced power limit.
> 
> Reading EC offset 0x95 via ec_sys confirms it reflects the OMEN v1
> thermal profile (0x30 in balanced, 0x31 in performance), matching its
> sibling board 8F1C. Add board 8F21 to hp_wmi_feature_boards[] using
> omen_v1_legacy_board_params.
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
[1/1] platform/x86: hp-wmi: Add HP HyperX OMEN 16-ap1xxx (8F21)
      commit: b1eb4fe64058ff33664a5fb9644e153c20a822e6

--
 i.

