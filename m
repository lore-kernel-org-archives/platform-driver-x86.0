Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409779;
	b=YnXOsHzgJpi9RgeAiUFLOAkG+2tJQFBt1QeDoTQr3JhtA2bE0Svdb3ZBhr4SndDyW029
	 PYx6TuB3mSX/EgZ90Paror78EgnYlv7orlMSdTS4eamD1x6GD4ljDFajZQyMowOgd7tX0
	 JW8atMDgnBc89KbIhusMv6fNkShgfNwlWrd8e8vlol5v+N87qzdCglzLkuqljqb6Af8cL
	 gBRSpXnbxsvl29RL7frjtzWdOvIpCCxYjXVi2ShxLHoD7yoC2j2taj3C4Uyh9an3FpGba
	 ercVDX0k7rUuAjcAxbL/vzhLieZLm/VcoGxK/U1Ca9xRph9pewYN3vCY9Go4MwYLODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=w98ibStYqCIobIuNHlQiRsdSL70apq5YdfrNzaABd2g=;
	b=DVKVt/2V0qA2j6Ml0oMeou4NK4BhIdIWcUI2r2tQkBICMJoawjzMwxNOAx/2zUegYhxW
	 v7epWnqtEyZRVMxtEyDgBGoqXFn4/1E+qbc/W5o3t8xExLl74YHBiM+0eMsMJjhCmKelX
	 lkuYJxJcKVMOI2gcR7d6SGepnzZaS2MSyye8cwUWMMDzt9yw19X/khLczy1NFy7lSEcPe
	 ImeKpvmMX6wVwq772O06CCosLwz7Al5kMvi+HT/3C9pYc+C8pNfZVen6udh3sRf/7DJsL
	 psWipr/rfg0lmKP51u3NgiB2gbmhqVmuLsUdAkc7oIcgoQLW13Z3JObnUSnfD4C8pWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLdZw8A6;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAE606A322;
	Fri,  4 Dec 2026 18:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLdZw8A6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409780; x=1827945780;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=w98ibStYqCIobIuNHlQiRsdSL70apq5YdfrNzaABd2g=;
  b=WLdZw8A6MyTanrL7A2uboXrNXojuOoWxhbiN6AL9hgTZt6MIvX3cPS2b
   b7UB/agjm+HJZcnd7YOn2y89+F2teJWAcYhE7P92ScQoZpcOoGQOAeC1S
   culPzMojkF2oHrepi6uIX6r5mqa9oLTYNKB6NVgG8471zRWcKnU5sksxw
   yMFKauX4+vx42GLWKFN+woFrjCV9+eBkbsHuTPLj5B5xkcWUq8l2n4mPX
   g0RSoQsoOjuAzCwGgBB6hE1IFkZK2mASPSIfW4gKYFf9BzLzyhFobpal4
   qKSB7R6uLWJFbIKxVouMvZ48kWWbMkTTfcboGtIWk7lP0cOi9kCjSnG4Y
   A==;
X-CSE-ConnectionGUID: LzjmCUpwQQKdFsAozYqM3Q==
X-CSE-MsgGUID: efJwvihKQWGWCBo8/NuKzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5407378"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5407378"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:42:59 -0800
X-CSE-ConnectionGUID: Pc8HilurRR++5FtFg4vgDA==
X-CSE-MsgGUID: t2YZmlErRemzEzZNrgTXQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14437665"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:42:55 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Vishnu Sankar <vishnuocv@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Huang Wei <huangwei@kylinos.cn>, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
In-Reply-To: <20261204115429.177264-1-vishnuocv@gmail.com>
References: <20261204115429.177264-1-vishnuocv@gmail.com>
Subject: Re: [PATCH v3 1/2] platform/x86: thinkpad_acpi: Add helper to read
 fan RPM registers
Message-Id: <179640976862.24655.8018587857197070381.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:42:48 +0200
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

On Fri, 04 Dec 2026 20:54:28 +0900, Vishnu Sankar wrote:

> fan_get_speed() and fan2_get_speed() both open-code reading the 16-bit
> fan RPM value from an EC register pair. Move this into a fan_read_rpm()
> helper that takes the register offset, so the following change can add
> another register pair and a different read method in one place.
> 
> No functional change intended.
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
[1/2] platform/x86: thinkpad_acpi: Add helper to read fan RPM registers
      commit: 9d5a71c29d7bcd302d9b39aa8fb9e157df15935c
[2/2] platform/x86: thinkpad_acpi: Fix fan speed reporting on X9 Gen 1
      commit: 94f56401ac6e9316708574c40d5b87ee125459b7

--
 i.

