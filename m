Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798776577;
	b=AGaLFUntpRuvdoo/6tf7oaWRPOQAT/V95MosUjUa1sfcjjo6eNJE4fPn5SDump6YgeGN
	 8D+Evl9bcOpkS0z/ncXtttWZ4JPAQyBuwIz8txhFs8M8HZao5xAKD7nDR7ALvkGzyK58F
	 5CJoDaZP50a+ChNiGRxICVzRa5To50YSlCaZiLVDdxFSaOSnn1+XZwJOzgAqlD567AXW0
	 I8pQ3QD8MEnF8uM+5kInuMDvkCHRsiwnyiSCQOBMD53dm8aaxtNETdBQJLdQM0VPpWeWL
	 JmphzL409GqcFS4ouvtaP0ebkb6YgETE4jk6O7iFiO4P8UIZyW+eJLWrCVo0gBfaeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LdP3N8VAx0L4kHLRvIhQAb+hl+rIXtgTK8dMosWzzUk=;
	b=NVl2hoB5OokgyQa7mXqJLZZF5Uc61RTFtVEh17SklRvwpaCQXlEiLkYcA4P9UvzC41hb
	 o2btofW5yJg/h9lv5820G23He5Mrn1Ui3dAVTDUXRFX3wQ6un5Ogjm9AiFoi0o1Y8/rvk
	 IhcfAhDqaIVCsViHa01TojmiPVzQFk8I7X70HCmwAxWpYssyEgRL7Ubh4aNi1+p4KCyhA
	 DEoWEiWyMw+dlveCH8DDQdD78lgcD7xYW/5nHEBPaJmgB3v49/myFyzHXedjZiafAJtca
	 v2pvWGH/XctXj+JdI5tS6MD/cPNmEheD4F1I+gi+kX5kIszspf+b3xqn3xZCdzVZmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="D4FOvT4/";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BACC606A31F;
	Fri,  1 Jan 2027 04:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BACC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4FOvT4/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798776576; x=1830312576;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LdP3N8VAx0L4kHLRvIhQAb+hl+rIXtgTK8dMosWzzUk=;
  b=D4FOvT4/xQI2Ha6M23A2mYF0DI/mabv7/dBpOcGVEYsfVRdp8bixjliC
   AqjgMrNnHHlWZuZ/kAwHwhUvmXv1DvCZAZ9VmxPMp0Nmx2Tlv8esIhhOH
   m16M5uckmocpMxT3SFEDH2+FPyhNBMvqIhMTDnuRCAlHvhscwrofS+dLQ
   7x+F4BpT0EOwzqUkNy5mSxwvpSBLc7FeTqNFy5AL8hEum4vyqsWBtn5Bn
   0qQtbGz0PD4xpRcpzKWH0N09fwMRNY+1o7G9e4oZ4LXClu2REqhoGl9p0
   bZobYXB7wR/n7e/CgHEbLwqCOU3JfaXz/DSvCigtO4acaZaNxNuZbu5sf
   Q==;
X-CSE-ConnectionGUID: xR+y3xJJRpinnbkgG9wU8Q==
X-CSE-MsgGUID: RjFvKkJ4QxyA4wi/pdyQdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7597064"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7597064"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 20:09:36 -0800
X-CSE-ConnectionGUID: p+C0UuNpSwG95M47yvCaSw==
X-CSE-MsgGUID: tKYJ4e2PRmiWGtcwhwEJ0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17794033"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 20:09:34 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTxL-000000000nX-3QXe;
	Fri, 01 Jan 2027 04:09:31 +0000
Date: Fri, 1 Jan 2027 05:08:51 +0100
From: kernel test robot <lkp@intel.com>
To: Jacob Robertson <jdrober98@gmail.com>, dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: int3472: Add board data for Panasonic
 CF-33 Mk1
Message-ID: <20270101050426.1vjjv7uB-lkp@intel.com>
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
config: x86_64-rhel-10.3-rust (https://download.01.org/0day-ci/archive/20270101/20270101050426.1vjjv7uB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101050426.1vjjv7uB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101050426.1vjjv7uB-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/platform/x86/intel/int3472/tps68470_board_data.c:419:41: warning: unused variable 'panasonic_cf33_1_tps68470_vio_reg_init_data' [-Wunused-const-variable]
     419 | static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
         |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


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
