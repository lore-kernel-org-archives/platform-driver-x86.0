Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635027;
	b=g6AGHS9k888vP97qC2vdRWNrMdp0Ymyr9tAL07dzGn2vN4w9hu+VR4I0wPsS2IfPkG8K
	 fKUakXRiZIug7GItFXnNFOFP/O8YMPr7ZD2bawGFOuqFEv/LA3zN4Ngh32a2gHh7Vir2N
	 dq3grSkwY+VrG1YrmuqllMo6tqu7XpCOTgbSt8PfevOrPY6+IdBe8SrMU4AD52EmaK0Tq
	 TTFUlBC69MNBKuhU/17210ss8N178/2EjbAK6SFfZYJ8JjxfNTv56VLVKsEoqeMQDnu9B
	 xduczzHRB7pLxuC8Lr4eYY29LzHnjbXZKxc8J3aFmbG1tTldnMKr3UDtEiaEApcm9OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=s/0+/XJxb5hd1vJUs3I0dPF5QqZ5Ia3wEqFkrD5GBzY=;
	b=ZwMdTRiWB/vre8UDTg8pdNoeaiJwVrPQr05c4JO45J95BPGyUn9Vd/47uFZ3UBCGZrtK
	 njn+jY8zer3Gvoo+5WuCPbZ7bC2L9arzlEz0xA8s1yz4UuVsVO+ZhcBiMfeHdDBdKcNT7
	 gluyLtXfCfWunFtnQ/uCm6CaHIhEFm+6UNkJw4EyjOSvKnmvzMq933ZdbeE5gEDnplSXl
	 QXfNWExJWr6I2S8/RdB/8qK2o8glOt2cuEOAwTuE/8aeziatDz8ritVSPTnYQOiXwF5T2
	 AE5W82D7iG59uKRp6hGFJwWxYEpW8fiP+FlE1zUx3PKEUKp3wmJ/fo9ZHPkOI9OWGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RRhdFqyM;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DAB606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 23:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RRhdFqyM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797635026; x=1829171026;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=s/0+/XJxb5hd1vJUs3I0dPF5QqZ5Ia3wEqFkrD5GBzY=;
  b=RRhdFqyM567nb1mAnFgbPLxNf8l+piUZBkRpl+s5PJunTXXM08erS1W8
   6B4GuFu5ByULHvANFhzj2qXBabJlRsoyYVqFzwsix3RBPsb0TuxgKlps3
   Gg2wJyxqapWgugazsSfnc3psD579HSTvZHX2L8M+Ut7h+N9TQCAo4optH
   7u8B8iPB8qP5YQCwjmTlPIeMjRE48GET5qshUNeRqQIDMYVyto9BY1AGC
   6iXyvEUi5hDjVPV6ADialTY0aAfNyBOPpbNqtMX96WhPAAmsYjGsJMWBI
   ydenDIB/2EXfnyvok3NRrbcGui4K3gHtKB4PwrIXI0mu7xRPUlkOut9HW
   w==;
X-CSE-ConnectionGUID: uwVLU3aBRkCZYqKg3wwKEQ==
X-CSE-MsgGUID: pW/mOtV6Suqc65q8DoqcJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6674838"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6674838"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:03:45 -0800
X-CSE-ConnectionGUID: eqNZPbxVQmqfYcQn/BGpfg==
X-CSE-MsgGUID: nTHx13VqSJO+lnOE4RJMDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19779293"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:03:43 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 01:03:41 +0200 (EET)
To: Tuo Li <islituo@gmail.com>
cc: corentin.chary@gmail.com, Hans de Goede <hansg@kernel.org>, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: samsung-laptop: Fix NULL pointer dereference
 in samsung_sabi_exit()
In-Reply-To: <20261208130416.620682-1-islituo@gmail.com>
Message-ID: <bd60f9aa-eb27-a3a7-3e59-8d763bca28ab@linux.intel.com>
References: <20261208130416.620682-1-islituo@gmail.com>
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

On Tue, 8 Dec 2026, Tuo Li wrote:

> When the ioremap() call for the SABI interface fails, samsung_sabi_init() 
> jumps to the error path 

> and invokes samsung_sabi_exit().

This is where the problem lies. Do not reuse "exit" functions for partial 
cleanup. That very pattern is very prone to the problem you're trying to 
fix here.

> However, samsung_sabi_exit() may call sabi_set_commandb() without checking
> whether the SABI interface was successfully mapped, resulting in a NULL
> pointer dereference.
> 
> Check samsung->sabi_iface before issuing the BIOS command to avoid
> accessing an unmapped interface.

To fix this, the samsung_sabi_init() function should use sane cleanup 
pattern, that is, cleanup itself properly using an internal rollback path 
when something fails. Do not invoke "full exit" function at all with 
partially initailized state.

> Signed-off-by: Tuo Li <islituo@gmail.com>
> ---
>  drivers/platform/x86/samsung-laptop.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/samsung-laptop.c b/drivers/platform/x86/samsung-laptop.c
> index 18631e96bb17..2bf1a1be7853 100644
> --- a/drivers/platform/x86/samsung-laptop.c
> +++ b/drivers/platform/x86/samsung-laptop.c
> @@ -1402,7 +1402,7 @@ static void samsung_sabi_exit(struct samsung_laptop *samsung)
>  	const struct sabi_config *config = samsung->config;
>  
>  	/* Turn off "Linux" mode in the BIOS */
> -	if (config && config->commands.set_linux != 0xff)
> +	if (config && samsung->sabi_iface && config->commands.set_linux != 0xff)
>  		sabi_set_commandb(samsung, config->commands.set_linux, 0x80);
>  
>  	if (samsung->sabi_iface) {
> 

-- 
 i.

