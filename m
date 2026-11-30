Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028097;
	b=HcLOy5HgR6mNPwOQGqfu+5EkdiR9qZ/p4lJ1v8XYiO07oXxl2QM9F5hKFdn3fzjMWkOZ
	 vuESw1Lzix/Mo2518Ue3C7t5dTexecFxEtXxmbLSpWPaOzRMyBia4vVaJQ+bNd4aEIssQ
	 FxrcP7JNP5fYL7Eme1z7z5hAOAmOZcYPyQbcbY9KofMVcFnKQQPLk3aP03tb/3YBESap6
	 SQjHvkgTiCDHxcY3HSb9gz3nKnT8xv6YWL9KmMGCXTNJGkEImmtfD8KKxX1dR4a/46tRK
	 9a9AVyeHmLS8Ymvox2jbFfSEBDwlygm0Lxp9sj2CZyAGZX/5Wwe/aQ1MuGRQy+3nLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=njyBrSc4Lp5YZx9smZh45h3bY+F+Pa765PUr2BJTdFA=;
	b=45z5PJVDVX59KajC/oaqgbkl74bahmEB/PsxNorUg7K/Bx7YBYvDTEdbQiL6TERuCet8
	 sSy1a7uAj6TvtIgI6QJnawZbLV6WQ8e7NUOA84xJxOwsIxNoAopEuCmofshgXddZLyjtO
	 YPU5LsbHoUni93AzXmJyOL0fqjhLHqiZjPQWb8ynAO2UlqiM0LsDzNyCy4dWiSGQb3GBA
	 dWuotNR2T5ZHNisOn2Ps1zFgbjYtrc9ZrFo9lbG3PD9afe8wYZGjb6OwATPzL3/DUsQRo
	 ROYgqmKGSFUO85Aefv3ITUPIxF38+jzp7e5lsaojKvsy09kGSV2h0mDnc2dV0NhkBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mANy4i61;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC57606A33B;
	Mon, 30 Nov 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC57606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mANy4i61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796028097; x=1827564097;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=njyBrSc4Lp5YZx9smZh45h3bY+F+Pa765PUr2BJTdFA=;
  b=mANy4i61sir8LT5ia9Vlryqy8GGVSH4lcTCCXFiDc++lFMU+y4ivExAv
   b8yTIfdW25CU6nyb8ewUYtEejNzg084dxf5XqpRFwVWUdiv7hk5lztgfw
   7KcpL4mgr8BcwAaBwRrzW1Ao1OVptop0g2+WKHyyWuMMqZMoZJr+mkeD8
   4HPY1It5BKkyvPo9tAkSCuvICuoKxwXk/Rncx9USPEAuhr/vkKrgWTjYI
   oosSjou4/wZIgy85KYi1fesRPyh8S3fsfXmTX8UPftqkEx4Es5e3E025C
   uvb67cKKLFik0AvHSeGo/5mgTHtJQzNyaDAFUGy6XM2k45nsnTo3ui+OL
   g==;
X-CSE-ConnectionGUID: kuLuWHYaRAW4icn8Ju3srg==
X-CSE-MsgGUID: J1VJMLY3QqaTKs99k5kFJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4845059"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4845059"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:41:37 -0800
X-CSE-ConnectionGUID: 0vboDFcqTRy5dR9Y+itR5Q==
X-CSE-MsgGUID: WXhIhavQTF6tXChIG0Vljw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13406644"
Received: from szadworn-mobl.ger.corp.intel.com (HELO alaakso-desk) ([10.245.246.73])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:41:35 -0800
Date: Mon, 30 Nov 2026 10:41:31 +0200
From: Antti Laakso <antti.laakso@linux.intel.com>
To: Asif Azam <email@asifazam.com>
Cc: platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [BUG] int3472-tps68470: no board-data for MSI Prestige 13 AI+
 Evo A2VMG (MS-13Q3), OV5675 camera never powered
Message-ID: <aw02u5lyg9QVURNL@alaakso-desk>
References: <06319350-6412-4e79-8145-d4cf9c38ec4d@asifazam.com>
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
In-Reply-To: <06319350-6412-4e79-8145-d4cf9c38ec4d@asifazam.com>

Hi Asif,
On Sun, Nov 29, 2026 at 04:49:07AM +0000, Asif Azam wrote:
> Hello,
> 
> The built-in camera on my MSI Prestige 13 AI+ Evo A2VMG does not work on
> Linux. The TPS68470 PMIC glue driver has no board data for this model, so
> the OV5675 sensor is never powered and the IPU7 reports no sensor.
> 
> Hardware:
> - System product name: Prestige 13 AI+ Evo A2VMG
> - Board name: MS-13Q3

Support for Prestige 13 is already there:
https://lore.kernel.org/all/20260319155031.1989179-2-antti.laakso@linux.intel.com/

Could you re-test with 7.2 or later.

> - BIOS: E13Q3IMS.112
> - CPU: Intel Core Ultra 9 288V (Lunar Lake)
> - Camera controller: Intel Lunar Lake IPU [8086:645d]
> - Camera sensor (ACPI): OVTI5675:00 (OV5675)
> - PMIC: INT3472:06 (TPS68470)
> - Other camera-related ACPI devices present: HIMX1092:00, OVTI01AF:00-02,
> OVTI13B1:00, INT3472:00-0b
> 
> Software:
> - Ubuntu 26.04 (resolute), kernel 7.0.0-44-generic
> - [UPDATE IF TESTED: also tested on kernel X.Y.Z, same/different result]
> - libcamera 0.7.0
> 
> Relevant kernel log:
> int3472-tps68470 i2c-INT3472:06: TPS68470 REVID: 0x21
> int3472-tps68470 i2c-INT3472:06: error -ENODEV: No board-data found for this
> model
> intel-ipu7 0000:00:05.0: no subdev found in graph
> 
> The ov5675 module is loaded and the IPU7 firmware authenticates fine, but
> "cam -l" lists no cameras ("No sensor found for /dev/media0").
> 
> I noticed the commit "platform: int3472: Add MSI prestige board data" (Antti
> Laakso) adds board data for the ov5675 on the MSI Prestige 14 AI EVO+, using
> dev_name i2c-INT3472:06, which looks like the same design as mine. There are
> also later commits matching MSI board names and adding more MSI AI Evo
> laptops. Could MS-13Q3 be added to the DMI match table, if it is not already
> there?
> 
> I am happy to test patches and can provide acpidump, full dmesg or media-ctl
> output if useful.
> 
> Thanks,
> 
> Asif Azam
> 
