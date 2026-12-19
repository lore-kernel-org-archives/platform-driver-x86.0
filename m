Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680178;
	b=F1c9GKBj+73L6M1D5ZLl3C2dsG+h+UakYPue/TW0HMSxttMkQxzAOdk+OCs1TNX3NdGO
	 /Y2s3s9BZbKPriBek5CrkIJXu5447fl4BPufqI8c7fKkYx+SgUKj2AXHZ4reZaCaptzp+
	 VAx+GpDyIbKkP9ogHKQx/sy2G0c7UbX0aA4xmw4rSXkYoKEtOCtbb4Cr9cw88reGmR2eb
	 nMIFivSDpoiv0FhQNCxox41nrQP/Eo99VC83h3I2tL5Y8z1d/WptWiXd+3mqz6uSG8edF
	 zkcesGVB4ucfFOc5BH7hzakdx/ZV4wkjgzU00t4TZaIUGcJsQktjSIRHLBXZ+CSJeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680178;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KoVaHuuGQRmFu9zumRKOYzYIAbCuFzgLt+GnvXszQIk=;
	b=SxRuCPROlTNqmZHyQTzhJpHkMAbIZPDYWjwfa3f7GZTEmwHSTe+u4OB7Ja2BF4eHvhvh
	 L2ixs8SN977tIRawkw8HzfngUPDvXVAEXta24WpLOxu47OFZM2mF9+jjQLpoCD/MYF3OX
	 OggbTJ5ejJ97WH8X8LLjZODwStIx6jGF+GmfbGPlNMLqB9a2wnSwQwc+n1+BUrAEAfhH8
	 2n1N8tmx5WZgN9PFuhpzCxwA/Ve3WyrPlJu8aslYoa8u0EdWV4ULNg3EozB7E3cE9u0Al
	 +L+pVOnef7II4uhPN0w//UKZdVZzuu2PR1mAPyyiX9PO8rbI131EV6v0xnNniyUF+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=acYrpmax;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0E3606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 11:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=acYrpmax
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797680173; x=1797939373;
	bh=KoVaHuuGQRmFu9zumRKOYzYIAbCuFzgLt+GnvXszQIk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=acYrpmaxyAW9c4O2q6jWQnr8XBuxm3iuX5zazV3N8RCV0WT1zHmVmjIZsxyuVk/Kf
	 fw+1kVz22znFSp7fPbeaXB4KP+XAlouk3qcu2bK6JTnluPLIkqyw3G27KcajpHutoK
	 U/CmbtVqguWnIxOAw2URq2xOb5wEPWvnePfT8uhU1xQAOBObHTworbyDIm0aca0rR2
	 ZEUHcEw7J7AUEwgkFmyWueg8u7JBN4to/gW60uXAiRNp152sw//o9eY5K+0b5WOFG9
	 VUXWxUA5GSBj3zQuTp67/lU/oYS2zKwww3W52PVkERloVwgTNqQ9kHOVCso6tWB94l
	 0vawZ6x95B95w==
Date: Sat, 19 Dec 2026 11:36:06 +0000
To: =?utf-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>, Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Mario Limonciello <superm1@kernel.org>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, =?utf-8?Q?Fr=C3=A9d=C3=A9ric_Aime?= <frederic.aime@gmail.com>, David Dietrich <d.dietrich@vortex2d.net>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan via pwm1_enable
Message-ID: <470e6fbf-9488-4c4a-871e-0fbfac0ddbde@ghoul.dev>
In-Reply-To: <20261218154822.1756868-1-lsobala1@gmail.com>
References: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com> <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev> <CAPb8o-Dcx2H8MYaUCytom6d4VCDMbmkX1YXaGKnfFD6zK4AjBQ@mail.gmail.com> <20261218154822.1756868-1-lsobala1@gmail.com>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 8fed8c2e5e9821ddb3a1f932fe056c2e4a0a3a48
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

Hi Jaroslav, =C5=81ukasz,

On 12/18/26 20:48, =C5=81ukasz Sobala wrote:
> Detection looks possible: offer mode 3 only when DSTS(0x00110019)
> has bits 18 and 27 set, as the ASUS service does. Because the mode
> changes both the fans and the power limits, max-power in
> platform_profile seems a better fit to me than pwm1_enable. For
> comparison, the Lenovo full-speed patch posted on Dec 18 [2] does use
> pwm1_enable, but there the firmware switch only drives the fans. Either
> way, that is for you and the maintainers to judge. I can test a patch
> on the UX5406SA.

I agree with the max-power approach in this case, and it would cover
both your devices, assuming UX5406SA also ties power profile to fan
curve settings the same way. Correct me if I'm wrong on that. This way,
v2 can drop the pwm1_enable path. Since it always returned -ENODEV as
mentioned by Jaroslav, it shouldn't break userspace.

I'm adding Derek and Mario to Cc here for their opinions on this
approach, since they were involved in adding max-power in the first place.

Best Regards,
Yaseen


