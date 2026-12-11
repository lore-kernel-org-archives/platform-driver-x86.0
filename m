Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005844;
	b=L5Xx4Nu70Rw9RDcwQR+K140LUpEGzt0l6X8DeNRsFZ48lFYzlE3Itr1J7ltRjPHcA8DW
	 B290Zoj/cmM9UtgwNh2KaEsvegEEHd78+Rw+i55AiIwv3qNgk7StESDtHhGVyi3K9XlV2
	 Q1gALS7UKbhibkZQbBhcF83W5SolJvXTNhrxPi6RSArowD6n+mw+PQZ4yZqVOPJrTveFx
	 dflf76MPtXqqD6bdTDunb5bFq1FAwzwgzEhD2jv9orTxGb0zmttvyy6IrTursB+oOsV1B
	 1QGVJnYRVsHzKwoaMGnm0d7w+GUJLQjJAPAqkS9T3TvbX1Yw9JmkooEe8CqhKtuedfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=D50fcrB3Ca6MMttshNeIIETm3d+AtApzF9m/wHK8yyA=;
	b=tLEMqDpHdLGSeIk2Gywl7q9Ds/DPInEPlvsAY4VJrADMiZoa7kiyk561cn2aVphCgDdc
	 Cbm9JUqn+Ctf2DL5i5uNc25uvb/BOEgUJVAGVzquYcByeC0o50ZTXEjkkxJs/lLrvVRfE
	 6fcVDunc06Tja2VmtRPqav19WZzQGM53h2lMK4xD+uo2Kqwj4t3rzl/fqPEy7lSJkc2e9
	 EIttdn2UHPc3cnUehwWWDqoKbJNu9SR8r4yRl6KThumt8bYDZ5xWP5+SPGUZNPs7d0r1S
	 l/uYyCcgdruteQk16ny0gNFWCpKzMLx+l1cwY7ZCMZPlJik4yNrKZYBSpRz0sUX005w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aaZpWnJS;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB02606A686
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB02606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aaZpWnJS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005844; x=1828541844;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=D50fcrB3Ca6MMttshNeIIETm3d+AtApzF9m/wHK8yyA=;
  b=aaZpWnJStUJ2NT4jh1UEweE1+muCFINs2OIljGpSxg102bVAm5SU7f3M
   j9WtcNhpYMGF1W3o2FlLi5TfD6bmhiaihdtNzlVBIqL4FxOqIFkwaEApA
   So1W4xs0z5lkfhQFNaamgyhR2oUT64XHA8B8gvNoBc2SE/SGSpR1QKjXf
   9eeG2F4+hgzePu9s6bteeaanbfR93q0yRFMKFdaRzYnILSe1X/86Iy2NC
   XeMn3nxK8JfEdrGSC9Kve7vbpVJ/FGYfGSbL0beNb9DDEhvcGaf0wFv/f
   +ULkS26p3FlA3lJAJKOeBD2PoIlHCR8fKk64+OzHhlj2TNAxaJv2MzI/e
   A==;
X-CSE-ConnectionGUID: pV44dISYSvGROpb1TacraA==
X-CSE-MsgGUID: 2jPonJ1PRBGL/ig9bc+Djw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5908897"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5908897"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:17:23 -0800
X-CSE-ConnectionGUID: crl+jnTDT0GquiRBOkti1Q==
X-CSE-MsgGUID: P5Nf9LKMQqCZ+YempbPwug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17602034"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:17:21 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: platform-driver-x86@vger.kernel.org, Patil.Reddy@amd.com, 
 mario.limonciello@amd.com
In-Reply-To: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
References: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH v6 00/13] platform/x86/amd/pmf: Add 1AH_M80H support
Message-Id: <179700583597.4007.8350307749619631284.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:15 +0200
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

On Thu, 03 Dec 2026 10:28:22 +0530, Shyam Sundar S K wrote:

> This series enables the PMF driver features on the 1AH_M80H platform.
> 
> Patch 1 fixes the clamping of the Q10 accumulator values.
> Patch 2 stops sending the legacy DRAM address commands on 1AH_M80H.
> Patches 3-4 move the static slider handling to per version ops and add
> the 1AH_M80H static slider support as per APMF 2.03.
> Patches 5-6 add per-platform TA ops and the signature size handling for
> RSA4K and alternatively signed policy binaries.
> Patch 7 uses the system state enum in the TA policy action code.
> Patch 8 adds the Smart PC builder support for the new TA.
> Patch 9 remaps the metrics table on resume.
> Patch 10 passes the custom BIOS inputs to the TA on 1AH_M80H.
> Patch 11 shares the TA policy apply code between the TA versions.
> Patch 12 extends the custom BIOS inputs to 20 on 1AH_M80H (APMF 2.03).
> Patch 13 reports the custom BIOS inputs 11-20 through the util interface.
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
[01/13] platform/x86/amd/pmf: Fix clamping of Q10 accumulator values
        commit: eef830a62f47acd6edaf3ed39b7db82a8530ad25
[02/13] platform/x86/amd/pmf: Skip legacy DRAM address commands on 1AH_M80H
        commit: a8b7f847137928884b359c01d9e644b259ef9810
[03/13] platform/x86/amd/pmf: Abstract static slider handling through sps_ops
        commit: e8f3da0bb69bb70ae8c122a3f3a66108a7768488
[04/13] platform/x86/amd/pmf: Add 1AH_M80H static slider support
        commit: 899afe60335421fae23075a0c5b95c03f85edc8e
[05/13] platform/x86/amd/pmf: Abstract TA dispatch through ta_ops table
        commit: fcad3e4e718cc325c4ab42cf6d870706b104357a
[06/13] platform/x86/amd/pmf: Get policy binary signature size from PSP header
        commit: 197f2af5d4040f4d132d86a9d5d40140d7625503
[07/13] platform/x86/amd/pmf: Use enum system_state for the TA system state action
        commit: bed72e24b2fdf207ea3f599d23459312ebc68f82
[08/13] platform/x86/amd/pmf: Add Smart PC builder support for 1AH_M80H
        commit: 3e26949c5eb197488d85b9464ae2e40e8c45bfe4
[09/13] platform/x86/amd/pmf: Remap metrics table on resume for 1AH_M80H
        commit: 507ee361edd31c1c80f2d11bb6e4b1ce4e5bcc68
[10/13] platform/x86/amd/pmf: Add custom BIOS input support for 1AH_M80H
        commit: 2fdcf26c21d038bd1b03fa3759f6cbcadde1df4c
[11/13] platform/x86/amd/pmf: Share TA policy apply code between TA versions
        commit: f506744f6cd8ce39bf89fd81e7f5b26b2f25d6cd
[12/13] platform/x86/amd/pmf: Add extended custom BIOS inputs for 1AH_M80H
        commit: 7a14f08fe97b7e9456105f600a247f0bf6811d25
[13/13] platform/x86/amd/pmf: Report extended custom BIOS inputs to userspace
        commit: 570e19320666dd93ce4756ab2827849b788fa661

--
 i.

