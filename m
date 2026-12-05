Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464562;
	b=gBgAtb3+u15RbX4fBe4iOhwCAxR1XSAZEeqOrFBSzPXmx6SZhFa4BpEQo5vX/Q1S2hkP
	 kxW7ZEnLioxzxhNLhnMMTMMuEczWd1ZAM6XwZbCO7kG16DpI9SE31pb4GaHnr1eZ0vqxV
	 ILbjkFR4cXkBVIZdPot15ctBfdv4eg+GgNTUWaHR2y8YrFNyxyp0Rxc8kOlskIbFzMpAR
	 IhxlqS5XKKlvSEQfwIyLTY2kGP5O4IPoDI5YdChTaHa+V9tsq7/92aMyrjd60wf+ZnEua
	 t2InGHCkGBzgxaRhCO5mpW4H7NdBkolS+XW1ewI7Y2p4HqiOvpacI02Ixor9YBEGdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iDkmKw+pWpWkZNxOcYYicyYw35czfJZnsUPbpXRTrvE=;
	b=z7Wh5OGU19cSiXV52fc4THYl5TEHBkydaJZy0paa97l+CLkS6CDKOZ1F/bFFwD2pDyte
	 WVLl/aslyEMAzf6lnkaLoRLgdPWOjuWTbkuibVxe7DyYhlMKhqwYtOfCyioLkFYVK82O7
	 ojFJtJ7B7FFjqYupDcKYUphceBRhcy63G3x2t+65cPXjFWEDtIgqph5x7Q4McLXCUVk75
	 Dh130OrS0vnD3CiT8pnXf4IIZy8x19A1VslEZ82qeghmTq9shjJOzgP62oDcXbogR9/P9
	 V0S98/Tufxdlk2E0RA0Q0A32DCzIFASq3P2bkXp1rGJI0424/Uyf+0pOwrB0LtAD5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b6fo8HMF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533D0606A683;
	Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533D0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b6fo8HMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iDkmKw+pWpWkZNxOcYYicyYw35czfJZnsUPbpXRTrvE=;
  b=b6fo8HMFbUDus3O2npwWWtjsl14MdVqaivTa3b/RVw1K2LBiD8OJtSWg
   2kn85bxheTpUcWEvbF5an4fhwB1RgtbgBC8VA3pxDzzgkHTV7bnMHFJzJ
   vEb1sC02BUpT8W7wltXuS2gQMMc2G39qqg8eJZVLhuzkIPURcYOi8/M2N
   dgCuoUjgJ0F8M65hCazRuV60BNgrK8kYe2ol4zaGaMRivZbq/hp+yc/1J
   UjIEHSHBRPoppyuKSYIsyaLSrYm/VsHttun3S/S3D7bm/rtSSmTpoI3bS
   /0FtcgobnGMjVN2rXmfWLOIx25aJstEjftZQwmicE/EFoIBtzPMUKDos3
   Q==;
X-CSE-ConnectionGUID: Hk8ksjMsSGy5O6mkVCP3BA==
X-CSE-MsgGUID: SmXGinkNSnez1AXMrzEj3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457061"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457061"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: /Zzap5/aSr+RqqeGCFUJ2Q==
X-CSE-MsgGUID: HqQZjkzbRFGHHgiVQoh14Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169144"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1R-2uAZ;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:54:56 +0800
From: kernel test robot <lkp@intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	derekjohn.clark@gmail.com, i@rong.moe, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for
 common WMI implementation
Message-ID: <20261204204204.q82KETVp-lkp@intel.com>
References: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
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
In-Reply-To: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>

Hi Mark,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mark-Pearson/platform-x86-lenovo-think-lmi-Convert-name-arrays-to-pointers/20261203-212010
base:   linus/master
patch link:    https://lore.kernel.org/r/20261204022032.3074618-6-mpearson-lenovo%40squebb.ca
patch subject: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI implementation
config: i386-randconfig-1006-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204204204.q82KETVp-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204204204.q82KETVp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204204204.q82KETVp-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/platform/x86/lenovo/tlmi-config.c:73:66: error: call to undeclared function 'MKDEV'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      73 |         td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
         |                                                                         ^
   1 error generated.


vim +/MKDEV +73 drivers/platform/x86/lenovo/tlmi-config.c

    52	
    53	static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
    54	{
    55		struct component_match *match = NULL;
    56		guid_t tlmi_attr_guid;
    57		struct think_lmi *td;
    58		int ret;
    59	
    60		guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
    61	
    62		/* At minimum need to support BIOS settings */
    63		if (!wmidev_exists(&tlmi_attr_guid))
    64			return -EOPNOTSUPP;
    65	
    66		td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
    67		if (!td)
    68			return -ENOMEM;
    69	
    70		td->config_wdev = wdev;
    71		dev_set_drvdata(&wdev->dev, td);
    72	
  > 73		td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
    74					      NULL, "%s", "tlmi");
    75		if (IS_ERR(td->class_dev))
    76			return PTR_ERR(td->class_dev);
    77		dev_set_drvdata(td->class_dev, td);
    78	
    79		/* Register the other components */
    80		tlmi_attr_match_add(&wdev->dev, &match);
    81	
    82		ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
    83		if (ret)
    84			device_unregister(td->class_dev);
    85	
    86		return ret;
    87	}
    88	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
