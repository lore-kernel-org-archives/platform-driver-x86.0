Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772136;
	b=U99tmM620+lBmf7j68QqhAriBMdwzNRgkKHbRLWl78phhdRF0DDKOpfVG1Xjz7VXnSPj
	 q3NlPRU932eGfe1/y7lJ4TwaWN2ua01wLjzkkQcKsd7SJAvxKzPcLo1mP6SZ4lpqMx1W9
	 EmbIgaylBZSWKSiPjlXwbCZVoa3bxw+m7TQdOh7GEhR8b57HjyeeNBqvbhxT9R8AhXp1t
	 swobr2AlEW5PBG4w4jaGLgUbb+oTtYj0DgnwQo+TZt1JVtr1l6v+je6kr+pv+G7zgJiw3
	 fd74a6F/UylrBjQYylIvTGeFSFXGMRiIn7K6eWMPh/Nwxnn9OVFQDwKX9yj6xG680ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/HBm/nLFup/dGZTEchW0H+sN1VYmMN42z8Qt6alwKz8=;
	b=psL2MiJ6s9XvmnJyi6tZNHDNq3N6qftnZl1sErsaeffvsn8v2ND0SMpp0tqPqRP5nMOG
	 DyDksEIjpIONhrfRqbGTZM9dghFebpMBwucaJ6mhFqfYww6Je779VohOOhWE61d2OUW26
	 CkF2VdmCTglQ50y4u6mHcBaS5xvbGtrENQyDJJla3+ix7FC82B4D2wJWntQ5F7FWi+/af
	 FVAeKuxRzhp1q/hiDOM/c1/FuNNXKhVnQnwrSsrkQgTTcCA/206P5RNr46DjchOTFHrNw
	 Z8J0AX74NJ46ibY+A+i+k/unuRn4U6jT1/tjXhvJ93dWh8Jy+nisFz5xNZF7PFoNRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UamleHVf;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA77606A31F;
	Fri,  1 Jan 2027 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UamleHVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798772135; x=1830308135;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/HBm/nLFup/dGZTEchW0H+sN1VYmMN42z8Qt6alwKz8=;
  b=UamleHVf3JdBQSrrMZJJTBiW2UgpZCya6EZzLw6jw11fVLgQ1SOpg+vj
   oHPbYTni2QAUOASHBTQqPmVKqa2wnR2YmgKC6XtE5M61uji5JU/DtyNMr
   OO5sHxlyi88dWYJMCQGewvGFJOAdQsUIH+xD6kzHjvMnGEqc6KB1eu2C0
   8mx8pCVFJKoG6te4kyPb3nd9XQ9SqM93HxTtEeO6lmvSyebWqHVFXIY3x
   fOrbgkbMQkZhEt8Cgdg0herodGUBsIgxBS/jpp+qyoatUEPqWsrQtxWFu
   RqX6Jt7ea/LVE5iG7rv4CK7nGXAK8LYI8HwLxgyABrqzLHemgumfcpz3I
   A==;
X-CSE-ConnectionGUID: /02XHpOGRp2lhVOkxkuInQ==
X-CSE-MsgGUID: DcLMvlnYQb2GrgNsTnZspw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7519120"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7519120"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:55:35 -0800
X-CSE-ConnectionGUID: qdSOJt14Sg+YSgUwPRRPyA==
X-CSE-MsgGUID: 1jd0i3rdRZ6NFysNEwXrNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20663487"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 18:55:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSni-000000000m7-2tUZ;
	Fri, 01 Jan 2027 02:55:30 +0000
Date: Fri, 1 Jan 2027 03:55:16 +0100
From: kernel test robot <lkp@intel.com>
To: Jacob Robertson <jdrober98@gmail.com>, dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: int3472: Add board data for Panasonic
 CF-33 Mk1
Message-ID: <20270101035047.YPSdvkCu-lkp@intel.com>
References: <20261231172441.3932-1-jdrober98@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231172441.3932-1-jdrober98@gmail.com>

Hi Jacob,

kernel test robot noticed the following build warnings:

[auto build test WARNING on sailus-media-tree/master]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to sailus-media-tree/streams]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jacob-Robertson/platform-x86-int3472-Add-board-data-for-Panasonic-CF-33-Mk1/20261231-112441
base:   git://linuxtv.org/sailus/media_tree.git master
patch link:    https://lore.kernel.org/r/20261231172441.3932-1-jdrober98%40gmail.com
patch subject: [PATCH] platform/x86: int3472: Add board data for Panasonic CF-33 Mk1
config: x86_64-rhel-10.3 (https://download.01.org/0day-ci/archive/20270101/20270101035047.YPSdvkCu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101035047.YPSdvkCu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101035047.YPSdvkCu-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/platform/x86/intel/int3472/tps68470_board_data.c:419:41: warning: 'panasonic_cf33_1_tps68470_vio_reg_init_data' defined but not used [-Wunused-const-variable=]
     419 | static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
         |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/panasonic_cf33_1_tps68470_vio_reg_init_data +419 drivers/platform/x86/intel/int3472/tps68470_board_data.c

   418	
 > 419	static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
   420		.constraints = {
   421			.min_uV = 1800600,
   422			.max_uV = 1800600,
   423			.apply_uV = true,
   424			.always_on = true,
   425		},
   426	};
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
