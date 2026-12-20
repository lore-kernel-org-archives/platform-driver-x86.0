Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808663;
	b=T+B9jxiijM6ohAdcFRRsAZeigZt3Vuh5FezZRSfjpGOkQmDKfoFuxSSuvVWfTbP5QgLC
	 OtB4tB3FxT8XIaCrze5K+qgFXa9spToMRBRP685Ez/4Rr9svlESPdSUSZaiNx23w0Hr1R
	 idwol+/Pz/2DW9quG3UhNV7Nu3MEeZCIgQyFlxFZOYz26+jp4/Mjgky7Sy1f/t49TzmGk
	 UTQSoQ8KcRJWTzr79aCholnLAxPDoDRUnPGKFPgpYU485slnNivmqAdrmiEcwHiGnE9S6
	 RQDCTdhmSWE7XLAGgUcdmPqAU+O0/Hy2f1whRaI3qvfE18yyQGa9rIJTRA25Li//Cew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bT8i+1P4/msSyQVHg0UG+cO1S7GAoHSKWpOdk0Xdli8=;
	b=THhcx1h09LiUkntVA4DN9qflsO/bhpzvHrL/XV6Wy2HLRbRxwrVniKTnK32arQ7XocB4
	 2/c30DJgz+kJNQ9qEyULj53LnNHXaANDFwE64NSrorBqfwVzrBk42aYNAjyij3LFW1Vbs
	 oYWLLee6orcgTGZQFk7ialUuiAdroXN+ZjWE2GrssyW4iAUbwi0/UujpMbslCg4tTSxT9
	 Rpkiqg0y2tcg+0nR1NnWy1uZTOCg1x6W9Ben7ewmFGk/bEk6hP+IR44chBznI9WSBogeL
	 eO5b/na9NC+qXMt6PScBofkUcFFsfFFNGAiUclFqmtrmji2cPfFxcLAduSfwDhwKVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=M6FKaqby;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC15606A336
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 23:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC15606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=M6FKaqby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=bT8i
	+1P4/msSyQVHg0UG+cO1S7GAoHSKWpOdk0Xdli8=; b=M6FKaqbyD7xK9yCAgju0
	H0j2rZPhOtxJVOEmyi5ZGmMd93psKq6Nvry9rXxRtz+vcNEJGAQU1nxlqa0T979R
	ztIH3QvT1yQgpVsJPy30He0D+uF1bEeRhmLOHgUO6bz7Hz6og1LMMXAQm6Cp6qwQ
	CrKWtdwa7wmdtZjZUn0ATcyE/9RCm5jc1i08s09ezZCpQRNkc84RqxvKg7nmI0aK
	mo5b5va9wwzguvrN1eYtPvXe9NO0Kw6TPuwvLCEI+N8GAI8OaYKF3ioyz1fdMtQL
	EuYAHbJPYj2dVCpTf6SHmr/dGb7hJrKhi3kgBFM2g7LUxD7jvGKyGbBywFXzhISb
	+Q==
Received: (qmail 1160174 invoked from network); 21 Dec 2026 00:17:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 00:17:31 +0100
X-UD-Smtp-Session: l3s3148p1@wicJ8hhjHscujnsw
Date: Mon, 21 Dec 2026 00:17:31 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@intel.com,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Message-ID: <ayhiB7gDYwGKhGYE@shikoro>
References: <20261219233047.38564-1-luc.bertho.kernel@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5Fd8loMFxqDDsjm4"
Content-Disposition: inline
In-Reply-To: <20261219233047.38564-1-luc.bertho.kernel@gmail.com>

--5Fd8loMFxqDDsjm4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 12:30:47AM +0100, Luc Bertho wrote:
> Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
> the LIS3LV02D accelerometer. This enables proper sensor initialization
> and functionality on this model.
>=20
> Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--5Fd8loMFxqDDsjm4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsoYgcACgkQFA3kzBSg
Kbalnw//VRsYzbs3XaPpDV+EAxo6gS7GfJfPiho8HSGdJb86oGKFpvRl5zCgyXt6
vkWlXLj6WLxUwMMxk34SwBzYr1hueJKZCrPoD+4lNhHGZ+GmhQdB/aJ7hw3wHzyD
ujH2KxrlvjVKU6DP6v9Zhvs7DJPb08DkEVtSWmAqY0EkEdLAXzrvGcNWeEeKLxsf
y/i3ExEeixs1cLfCxDzpndIwIEDNH+GUrSp9APIf/I0yEl6rBP4+VYEm+XOhYgy7
6AFwTAaqYE46btiR1xITgDuduuC2jDckYauzCmwE7W+HF+pGfy32tgiqm1XuCkOd
CyeTd8jE5OmCIBLkkodegZrkkuAsFonR7hSgXCkykP8F/8uSl3NZa65M3vd5yyGe
hoksLZWsejYQMog/a+vtY4ApL/uocc4p/psePDpjgYG70YSL/N/Un6wjkPIP3tDj
Q1jDtNLpvNv2E3QdiicQ1oeHhh+vd82BbzrIDGZnZXBpZOPnb3DGFBJCxm12Z/Gu
IJ0ahrCU3uKDhxVlP3zNGrlZ/jDkq7XFxUXu4elWBmFswEsGaodskxAMdozguoXZ
CMfWomaJ2RCkd6E3xKxLUOBiliadWkfPjRhPtg07SxNXyLK2s+xDesK5JBRSTjRd
EVHr2erCR/+NWW9+lF57cH6+qPnYFs/hZaIKqxMzFJEc/LDgnOE=
=rHoB
-----END PGP SIGNATURE-----

--5Fd8loMFxqDDsjm4--
