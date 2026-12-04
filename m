Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409812;
	b=wL3bKOolynj/o0EHLhpkXI4B2XlqxsT3JmJryw8hFca4lmg5pNCrlB4xibr5rC8ZIAGk
	 jM3tPZuv2Fu8SYwGgkleGlP5eiXRo1WQbikdNp/KuJDwPntyGVxl47LTugPoR8V4ZKIR1
	 1dsRu3yKDnOAIAJjmHqChpcPWJ/ZWoQp1kycKm9RqyQZ/BWY293HtgqwjRli6Un6G18PI
	 a+R4dbyZiz19m6O6uVCyIVThEaU/YWaQgKaZnOGOlwEHUTC5bmGOqDYb0ioUmunjasEhO
	 VQBC1gHK6+X7Xp6lfLs+BYzNz7RbV2kPFE0n8Bk1KflZRM2uUpQVWOsU3AYIMj37xzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=FwKeIQtk+9ahlLq9+G6ZbChOR4exK9R7floixRy604s=;
	b=WITnYtqq1q4FUxsXSkv/oUoObHZi/O2Un5Je6thKZan6TmkAVxEyPUZj7bh/owX2DOQC
	 eTNyOUCf0yH3UPBGKRJEohhS6wB5GdxY6Rl4qj+u21Y/dR+rEIsxyA6l/mNFH+bU15pBN
	 N6Ji7c/UmrCaUnQgbq7fhaogW7ZCSbFsQylBDL2ICHb+SWaU1wyWKo7Q6g5xgebRf1jC8
	 mmBdwhnie1etmRxs8NFykM16WJZRgqde4NXBmuJJeg8Y2XAPhZAhhF47Gc3x03dZe8Z2w
	 22PHMGAEnj+yFvUS9+SS81B3eKnzm5OFfwnHrUn6/nf0dqJwJzw3ir4oVpPP593rSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsA52JQH;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6324D606A322;
	Fri,  4 Dec 2026 18:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6324D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsA52JQH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409813; x=1827945813;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=FwKeIQtk+9ahlLq9+G6ZbChOR4exK9R7floixRy604s=;
  b=nsA52JQHhdccBRlPh+UovVxuEDO9k6Q71TTelnjjtm8AnvJejbu5yGp+
   rwWURaxBjB4Ad/Xz3IGcs76RuUjtRbOj4U6xcGGfjsb3EZaecX+HxL5AM
   mljCi0tLqKjNpwrNqILMQoveVUgGuXMyfonde39MfsDOd0MOn+OrPCK9Z
   fAW7nEt8huj/xLiW4jHXjRvByTLp98G2BCVLj3RgIiBCsUlSKZYtnSuAE
   J/7TdcIax3YJmIm4Rzbj3StVUgJ543sqUBybfnlX7PqL/EdmIj82FJ/Nb
   Mj8taaI6i9h3vuMVToqBMxTJnsFN+xthIF5HeXLIMTLWKt7prd8KKLlEg
   g==;
X-CSE-ConnectionGUID: UdXFpuyrQeq5PiYbGxwOdg==
X-CSE-MsgGUID: F37AFFMhTQusKhy7Zzcn6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313160"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313160"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:32 -0800
X-CSE-ConnectionGUID: /ftZMZFjRty6XmsdhqVvmw==
X-CSE-MsgGUID: HL6NeS0gTRmUVtTMwSQzZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14045842"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130221229.4146100-1-christophm30@gmail.com>
References: <20261130221229.4146100-1-christophm30@gmail.com>
Subject: Re: [PATCH] platform/x86: uniwill-laptop: Add SLIMBOOK Executive
 (13th Gen Intel)
Message-Id: <179640980265.24655.9618809755044462011.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:22 +0200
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Mon, 30 Nov 2026 23:12:29 +0100, Christoph Müllner wrote:

> The SLIMBOOK Executive with 13th Gen Intel CPUs (DMI product SKU
> "Executive-RPL") is based on a Uniwill barebone: it provides the INOU0000
> ACPI device with the ECRR/ECRW methods, the ABBC0F6x WMI GUIDs and reports
> EC project ID 0x18 (PHXPXXX).
> 
> The BIOS setup option "Battery Maximum Limit" (Mobility 100%, Balanced
> 80%, Desktop 60%) is stored in bits 6:0 of EC register 0x07B9, which is
> the register used by the charge limit feature of this driver. The DSDT
> names this field CGLM and _BST reports the "charge limiting" state when it
> holds a value between 1 and 99. The charging profile register (0x07A6)
> is not touched by the BIOS option.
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
[1/1] platform/x86: uniwill-laptop: Add SLIMBOOK Executive (13th Gen Intel)
      commit: 06a9e90271b58bb4f9ed5e2cb07e50ccbe065191

--
 i.

