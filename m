Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808739;
	b=U2hhiluu40QDbRsve7EYiP88CXvggRNx2KUnNb42Wju14a8fqZjLmqajFnYQed6zulYy
	 WgwzK6XTzZJBFmsNdVN9PJQxsT4FL7XKFfgkKwMrxcgHf3GLTPcjMarNoF+0s7LhWHN6m
	 fa9Te60Tc/3CROf0vssh7K7XCbcEqh45JY+AQWt7W6xEBobZBBchQye1QwyrEzqXT34bk
	 MKBAIhUpOhud8HH5BJIwqQ4IO5fCbPteEH4XimIGX4zm8iMP9RENCmuOYxXUrAdTvVYcR
	 IMfTGgfvF9UoCGN7kay1vyRLReErLLd0iZNQD/1t6s9GcH8YpaqiHMRe12pDRLMuHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=O485qmtXflBPpi0NgHLCWtxc88evpqYRYMwaXlzOWHc=;
	b=Jy5OTvmXWutF1VqCA3DTLvMBOZInmsTZYDh+DQ+5jYFw8LKOaqCuYucTF0PQP+0SpnRB
	 fDrnEzk9ZkJRUyC7jO0V2a8vsaIbnA+6FTdZ481Js1YPMITV1YbuBUhDWsY1YiK6KfGuM
	 vcwcJv9YpGMTotcI1rebocF5s6hWPRzr4CW4i31HQW+ZJRuiubkzR59To6p4M/simhVxi
	 btJEXzLO1XAQf4WIMGMzauyTQyTlp6HOWBtvpKp4PmFc37yPBclBewvTjggTNQLkS3tXg
	 aNfQchiVP9mH9XjWvcLiY+kPyw+cg1lVo0Au0BYCJb8d9mWKt5eUWSokcYE2yBjSu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=NySphEim;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E228606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 23:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E228606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=NySphEim
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=O485
	qmtXflBPpi0NgHLCWtxc88evpqYRYMwaXlzOWHc=; b=NySphEimOqXOpiSmUK+k
	UryIOHfflWbSdOGbWmrjWnd5C1a4JfIoB/im5Qg1pMl+OPaQbrDqWuGDvanrMDqT
	luwQPDitwTS9W1GU4/M2FuhJpBQzKv9G9ocWLUYwEidYC5MCQ7frOaBdhcv2qxBf
	NeShxJ+NhKMijhF1vsJUxtxt+L4TyrguwcxDjs1XTOud8hThdqLd/gVCfP6j/+ZY
	vNOBjfXwoUR87r+bV+L/4wd71KA8795I9aegU8jbkkUDBeFvPsv+nTMzOvzx1YFA
	HyHKN54sAyzCtbsnjMY3NmOaHLIjfEfOE2GCymZlpgMYtUpMAHlt5THs5dADTCMc
	Gg==
Received: (qmail 1160437 invoked from network); 21 Dec 2026 00:18:56 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 00:18:56 +0100
X-UD-Smtp-Session: l3s3148p1@puEa9xhjwtkujnsw
Date: Mon, 21 Dec 2026 00:18:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@intel.com,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Message-ID: <ayhiYMp2MHCta8nt@shikoro>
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
	protocol="application/pgp-signature"; boundary="4qRultUSBXirhOlA"
Content-Disposition: inline
In-Reply-To: <20261219233047.38564-1-luc.bertho.kernel@gmail.com>

--4qRultUSBXirhOlA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 12:30:47AM +0100, Luc Bertho wrote:
> Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
> the LIS3LV02D accelerometer. This enables proper sensor initialization
> and functionality on this model.
>=20
> Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>

Sorry, I was too fast.

This should be placed in the "Additional individual entries were added
after verification." section.


--4qRultUSBXirhOlA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsoYmAACgkQFA3kzBSg
KbYj1hAAnmYmLikEiMciNcBMzgoeF5nTg1m9q3ZipqmAUvJp5MHQDSK22PMgjDrw
LteZ6sABIdqMUPRAOJrJF8LYDSsyQGx6RvduccJyL+44yXha3Ij1KtDozjM5Ew7h
5NPbb+2XRofwyzNAlcieEkAL+1PR4JzpTsDjlgbPZkgCcz5tc6W1c0pKsG440hi6
vGZectyr2ep49//PkTxr8rq0C2BJF2ivQIxdp+IdKeYT1Vf4UExuCxQwaciTm6D8
0XYtY6FZyAWCuljwhZL28W2S28ILuGpb5eY0nAp8C4nBg7mEpbzDCS0OzF5Og2We
0Itcslws1SDCmXikhPH38WrDZCjdHmSNYTGbVJ9qUJXQerJyUriei+jIsQ/NMFwe
ooxcBfqK8S0Cy2eBCnstgxlOoSLBst9/wbsUkTxDYWo/wlPPz0m0IvqhLXGJ0HBh
6vjbx6gDpZi42ruBqpD+8kUnUumrIkikMP1oV8NH1ReQ0wZ0mBf3IUJ0O7hC9Lph
dp4rA4cu22hfRCg4gMmJ47HgUgcfzZFNwO2+MFZK/8Q3JAqzRZYABcHwzVmFK+os
2HPhhfGGbcEzwMUkGMSXLdlFxUadZdN5btlLRaW8aVNmOk8/8eqkOwwSwN8mp8XT
8Khsrsrf93uWDp9jTgTVgIMPvjSDN3C86zSTGUY9Z7w8PP3SFJY=
=m3IR
-----END PGP SIGNATURE-----

--4qRultUSBXirhOlA--
