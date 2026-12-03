Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288402;
	b=nRpB5iXZ5cWgprBPQEvNdPzpf2kBj34WGjO6ZnRnd2CIo1ygkaJvpUFiOyr1+PuS0Btn
	 mNNkaTa1iCIH13Ig0U7bKV4gR7Qo7jLgIWLoSee9IHlWvLYgQsIQdWYWu85ECisJ8iTNU
	 qsBkJIppm6PJstAeNlR0+1WUhHAxf1ykO4dIvlOmCSeX3YPh2LpSvzoja4emXe5DqLWff
	 LbCx2J4VTmgGuj25SdXPan2UWErspsXbrmHLcLagrYZ2xc+PurroE6ve0l8GlBl72nQCY
	 VMW/VxPkHVk54Fj/01FxPRYQVTpO778CpKB2RcMBXfF+57PDXMSWfK5QnnYE/D3tkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
	b=fswhLP6mcKly/M3GY+PVOS5a/H0sY1oEXDGDJnsOTKB443X3IK1OK1Qh2sKTmiOaV0Fn
	 bkun/5zRaiR8HJwSvXUHjZiN1AvTtT/tgZ4VK5M7RhjwlmjqUTrJTyMiZpP2rs+3y2WdI
	 SbviF6eA3YCH/Hf/VAaZMbY/lHIHEy3FCwGhwFv4e2uxiCsFWnY2aE7kgJdUIngqrivAT
	 9Z8WUyzDQEeuhuTWgTTvyP6uSKWrAmJrR+mKS5XW3cFpUQlIqjA0YTYlQFVDcGMvG/eXc
	 6oYWS7YkM9ajWz94KNyL/veF5QQdJJlebrXcTHBSTg7bDGsnQnvw3f1rb1HrSAi9XBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AAC606A32F
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso122339375e9.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796288400; x=1796893200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=NgUSHqUwjP6PJ+J1h5QT5YkAFfP3EO2zJjkCfruoyfVyof3kEdqQAROmyPfiLaEEJs
         WX7x1R3hpQwKOiq8p6A5c/bB5hireXHMUhldDZV/peCrWx0iipSO4f2yrH+seN6eXGjK
         hBWpP95CRinrJOdlsbZluJNFW0cM9jxCKtxdK0Ok8chGSGXPh6oq+5CuxlBXJNy8ritE
         Qi26sArJa23xvSf9v/OBvFvOvofapXR36+BIvDH9TqoZipR69QWOl7bMOPEJh7EHiZ/W
         4quRaCgmDxccbaQW1frJzkcI02XQoDfk34qXL0SV1hFRqdDXZB7/p0Sd2dPvlQe+W7d8
         aeNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288400; x=1796893200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=Z0pGuBEntuGgJnoWnX+y+PkJvfQaUmctKPyRIRVA2cLavdqDBbdBFvjobMOvL7U0aH
         3cMDLZnsfaiesS8XgL9YU6y0V+5sKxSJENZnQNapUUn1x3KcGPN5i9zCDIO+Xw6r7YnQ
         VaS2EXNlCOfzgeGQXRvvl7HK/gDoMxnSRWYeG1z+2cC5JLStbYHU48q3jxtAd/pnmcFI
         v7kb7WPrY8p7RBcsYrKGSwLr6a4udDM2qr+6+hxZaLbB9KvzRXa2cskPXdXPLaW177EH
         awhd6SHZqIC1cScS3k35LFcZ8IIT5bonlht0hu29lL6X7/W6aStbeYtQTlHR1nBEjODz
         dU8Q==
X-Forwarded-Encrypted: i=1; AL+hErHqf1gMqIl3j9WOO1kSSHiLqtPkkZnmPRQ8TyYlIwc9Eiq2muy2nUEpP4dTxWPmSA4ybhfbNAj3MXHm3jXjnRYSNvFV@vger.kernel.org
X-Gm-Message-State: APuU4Z9jxj3G49DLIwWcM3MxHiPsZShTrMJpDWcs/Ccvt+bEKYYFip+b
	msT7kn0Wi1P+HkAPEkKEO71uJXWG1uhd63CsaVFJfXUQcdKqqe/rquyscRfzT5P/DVw=
