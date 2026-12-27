Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378720;
	b=pHDyUJXpyMOP/K/NEWA6MidTlSP3FS+BDeAOACAOCy0WbBaFs6fhJFCGfMZXDgAEesFh
	 41kqotlRe+lMSShWroAUe2K6MxFqiu+cWxzqn5n3vaLifY2BlbRsUy4Dhs92XuKFJxCWy
	 MDbWA5hOkWRt+F15khbQLc1/dQIYh1Jgkx4s3rM6By1RGGGctVd+LtYrV3puoDvkLcSXx
	 /Ts/gRT+aX95gQgC76TPwnuzv9SuhANunY5+3ghCu4Qd/uricDtUbqoaMfLSF9EYwO8aO
	 d7weDnSWRZgRTbMl3eURrw1q9d2PgvvXKdmYBBMrZ9bWAq7SAM5AZOLvzfJa4vGNnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378720;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a3LXMvPjMbrzrtFnltPuJXnhOCSEWur23fJDoxDyvdU=;
	b=cTd5w6ahoSvyXL1dgtTmB9zeZGhd7iTpp0qhL92jgMaXvO3Hti9kGZXWO7swJvcXLEFw
	 ZfHNq0sTnoX0fRnIqR2GyBTkuJmbdOjTFO1i2uWqOoaMeRqI437+SGeBjRZKCYh7G7IFx
	 jQM0us+OfCBMtsrV1xKsI5pAApKqZeyBxdRipjShLHa3rZrRNXdwcF6dcw30Fg+gG3lBq
	 5oQv9rF+XfBKHPUA5vQVHK0B6Je7dpFTdlrL6n+z4nyOWH3f8HUW1J85SEFd1nCI4Zy/f
	 ulZm5CPf/aB73KkACpeQUMKPpBQLiAX06TEDuo495No9Mn29w+iLuUxIhyP+CrIQQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b="K5+PNj/o";
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4DE606A31A;
	Sun, 27 Dec 2026 13:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=K5+PNj/o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1798378716; x=1798637916;
	bh=a3LXMvPjMbrzrtFnltPuJXnhOCSEWur23fJDoxDyvdU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=K5+PNj/oiwEqP/gHVCrlhX7HDPiak612hc/8mXRmgWit3X85L8XvUkPuvOYnXqV47
	 OUTHHr+aawUFLDPUPkf9juwOOoOfquZ7wcv7xYa64Pnn5mA79DZLgVIQyTcprlprAa
	 dl0YaT+HWl1jbUPgz+OWntS05rocQQKn2009l5JKt6ll43vqhgwh+wZnZ/xVGvVAJF
	 QVw5YdUucKPygh1pgzviMYiWkqjDRnRzUzAb9c6Dhlm20y7o0O6lqOqtsl2HdTPjyS
	 VbQYap49rR91pgIrPGlwujpSJ+rxxmPCoB+qvsGdCg8PGbSUTe3c0bsuHg+7nsmT7C
	 aCx7h7lSrgIuA==
Date: Sun, 27 Dec 2026 13:38:31 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 0/2] platform/asus: asus-armoury: add power limits for FX608JMI and GU405AP
Message-ID: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 114d8bddc549f1f398b283f00e9804695d28c20d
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

Add power limits quirks for two more models, taken from their
ThrottleGear XMLs submitted in the asusctl data collection thread.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
Ahmed Yaseen (2):
      platform/asus: asus-armoury: add power limits quirk for FX608JMI
      platform/asus: asus-armoury: add power limits quirk for GU405AP

 drivers/platform/asus/asus-armoury.h | 50 ++++++++++++++++++++++++++++++++=
++++
 1 file changed, 50 insertions(+)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-asus-armoury-gu405ap-fx608jmi-dad36dbf52a3

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


