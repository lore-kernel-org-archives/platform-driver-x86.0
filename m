Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760203;
	b=VZuVkXPXT3aVmF2ZdiFCzWMMnz3pRI5UYtH5UnHW5xNu+lkKBA7Z3t4dB4o541Q7na61
	 EkJlS5smK+gdYp7ZixD3+26eqoO3tae0zRsGk3XKJzC7I1z6fX6ScbxQ2vDwWnhluYJoZ
	 tNR4Fcez2XnzMKN66NL8kYISS7MYe5NAGdWF4AyEStbr7anQ60fcSdKgwn+lkiPW+iVtg
	 4WPKEzQjGeP0zBOGfnJHRk/i4feoU+BBzMNFMrIXtfv6q3XST1B3jTeRs0we9s1vZblQt
	 vGLeeuTrYpVhLk1HJVgSCyNWJGBBi9xJz+m0UTL8ODmhPolyOYPmgEAVldK0ozN755g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5ZStQdZ0wkJszuA3GQta9+ZHDUq9eFHvr2W/ymq7kSk=;
	b=DkvT0bDKGMWtQ14OqMFHpFpjf1rkyEfxO067bW1UFZQg4Mcneko2cKDQEGEaHUgDHffR
	 e9UoAftPTZXZK5O8au4S4TISUYgkd8brUjLyMp4YiO6i2YvC3wXTrQcXtAEsJRb3QC9a4
	 rS3iJa/3LaV+PbhQsvO6lx0zPi4iNO5aUrvc3BLKYiJWYgZqZzK9UOtoUeM+ubUHchiAA
	 ch2y56AAAeFzkXZgkJyCyrMRDyWwAUpz6kO+AWEZ7uaJmB3xq5TW4sSKUFu00dBo0lqHh
	 kEUoGGGABkW0X1/yluzrjzzKnS5lrYIfyYKRFoQtycvMZKoVuG+e6vNbugHo29DQtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbTDX1Jc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BE5606A31D;
	Tue,  8 Dec 2026 20:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbTDX1Jc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796760202; x=1828296202;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=5ZStQdZ0wkJszuA3GQta9+ZHDUq9eFHvr2W/ymq7kSk=;
  b=fbTDX1JcYWegupexdPMDKhLt9ZUzOZmePrJO8d1OUhLJ1p4aKmhwy/I7
   +bvsE8rbRALCXHhvXhFoPg6mEMNcSFFLjpWf7CPRzMd8FA442EwpkLBkO
   AFhMBuw8s2XRINmBTJckXNy3nEXYfJuLSULktz4cEf7NHQlm0+m+tfuii
   bfJ/Sg/IXkoW9OipADqk5L/hwOBkLHmwNAiDZiuTc3TnVGKByih44Rrrn
   tTaeJ8jONC5P7Qo5rmHf98C0MkcivcuO6CbUJ0YnVhaRJxnlJKL4fD2nN
   FyDPSP6/d+9RNOERMZ6pAGm2UysNWpjKWVo2sW0N4+wjWpM1f55dndVID
   A==;
X-CSE-ConnectionGUID: sLVriCYmS/qkH1W45LmxgQ==
X-CSE-MsgGUID: xzbK1D8ZSRukx40WXntlvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5624075"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5624075"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:03:21 -0800
X-CSE-ConnectionGUID: Qlc1meggT5WiH9FZGpx7dw==
X-CSE-MsgGUID: QhypGSWmSIiOGnchs+hbsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15395986"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.220.203]) ([10.124.220.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:03:20 -0800
Message-ID: <800aeac2462f4750e3125860c4a1b4c09f2f4a58.camel@linux.intel.com>
Subject: Re: [PATCH v2 1/2] platform/x86: ISST: Set .owner = THIS_MODULE in
 isst_if_char_driver_ops
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Ian Rogers <irogers@google.com>, Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Mika
 Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko	
 <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 12:03:19 -0800
In-Reply-To: <20261207202953.1293535-2-irogers@google.com>
References: <20261207202953.1293535-1-irogers@google.com>
	 <20261207202953.1293535-2-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 12:29 -0800, Ian Rogers wrote:
> /dev/isst_interface is registered via misc_register(), which pins the
> owning module on open through fops->owner. Because
> isst_if_char_driver_ops leaves .owner NULL, isst_if_common.ko can be
> unloaded while /dev/isst_interface is still open whenever no sub-
> driver
> callbacks are registered (e.g. for ISST_IF_MSR_COMMAND), causing
> later
> ioctl() or release() calls to execute freed module text.
>=20
> Set .owner =3D THIS_MODULE so the miscdevice core keeps the module
> pinned
> while the device is open.
>=20
> Fixes: 35f2c14d2a07 ("platform/x86: ISST: Add common API to register
> and handle ioctls")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

> ---
> =C2=A0drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git
> a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> index 4c04f0bc9b47..0ce5cc868ac5 100644
> --- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> +++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> @@ -682,6 +682,7 @@ static int isst_if_relase(struct inode *inode,
> struct file *f)
> =C2=A0}
> =C2=A0
> =C2=A0static const struct file_operations isst_if_char_driver_ops =3D {
> +	.owner =3D THIS_MODULE,
> =C2=A0	.open =3D isst_if_open,
> =C2=A0	.unlocked_ioctl =3D isst_if_def_ioctl,
> =C2=A0	.release =3D isst_if_relase,
