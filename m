Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425891;
	b=MXP2hKA1cQVQAnDzXH/fkhm7OQcFQbkTH3axUs2VZBYBZ320aNv476L6ThhGqi8P/LZe
	 d0Pn0ma8RVv+D2wZEPYeoNbwasfSoLSrdwUzzYP8zLI8eZkgiZnf4DTRqfA7ZtX52fhvR
	 D1BgsigN0azekTplpoaZjQYa0/3cQOM1+0KxOZetTeEOcSNftvkzPSeQAnvpCkFimfxVJ
	 9nN69BKri9Dy2xhOnBXFf9ZVp6B9Ls4iS4WLXQ0k5PJxS3G2V4A3v2/tgdcmEOwoxwir+
	 zr6WGvSZIsMCXeIL7YfZ5ysyAVGRc6Au8QlxJSyctiBlZM6z6w4euKBv8V+DEaPzhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=PWEy9G+u7OokFdRvozoKJmXzvokRy7pUf9vH9Hc6VCk=;
	b=m1pjNQ2A3rTN0P5EousJQtoY9T5t8psodgxHxu/ms6TM5vd2Huf2vJ1tBgAQXS7AdAaN
	 R8DJ9AZVbGmV5ZYYVtzypprWVTEG+NiWyXvxA4Aivw8xi7PqxEeGY5H/Up53w1Paem2rt
	 x5J8mcCXW0sxVr+dwkTGE2o19Ow+n8d9/5NUS8xpW7nk7LuWQrsxtPoTy/CyAe1xCzh3L
	 OS3yoRpfqq5ZCQU4EgfTmNRLGV2BWeFmoYzvocQTfKj53IesXLTyFK0DS6ejyn382O4R+
	 vyvHCGuwiOVeQ95qSQ4MgQ7eJ4lQkii4y4azmomSbLCwwv4jD/SUs5NX9cdKFEb+9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5kpTqfv;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9523C606A31D;
	Wed, 16 Dec 2026 12:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9523C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5kpTqfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797425891; x=1828961891;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=PWEy9G+u7OokFdRvozoKJmXzvokRy7pUf9vH9Hc6VCk=;
  b=F5kpTqfvyih3Kc5fr7RURaOedX7yFMVAtFDZ8rhLPUS/+ZoXlesYhxop
   r6qXsFsj2IupvMXloYWkKhN8S/Fw765sTLdS8JVitlg6IalvZMKuVs4tb
   7SXtFM3Qwo3QHE/ECV7jk+BCp6HwvUYmThhEa+L8+LdrJbNWDZVskQwxk
   ciuZdpmYUcl6dzfPyw706cTUlpHAr8WMJrXH3FRJiqoAsKUc4PVun1gDa
   0sFkNmklIEUm9W4GVxhAiCLdkfKaOkvqezIn6xhFm3Z683rgaAIX7z45d
   EIhY81A2fi7aKJsVrhzLUGfUDP6eENFFNMGqOYXSvZW16jRPcdhdsAJXf
   g==;
X-CSE-ConnectionGUID: lP0gaGwJQB+Fxb0yuyBN4Q==
X-CSE-MsgGUID: gPR40xeKQ/Ks9ycrCnAfwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6436319"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6436319"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:58:04 -0800
X-CSE-ConnectionGUID: 3Q0WuxXnRy2cP0RCt0NGgQ==
X-CSE-MsgGUID: YhMiSc/RQjKyNQz/zqttNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17286079"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:58:02 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 14:57:58 +0200 (EET)
To: Sourajyoti Basak <wiz28@protonmail.com>
cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
    Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] platform/x86: ideapad-laptop: Add battery temperature
 and manufacture date
In-Reply-To: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
Message-ID: <535445e5-1349-31d5-0a78-02cdf6afb7d5@linux.intel.com>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 13 Dec 2026, Sourajyoti Basak via B4 Relay wrote:

> The GSBI ACPI method on some IdeaPads reports battery details which the
> ACPI battery driver does not show. This series exposes the temperature
> and the manufacture date through a power supply extension.
> 
> I added a second extension instead of adding variants of the existing
> charge_types ones because the two depend on different ACPI methods. I am
> happy to change this if you prefer a single extension.
> 
> Tested on a Lenovo IdeaPad 3 15ALC6 (82KU) with the pdx86 for-next
> branch.
> 
> Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
> ---
> Sourajyoti Basak (2):
>       platform/x86: ideapad-laptop: Add battery temperature reporting
>       platform/x86: ideapad-laptop: Add battery manufacture date

Please check sashiko's review comments.

-- 
 i.

