Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246622;
	b=nUsWogyGgoPOe7iSVXSEoTnugELcIM62xgrNL4qsE0QYPkgwKxMU3gpO2DqquWBGRRlf
	 Taw98/zR4gt48cuavlpqmVU53tyX+V60aAt9IAo9Kdpc988vFy8q7+vcrnKpblHsdlaTR
	 cP1CR94sb14NZLl5qn9S3EkFGXsKaJw1+TaCn56kEV9RyA/jdVW3mPfLGtlwdpqo9JycF
	 gxMsm+TZEw92hsKuAIYPjTotr2rjPJHTbbCVdG4CtxshqzKVrBl38o3SrGnq1od62neZW
	 IU1zjtv1Zl7f4+BX+8bW+WuwR0vwz62gK9cBIdTtuwQxIFwKCRSf+Nijzx3Rzkxq3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=nr1uuc47LCW+wYfgaLe9tVKZJ8hgbrMjF9+e9LIKTo4=;
	b=uL3arU7IPwlqDM8bPbcF2/fvjx2dKwxMoxCDBDIsNSUFfTNzlgBjb5zQbfTf+N3vwDSq
	 rm+rd7zfBqfzFApqy2FYBmc8dhKi7og37QcVEjV7+GFWoT2wGDydoZhbFkuDUfyGy1JgZ
	 TAzfTYuX9QW3IKcEiLoIakngw+3tqd8z7XkSz3mKqhnsA2t4QL8gw+af/vFvAR5yhGRIC
	 gXdzHY6efwGTkHc543JlA5/t5LwcOit+cnZMznILQSuGaG/0JGg/NVqs8uJOXwlTabRyJ
	 V20wVr54VGSlM3eoM3GfaG7FjlFoJ1EGzt3QaRUIbjnMKA0QC8uOVfXwgNk9JAMdVmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVlOGcZG;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B35C606A690;
	Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B35C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVlOGcZG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246622; x=1828782622;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=nr1uuc47LCW+wYfgaLe9tVKZJ8hgbrMjF9+e9LIKTo4=;
  b=LVlOGcZGvSmwLdfcSSsd6YEVZITFd2Aifb/3M9qJmd+vUrWEvzzTinKI
   E61G727CaNr8IEl9M8kSk7NZzXPU3nsBTE3VDqQ7thOIi+TAtQqegm15P
   gUYbjWqY4yJvdI1WU9nrG0z4o1RabDHKs4+EZiH9xjdbPfHhXABQeo0ec
   2YgJ6ezLaBdtFHF3cu2e08KY2eohgMVU8aBG5+5jCSoylXXarvRJtwZtw
   IDmAbP9nU3DLQjPsS4ZmLddhEGlGxeDm7Q+ha9Thtlm/G6jGiRKuN9QGj
   Mixnh+E9JD770wi4J3f7vdQuczITsCkAe/WRChQGnPMTBT9OX/i5QHLfF
   A==;
X-CSE-ConnectionGUID: MVTq4PsJT36zxg2EOU3z1A==
X-CSE-MsgGUID: pKZl0sW2RqSkSm/PlcrhdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6163630"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6163630"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:22 -0800
X-CSE-ConnectionGUID: Jd1Rus+LQ1Wa4sGLv0IqcQ==
X-CSE-MsgGUID: 5KHCGJR+Q0yRgeqZ+8dXlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16495742"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 David William Richmond Davies-Jones <david@exultantmonkey.co.uk>
Cc: Krishna Chomal <krishna.chomal108@gmail.com>, 
 Julien ROBIN <julien.robin28@free.fr>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261122234351.278694-1-david@exultantmonkey.co.uk>
References: <20261122234351.278694-1-david@exultantmonkey.co.uk>
Subject: Re: [PATCH v2 0/2] platform/x86: hp-wmi: Fix cTGP and power limits
 on OMEN 15-en1xxx (88D2)
Message-Id: <179724661297.9747.12521247690737297428.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:10:12 +0200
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

On Sun, 22 Nov 2026 23:43:49 +0000, David William Richmond Davies-Jones wrote:

> On the OMEN 15-en1xxx (board 88D2) the GPU stays at its 80 W default in
> every platform profile because the board is handled by the Omen profile
> path, which never enables cTGP on thermal policy v1 firmware.
> 
> Patch 2 moves the board to hp_wmi_feature_boards[] so it uses the
> Victus S path, which sets cTGP and Dynamic Boost per profile and enables
> fan control. On this firmware the power-limit refresh that path does on
> power source changes sets the CPU limits to 0 W, so patch 1 adds a
> per-board flag to skip it.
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
[1/2] platform/x86: hp-wmi: Allow boards to skip the power limit refresh
      commit: 43cc1dc5f852fdf89cb593f75bcb2f44291b4a2a
[2/2] platform/x86: hp-wmi: Move OMEN 15-en1xxx (board 88D2) to feature board list
      commit: 485edee49f914fff65dfc6e43753f9bfb0deee60

--
 i.

