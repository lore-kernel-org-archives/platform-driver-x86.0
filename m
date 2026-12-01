Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136592;
	b=ciTozYPiOXLRFA0oqwBfjw0GdxbTRa/TeHCvy8chK295uTjoR6/3igHSgFIbTJXaBx+B
	 w7+b1xHe7E/UY3ysKNi+hnh8dDH3UhibP+unXvfuBvkUYkROJlgjWMUtQv1lN4TMZz/lQ
	 F/VG1b2LHZut8qqHOZa4f93jw6fWDMnO9fZOfrMt2zOi9H8nDo/gOeI9DrJ/QZO9R3B9R
	 xyZzV+Aw8SwjbJT6l8WEAnu+nCp9SJmzr0xr1Ah9GUBadlkt+kypnNYZpM8d49zLmpfZH
	 dmnTaZcZcmf2YNxZqF2y+kAfa0zb9mOu3CcQ3C/r+N6wtPWM+i6kwrC5FBB11Bgti8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=mphYUyAOC4TndT9Tj8nf7hIR5A2Xh5AxnTeEUkVHXF4=;
	b=lc8fmSJjcz+LFtPxrfFZxjKPiXD9KqD6oSk/YRTiUPKtncAH94L7uSv7PuPA/jvwsqJf
	 if068TDS0svW8u6Tzch/zthEMUPRA7HBD+jkDOa3OhPGhDduLbbx3zidH6ya76xHJsHPI
	 kf+ZphTGkyBoouYsUqSrxPmNP3ObinTAkLRCKXiEW2DTa0KcEGwnDWE3rZcd2/OTaz68H
	 KEVyW9kAkaeySBhTr9M6d/uz1yBzuqsjhzsZlspQQMOEg6PNdwqrrOHkMgaemID3Cf96F
	 TjswWENjKyeMrEmsV4ZmWW+JzStGopdpyKtCD0nzo1/6spI1fFyvtYADTGhtnF8Kg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmEG5+yU;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA94606A31A;
	Tue,  1 Dec 2026 14:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmEG5+yU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136592; x=1827672592;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=mphYUyAOC4TndT9Tj8nf7hIR5A2Xh5AxnTeEUkVHXF4=;
  b=fmEG5+yUtz+8fX91nU6SJL81rNth+zYtB+xShsEl8fuPS/zT5w7Neiw8
   raVxGDQMrsmUVWvlMcJR2r0jSQYl46mL0bgGD+D7QEOZTvQy66EfYLSGm
   fZnRECb2gFivCaRI9jqqXBl0bJ4u/V9gsRq25p8DNUuvRMdAjj7zPJ5Zp
   Do/V5n72uauEtH8Y+h6hCR+6HvFYee9V7FqM8ieYT/UrBcfHd/NeunxT1
   Ezk0uPjNX929OiS5RT+RZIOKfTSCNt7S3xzaEo2ntCLrkZKfj/dD2p+S3
   LLMMJ2p1RfNRaYswjT4upd3Yz0MnODomh1c7pcYCdW70nin/shJItSlxj
   g==;
X-CSE-ConnectionGUID: ekYQn9g0TzW/NOIGbcps5g==
X-CSE-MsgGUID: wxmoJbEcS8KYpGM1+qx9tA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5058804"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5058804"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:52 -0800
X-CSE-ConnectionGUID: ENBSVYZZQ5mAgDeusbnh/g==
X-CSE-MsgGUID: +YZ8dL6/REOO6eRJJM/xBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13201563"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:50 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129014118.57344-1-ndokutovich@gmail.com>
References: <20261129014118.57344-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] platform/x86: isst: drop members from
 isst_perf_level_info's kernel-doc
Message-Id: <179613658242.15932.6372188750683380549.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:42 +0200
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

On Sun, 29 Nov 2026 04:41:18 +0300, Nikolai Dokutovich wrote:

> The kernel-doc lists @logical_cpu and @clos, but the structure has
> neither: it only carries the per-level fields.  The two lines do not
> belong to it.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: isst: drop members from isst_perf_level_info's kernel-doc
      commit: a4a25af6c741e8ae821ad3f944d5ff51ef84b5f0

--
 i.

