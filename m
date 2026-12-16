Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430621;
	b=wk1kDraaGY4Ee93BbeTi8gd8gV6xNUADUsO/Vri9RHykyTd2gB5kIZ6GlVDIBdMy6cjK
	 IE1CY8mdjeQpuLv80FTwYVfLx6IJCP2+NWZAIE6cziDbmdfqc0Gm3oJehxm2CncQ1NSVh
	 cTp4Omg28xwHxYDaOhPtrxzroxMVzmoYrmTZK9XqmA9DY47EkxcBfrD7Ja/VN4cqi9Jj/
	 Q+IgMmQN96s5Yp+9EOmN+j8GYcg0p3csRr8RHtl7mbS4L4SsrLl7lYo0+jepglaFmfcwE
	 oKA5BMl3+p+Q1Xiipivo8SXSd69V37kjdl5l5Pj7M2xlTKmmHvZZ2+nHYvhEt/bK7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430621;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=qutx2D5i9JxkaKzcAB4uHKLkAgVkeskj6zxAZa/xpaw=;
	b=QHIaeQ9J6neYcXJHYPr+f5O/EaCzFAFh1sBnX5zuZhPECRzBLRbseCqRCyrcMp5RTyAi
	 XT3EnZ9N4VevFLAcymxxtR/xoogD2o+AiQ/HKmmZs/XJmNTVW+La4k9ECS1s8wtYfLQHp
	 +h6b7Wyyg682fpcKXbVBsB3b1bntF4sGs3iVFS5dbMQrv/UcDBtGCdBPJ+CZ7VZ+y6xKD
	 u1mksRMmRSLbxvI34eg8NogG5AhROUcZBGHYNYEVwSa/YFDniheCJedQM15SjGRGsdn8u
	 qeZ4WBo1vv1ItIy2pzwnOc/hJphvNcvv6/N9IAqroS+tuawzLeGse8Aoo1xFxV6N63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U8dvH5sk;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C876C606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 14:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C876C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U8dvH5sk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430621; x=1828966621;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=qutx2D5i9JxkaKzcAB4uHKLkAgVkeskj6zxAZa/xpaw=;
  b=U8dvH5skfSAjEuGgZBt5IbP7xUgSY0/3pEEqo4NtnnRiyeqoXUlyfe5i
   Px9ghBtROxSiOlqNnoxnLHNLTc8jYDbn9SJJYdj09k19EFfqQz5oKr9j1
   RTJxKnk7EzKdz9xx0XDfCcrWdkYK7lrjp0L/BA9NHOZnF8PTDI0B+UjFJ
   BQwMSlyoK1OH5tYwm8H8A2+ZUAokYJSa+7IC/NMm+wSd6iUdFoxodRYly
   9z5beuRNuxXT8+zjITfs33PX0qgU4iIDbH59nz+oqdeyKCokaSVpFn/Qu
   75pOIAx65Yg8o7zNF/a9ncqNx9g6Uw4dPsmqExP5ubEG2GswiabTEGulb
   Q==;
X-CSE-ConnectionGUID: A/+3T1vQQ2mADYPl0pbBxg==
X-CSE-MsgGUID: 1Y0jmQ2NTV69++LYFdjnEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6422867"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6422867"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:01 -0800
X-CSE-ConnectionGUID: cneMod12SjqOzqBMv8NpOg==
X-CSE-MsgGUID: ebBwoCA1T7SQgYY9yZid5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17311927"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:58 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Jelle van der Waa <jelle@vdwaa.nl>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261214205521.1107451-1-jelle@vdwaa.nl>
References: <20261214205521.1107451-1-jelle@vdwaa.nl>
Subject: Re: [PATCH v2] platform/x86: acer-wmi-battery: Enable health mode
 on more models
Message-Id: <179743061233.6729.16742306292060508957.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:52 +0200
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

On Mon, 14 Dec 2026 21:55:21 +0100, Jelle van der Waa wrote:

> The health mode allowlist was based on the list of working models in the
> out-of-tree driver's MODELS.md [1], while its GitHub issue tracker [2]
> has many more reports of charge limits working on other models.
> 
> Add the models for which at least two separate issue reports exist. The
> product names were checked against the DMI data collected by the Linux
> Hardware Project [3].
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
[1/1] platform/x86: acer-wmi-battery: Enable health mode on more models
      commit: b59a212bfd41506bbb6ab1975393a5607e691c08

--
 i.

