Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676936;
	b=bdytIqCLF6TcjDhyguaMP0o68kmPfD7+DThqIc0bmI6MXsB31Zfwcc6Q/IcLUAOVK18K
	 hPPKc5NGtQC6tjc6Ka8xlb/AmnqmvNfzjqMNY9XeITB8J69onPFQKibFHdsIHeEzwyIWI
	 wVok0Z+NfJnZWrH5GNAx/7evN/oV/pT+QUYKJlupYpJD6fG1eR0Qk3Re5bIBw37qAbRKJ
	 TqQNQGV467BVLEE2WUEr6usEFvZK+Jv5ZI1kJquMAxQ30ZahmVevUhsjXskmN7h88ggy0
	 Y0xGo9HWFxi6SesnwedxpVPHszxGrddm/M3m/YEv/n8hCYhSIxfJ+zpJ5B8HimVs7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676936;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLb4Wf4V0KO41E/Gq6Hw6h7xtTlUy2EcDzBYRx26CnE=;
	b=sgB50wszVUqtn3gTjicHnpinrAJkGgPGBMNEOkbEbt+PG3B1pJ4v+eHc9DHMYWKiMMRP
	 9ybvSXkkSDdpHBHcfkvuda6q+tEobSBvPl7Vsnf0SSJ8hx2Gf47sYPGXlFjprbzjY9mIY
	 hsftzTfpoAxkbkKsaZo1+9fRTHtIBCfBxTN034Ixkvqt49FKdWsnPxcx2DbEMMZ7gdjyV
	 fe/gkWGUb+f5o0qoedWx5vbymRMti1hr+WnzAoolFdUdAU6j84hVaOANWOvDeLQ40s+Nx
	 tq65NP/x3c4sYFiPpyNdI+P/8lVsRzPqmVtpbPEAYyMPzxOW3Z7nRdsBlirUeqpiW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=QAJT1hLf;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C78606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 10:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=QAJT1hLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797676932; x=1797936132;
	bh=gLb4Wf4V0KO41E/Gq6Hw6h7xtTlUy2EcDzBYRx26CnE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QAJT1hLfYrKlQzCQ0RhKq5NgmVxJEqomjUMjxb/jamVjx8e+IS3g5RvR6abyK7+yp
	 MSGkfM61qsZ6Y5JMoCSrikCGog3SO4Z9f3MTHJGU+I3+VFpgzte788A7v65R0OPSVT
	 sehTpcBPs6U8N7f13c27lL24yB4I5+Jp+eYtUNcMXKi1RkivmBleYOLge4/gtk9k/5
	 fvj6ryy5CQwWMXZ9VAAqkDNDp+QT8IC/oNoM/pRHWkQfmiQjAAqxIUtMcW0BR0FgVF
	 0WKX6bkN75cTY8V4BBmx2l7ZJ2UlXaXX5K3HXScq+y4UH5NEVmVgRSjGSPlSd1EPjC
	 5NfS6bkBzgFgA==
Date: Sat, 19 Dec 2026 10:42:01 +0000
To: =?utf-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] platform/asus: Two fixes for ASUS Zenbook S 14 (UX5406SA)
Message-ID: <c4835103-bc29-4b55-be28-d2d34b63181f@ghoul.dev>
In-Reply-To: <20261218154456.1745097-1-lsobala1@gmail.com>
References: <20261218154456.1745097-1-lsobala1@gmail.com>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 6c0669c9243eedd477bdfe13fe070a36d7fb4dae
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/18/26 20:44, =C5=81ukasz Sobala wrote:
> =C5=81ukasz Sobala (2):
>   platform/asus: asus-wmi: Report the GPU fan as automatic after probe
>   platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to
>     KEY_SLEEP
>=20
>  drivers/platform/asus/asus-nb-wmi.c | 1 +
>  drivers/platform/asus/asus-wmi.c    | 1 +
>  2 files changed, 2 insertions(+)

Both patches look good to me. Thank you for your contribution!

Reviewed-by: Ahmed Yaseen <yaseen@ghoul.dev>

Also I believe this should include a stable Cc because currently,
closing lid would cause a hard power-off on this laptop. I'll leave this
for Ilpo to add when applying if he decides it worthwhile.

Best Regards,
Yaseen