X-Gm-Gg: AZFdTZcD4JQbCkf0RzYhIVNcZqXmbH/vtV4tVRXwKzPYmxYFLFpyJ4bhhwRYq8tfpky
	tdRQmkvnYaYXnp5pEMLyjhDWjBgQOF9kjQMQohpbjfA8QLHfEAawdQQn1XrHlcUMJzwXCEa5DWx
	4VE7hnzTqeTtJIE77wxIgRYvNiJtqb5IqUMLNOoLsUGl4YTidQzbcR6inMtCDnQkIXh9nxODyVH
	x7grGcDfKfNA1ZRprhTDQ8GTlk9TTVta9PSXvq395CyraROtIj2Au8uV3nbxmcKmKSVy7vQzRHS
	39mIVll3s4KMcoAj7lolCFDdi7A+QPC4vVWjbpmcMnROnQi13amoG57bjMp9HS16u/2foZZTmjs
	tPc7Jt/FbLrbT66QsjhbfXk3/y/o0YJSAKaQT3ADSu9IM4ZiLOAantC4kwGKvZgVeManKwehbcK
	+fPMcWCNbzt4JCocWHHGQmmxHh11CoFen/tlsjCYks5LYaaoj1Ymn5aa2hxTYAr/vPRd48aRw1D
	eGW7r2FVfuRHX8bGveCs0ChkJSaauHMbMS3PiS2gYsHk8YT6oyjU0rGMwb+02YtCV82owzWuKc7
	HL12BnL039IpUmXkP3tuq3A7BUqk0nGGCU2gf8/MGTRSKLHGeQN0gVaz7Dz3BQhjzEibEOCxr8C
	1F4Cld6zahAP+zg==
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr970131025e9.9.1796288400499;
        Thu, 03 Dec 2026 01:00:00 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906817ccsm759262605e9.5.2026.12.03.00.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:59:59 -0800 (PST)
Date: Thu, 3 Dec 2026 09:59:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Len Brown <lenb@kernel.org>, 
	Kevin Cuperus <cuperus.kevin@hotmail.com>, linux-sound@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
Message-ID: <axEu8-RkhrRPpBvR@monoceros>
References: <20261202031233.171555-1-linux@slensky.com>
 <20261202031233.171555-4-linux@slensky.com>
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
	protocol="application/pgp-signature"; boundary="ennfmtpzdf3x5rrz"
Content-Disposition: inline
In-Reply-To: <20261202031233.171555-4-linux@slensky.com>


--ennfmtpzdf3x5rrz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 10:12:32PM -0500, Stephan Lensky wrote:
> diff --git a/sound/hda/codecs/side-codecs/max98390_hda_i2c.c b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> new file mode 100644
> index 000000000000..c628d0c4ab9c
> --- /dev/null
> +++ b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> @@ -0,0 +1,80 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// MAX98390 HDA I2C driver
> +//
> +
> +#include <linux/i2c.h>
> +#include <linux/kstrtox.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h> as I'm working on
removing that header. <linux/i2c.h> already provides i2c_device_id and
acpi_device_id so you can just drop it.

Best regards
Uwe

--ennfmtpzdf3x5rrz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRL4kACgkQj4D7WH0S
/k58+wf/UBSkD+X1UODc6+na7h/75DhFChYtxqm6gUvJ1B/d0LGM3e2VKOCMmDZ4
+syclQ8co1XdyEexWcp0NIcdt1RXCOpevhD2pF2nOoH1NAmP/ArrKbrrKlcM6j0N
UFFo4bsUeb0BoC50s0oXFjqx0yDRIsdYlpwHQI7R9f6ULCnmihvC5MarJQ+Ofh2w
JoTqjpK/Q9vSURlzgquroXB2eGmPW8VMGrlWB8Q406O0mpCwEuB0ucH+b6eCoTpk
1Uuk7VqK5wRr61J7dzLjyB4rvVJ8iZP+iPD2yTixzOqlNnca3oiXOsyvTKlem6YZ
5Cet2S7YxtfReplOJqH5h6gszcSMJQ==
=5Egj
-----END PGP SIGNATURE-----

--ennfmtpzdf3x5rrz--
