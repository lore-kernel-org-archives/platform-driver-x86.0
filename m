Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638932;
	b=Vs5tNxrejjy5gl4irg5yCMuyPODzVPvTY2nZWgRujyblZlo9SHVJhFmsfFUT9Ado+uS2
	 nekzib+Hv8w3K9/fD/uBSlLW33fl5nUAKkrG9Lb0KVeDwjOhZIRmgE7361WryyAxgy4/a
	 fmb6Z2RnxpP7ZmIYSb6jhw+UJjTHSQzZe2Cub2ZXuukgwkWDeE0StMPlBVAShrVomMgdU
	 ksK3CcYB+o4eTaCdrfmqiWA66mJHaBBU2QVghh7zJZcss5HIblU+UtPuuVcXVmbwUtEsi
	 RgcXYG1XJrBxPxuScP0ktho+qr1PCSYCID7uvjxIfMa/6baklnvDYFlv2uN1yDTlrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ve9vzecuIe3ImDqvzxFyWfYHJ2K9zZ7bGaxG7GXGiKQ=;
	b=YxC0hUstUoogBxS5FqDCS0ihUBcBrbah43uPSSaX2esdzd0m5X+bnL2phYTyNF2eTvb5
	 Dk6meM4wUB5euzRLUoEvHTsWSXf1OZvUxjL94ae3xbkpJc31iuEeMNMdDU85OBYGFqiZO
	 1uIa+3dcaZgaIpbDLMIZKc5kPPQqrAdwGRRXNqsthnprHOl26a1kCeCAIgq3oaJpZRQS5
	 l2x/V5j4z4aAEJHnqC7Ov4bQmjuUH+n1gbgFT2PfNGi+lGkNv35ysspOqfWeB6qwpy91d
	 T6AdkupnaYTp8QQpw8X98OQhnisNXQ+A4RBuFBRPHFRcR/DzWUbTjXp3364iCtr4Ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4rPbpzH;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CE5606A32D;
	Sat, 19 Dec 2026 00:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2CE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4rPbpzH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638932; x=1829174932;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=ve9vzecuIe3ImDqvzxFyWfYHJ2K9zZ7bGaxG7GXGiKQ=;
  b=T4rPbpzHucTvA+XSx9T5s9fP8m7X6u+gMuBsTJtQkykiRTbmAnn2hbtQ
   ItKxR2DVtKFxUCuVXvtgSetJYA8d6a9NDWGMJpnUsGLiD4lKg9QlmxSO2
   DDowvVf7nNpZzKj55MRaiI6q+i1WTwg5kFhIOXQNulSikAjQ+tafSalY8
   GdFkQwcq8eziWaT3IJoXZkRppwYoNiD7cHqnWuajfdk6VSFbU4ZTLHccn
   U8tTDjvvogZjdJoc2jhuF9KRl2xW4LJt25aTZ8x2fwjYe6VvaizIiR3Kj
   46yYea4JOGamVKl2Xqtn7g7WDrYixVcUi00HofcmEiJ3gnw0Af3VEHLNC
   w==;
X-CSE-ConnectionGUID: lKqiUfLnRUGmT7Q+yl2qsw==
X-CSE-MsgGUID: bv56Wt4XQaOFbQ1rfG9wVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817870"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817870"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:52 -0800
X-CSE-ConnectionGUID: D6qzTWavSsGP1p1IRAz9Pw==
X-CSE-MsgGUID: 0ay9bMjzT72GEb2Kn6IAGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18159388"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:48 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frederik Harwath <frederik@harwath.name>, 
 Jelle van der Waa <jelle@vdwaa.nl>
In-Reply-To: <20261216-phn16-73-acer-wmi-battery-v1-1-25bda1318cb2@proton.me>
References: <20261216-phn16-73-acer-wmi-battery-v1-1-25bda1318cb2@proton.me>
Subject: Re: [PATCH] platform/x86: acer-wmi-battery: Add Predator PHN16-73
 to health mode table
Message-Id: <179763892344.7007.3763072295464557104.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:08:43 +0200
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

On Wed, 16 Dec 2026 19:26:28 +0300, Kutluk Kağan Türkay wrote:

> Add the Acer Predator PHN16-73 to the DMI table for the battery health mode
> to work without the force module parameter.
> 
> Tested on a PHN16-73 (BIOS V1.28): switching between Long_Life and
> Standard stops and resumes charging above 80% as expected.
> 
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
[1/1] platform/x86: acer-wmi-battery: Add Predator PHN16-73 to health mode table
      commit: a530b78c2bd28b501ba1519ffc424b768bbf7ddf

--
 i.

