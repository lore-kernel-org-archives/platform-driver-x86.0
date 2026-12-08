Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738677;
	b=JRmGDCMeUtiNim/yd+9IXSebVM/uj/KpkKlas4v9GZOCF5JqyWn7fDjF3Gr9B8ea6Nni
	 pQNF/uGICR7OIgy9/RxMwkkQRkJWzeOAjCUTxJmQPJUVu85HFR1GvjbtFFUbtsvjMCnGj
	 BCnZ0cRx10aCqzs8QNKj8c8wM2X5gf1AMvwhGo2oTsgbeg3SGtKmDG5DItuYhkvutp24m
	 GVMu2UyxuMfvM3/gdo6m/e7CQFUGN7y84VqBsksZLWUERSmAvZrCBV3Ac0D2XmVhqNnk1
	 VovEFZd4zfRQrr2Yif8owaFP2lqnzPDnn5nzNW04GPLtYhpwkLL5HKmCUTswKhvaKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yS+ts8k1wkY2pEWTl1bFTrI41T7E0VchesiniIZXLwE=;
	b=iCTDU+GUJ/hv5tvXqN4/QsTqZfF9dWrCfD6Yvmii7UcqU0nFoshMzzoIFkhdsqxwKD1r
	 wxwYNTdoQKLdoYA3y5284G2aNZ9Z0xa9EX1/Tyt62Uy6HJRj3pPIQdcB7qihpkYEVI5t+
	 9M7UrCO3ldIhmThyV4AVgiaXfLlA7DzL4iOIFDrT0++HB5ddhawwSLWlRUi1fGI1D4Bhu
	 +RJjGVOyQt8fzAcdxYadyzqTzHhiWz14rPPEUAuHaw2R6gG0rDetLvbwhHesVtCSpWTTg
	 pHiuSiY4WEBq2wLfoYQiFhZDW/Om9kl2U3QY6H9SaarZZhe7oTMRjVgycoP6uB/YI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPc108CV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82371606A33C;
	Tue,  8 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPc108CV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678491F0092B;
	Tue,  8 Dec 2026 14:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738677;
	bh=yS+ts8k1wkY2pEWTl1bFTrI41T7E0VchesiniIZXLwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CPc108CVRrccJTr9LDmJxqyJwwNShF6ISI5Z69kCktNNoqlBJyXjvw5dIbsy9Xzgg
	 055tTRhH5hqGunZhU0yRKhJiKfk1PCbRgl9mbNoDORoio7zrmSView7XGAoAqMQsOM
	 3SSZvJNfcRWpOg3lMuN/E6UXWcrIk5Uh79aH52Wg1hqBXuYjAJeWCKoAGYuW313zFx
	 AP5lcCSpQhJDPVHCsSQ8i75OzP6MnC8XklcF6J2TYvCMpQ83m/GdNsT17ttFHIjBaI
	 yAYFLyJaMMPNvjU/YobPbpuCAOZingRC4fbNxG3XjKI3pHu2r9h+ldFHexAYTszdnB
	 GKa4YEEGbPZBg==
Date: Tue, 8 Dec 2026 14:04:30 +0000
From: Lee Jones <lee@kernel.org>
To: Rong Zhang <i@rong.moe>
Cc: linux-kernel@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Muhammad Bilal <meatuni001@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs across
 x86 platform drivers
Message-ID: <20261208140430.GU12361@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
 <79991341787e85c7baeafedfb2dd0b1788b2f2ab.camel@rong.moe>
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
In-Reply-To: <79991341787e85c7baeafedfb2dd0b1788b2f2ab.camel@rong.moe>

On Tue, 08 Dec 2026, Rong Zhang wrote:

> Hi Lee,
> 
> Thanks for working on this.

YVW.

-- 
Lee Jones
