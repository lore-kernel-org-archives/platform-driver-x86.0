Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136600;
	b=Y+xrbjlMXq4XEHKMOvYETcibeK3dP/tzEJIG/yP1A37+qrKFi8LQJOnWOTYXV+25uouA
	 0kFzL7MFpLuzTPYi4irMBpSl+zcoGEDF4gLcBOkg4J/gR4EwDDnWwjJabjqz6ctFGSSfp
	 poftTyYZSu31I6W/jH2NCXMd272ydjAE/nNsM6/zPsuoAJLAqWP9GU4PSKbNS1+Jvs6ai
	 cFjkuWasIQMrUevKPTs5mSgvE9KjDqXNx4L2yuzHDH4to2qI/Evza1Gf7WFzB1vuTdro+
	 HlX6qG6XJT6/7pvzGz4dYyDQMzYRo5n/de2+pXgLK+pnhzTNKlkRzR1tJeD5oOn4Eug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=EwqJXNMccXFMUBaP9smPRhSJILRlbsZ1z6EBYYEDwHY=;
	b=oiaUdnKgbJ1EN3JyDJmFAF1oREEvsJzYUGtQ8F1UfdYKl3bycI1jF9ljm5SkIbUZe+G7
	 iLkaVwxMOFTiYojOgQZIYmRlIihQyG9Ylh9jWYsHaq+BIXQrETPLb2rJcX0la1JxKB0q6
	 vuA9CzeJuKwkNVDSFTFqH0FJvrUDtuc3dg3/vyKR/0tck9u5I60itTMVm8OKmmbxrKhaU
	 IJJ4mtHP6zImbSLXlma/P9oGUAwvyhY/Fq/Fgqgr+om+rxxR+frIWZKeyCOvKq6CAhsHB
	 cslYRojVVygYcPA0+gLsCgwiazIR2S5FUqI5KRC1RNZ8edf0fAfI9YtBpl80PQ9Aa2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AUgM8XDb;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04373606A31A;
	Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04373606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AUgM8XDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136601; x=1827672601;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=EwqJXNMccXFMUBaP9smPRhSJILRlbsZ1z6EBYYEDwHY=;
  b=AUgM8XDbgOE1WSaeCxCoQqBrqmXlb+7Qt9iLGyD5oCkuhXPxJ0qbGcYm
   3wludvjtTP8+OgVTD3xzWdiLdSvwcNiXwI63eYfNw/xNcClI0Lt2MjOwM
   MhlyVadRwoJ+CH+kFFU0Ths+ZxkMpDfY+K9s3CTBeRmozLtm5ac2IIMA5
   cp2IZgUIWGfZ3vE1Fg4cqfMKtXwuadcDm778xO9r2ilmrDCvrv+q0Lb+f
   rCCwB3atmSgnRzs9m96bBi79eO0tU7xcpJFPjOH4dRWDv2sBGFbJGgXTF
   FI5oqCYBnSmfMNnfjNL0ZPEJA1G8lp4swbEYrqOT8ungrBdIKZcrAjcoA
   A==;
X-CSE-ConnectionGUID: rKToSVZrTc60BTAaNna5KQ==
X-CSE-MsgGUID: LHeQVhJCSQaekfbUsPyEug==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4909662"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4909662"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:00 -0800
X-CSE-ConnectionGUID: gojEMTm7SWWWGXh2lJNY4A==
X-CSE-MsgGUID: JDdhHZ7eRP6NWPWBYw/moQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13389266"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:56 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, Sercan GOKMEN <gokmensercan@gmail.com>
Cc: Moad Tarrih <tarrihmoad@proton.me>, Burak Goncu <burakgon12@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127-b4-asus-wmi-b9406caa-kbd-readback-v4-1-9bfadcdb4293@gmail.com>
References: <20261127-b4-asus-wmi-b9406caa-kbd-readback-v4-1-9bfadcdb4293@gmail.com>
Subject: Re: [PATCH v4] platform/asus: asus-wmi: Skip keyboard backlight
 read-back on B9406CAA
Message-Id: <179613659111.15932.8795137933169611532.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:51 +0200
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

On Fri, 27 Nov 2026 15:04:06 +0300, Sercan GOKMEN wrote:

> On the ASUS ExpertBook Ultra B9406CAA (BIOS 312), DSTS(0x00050021)
> always returns 0x550000: the presence bit is set and the level is 0,
> whatever level the EC is driving. The DSDT builds this reply from
> constants and never reads the EC. Writes work.
> 
> kbd_led_get() stores every read in asus->kbd_led_wk, so each sysfs read
> resets the cached level to 0. sysfs, UPower and brightnessctl then
> report 0, systemd-backlight restores a dark keyboard at boot, and the
> next Fn backlight key press always gives level 1.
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
[1/1] platform/asus: asus-wmi: Skip keyboard backlight read-back on B9406CAA
      commit: 78a91ea3123cb64874e51aef8e685ecbc4931c90

--
 i.

