Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409802;
	b=tD/CwyEgGnysyPqGJwAVcxNVDBD72KtXBDOO0NuGKOZxAwpJ/fRxLy5wZmG31Bxr9VBu
	 8zLwYhFa8DL8WoaDzQRrfLdwZCBXH+Etnqqhi+O+9Z7afHNDXHkOxCvC/g5OU0UtB25Tl
	 snQ2lr4r1HzwH48w4/2Q4kdOjIkOFX47qwHAGUrmG6mrExLsAOq2BfMpeBh9UifjxNui7
	 J7w6+T3BtTIs/X21iiHHUQNHmLQQYNjKbH+VKXoSFzdXAe6ke611JcByK8oxJT/6L1pgm
	 d9/salcXL8YuMdMUDvsWZLWSIC2w7MjiXZZ2VTjAfO7bO53scwxhdyXnrpc8PA9A/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=RLfn6aZd9BHkeyNK2yl/GAI4Bo023Y/StmX2JrDEV3c=;
	b=wRtARKkOhPbcxjsiBfUz18PwsIHd5kiHS/u0UXYZxSd2basefJAzBtI/O26P8qlC5t7i
	 Z7pxQ+l+/g/9oYWOicNRkmd5cxYZ6BBVxBSMY8nyACRd1CKgj52kIg+GXS/bBYQ/sfKWt
	 GwK/RV8SOx3TH+uSKVjYKAcgyjZey5lvKei+1DMMBbqnHN7DRtP7CP0Tst/CqFk/B3hml
	 z7iGoQiQABeQkDx0YobQnrvSye60C9WBA7cg4Wiljw7n7W50JQQXfWdk9Ler4P7NJ2CJR
	 uBbojvEGOUf+LA7Z1EPorNUF3oV8SJ92duvFhlknTr5FEf69OiZxQ3RZA9pVfMvaDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UtMfKwUo;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A974606A32C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 18:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A974606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UtMfKwUo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409803; x=1827945803;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=RLfn6aZd9BHkeyNK2yl/GAI4Bo023Y/StmX2JrDEV3c=;
  b=UtMfKwUoDE6uRH+TqfwUZWlZn8XQasr5wAAG+FHMFW6/C23GDxatYOwf
   2AXpOJQ/ESAC/lcsr9nXYj+D/FLfkYs45b8A1oX+hszEoChXfFoHhGaPo
   lSWa2Q7ra+iSA6B/jD35rV6C7nmGZvdYjkKKZX9FPY+7V5oPM3qyLpJZP
   yTFckuDVyHKyddmrcYoLF+WlkH4Fei5BwVQvX+SaFm0leVFRrycZigAXh
   H3v/ICIuEpnVJZn6BW/ZNczvkbjqpQzRyPyeDLuqBrwlZhqn2od58+pxF
   SDIECA0UTGi5AQIiycYMDgKfCGFtj3ccpWnib8oNoKiekYBlDVkwQ/VzX
   A==;
X-CSE-ConnectionGUID: w28snj7tTn2VZTzBFKF6pg==
X-CSE-MsgGUID: r8Kyo8nLTcu1wHhq8KSHlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5407409"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5407409"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:23 -0800
X-CSE-ConnectionGUID: +Z+cep3LQCiZjYN3oCk55Q==
X-CSE-MsgGUID: 8PsFBIibS0GC6/QQ8LTKmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14437933"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:20 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Akshaj Tiwari <akshajtiwari9a@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>
In-Reply-To: <20261201193221.387578-1-akshajtiwari9a@gmail.com>
References: <20261201193221.387578-1-akshajtiwari9a@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add Victus 16-r1xxx board 8C9A
 support
Message-Id: <179640979495.24655.6302919670679152913.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:14 +0200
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

On Wed, 02 Dec 2026 01:02:21 +0530, Akshaj Tiwari wrote:

> The HP Victus 16-r1xxx (board 8C9A) is not in hp_wmi_feature_boards,
> so it falls back to the generic thermal profile handling. At probe the
> firmware rejects HPWMI_THERMAL_PROFILE_QUERY ("hp_wmi: query 0x4c
> returned error 0x6"), no platform profile is registered, and writing 0
> (full speed) to pwm1_enable is accepted but the fans never spin up.
> 
> The neighbouring boards 8C99 and 8C9C are already handled as Victus S.
> Add 8C9A with the same victus_s_board_params.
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
[1/1] platform/x86: hp-wmi: Add Victus 16-r1xxx board 8C9A support
      commit: 0e92ebf638820c3d41cd7ec0182d768b71495f55

--
 i.

