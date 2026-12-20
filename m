Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797830;
	b=LE1mUDCVQyEqwD+MdGfXWfrAecSOhniqUUMzlazrwclbGEifqEt/k+hgCYwPG3N0kr21
	 bxmMz7/s2SFb7qFwmqbNnvrGWvoFWTEJOkFfKtYXHDxoO+RPWZFnLqbYHzDrSttSFLYNr
	 +si/y9mfrOpBLrhLYR4awx+IMR/EUgpJqSaDWxWuadi4Q/PbheybODhSaDmRl2xKy/at1
	 jeb3zNdZhDP7QQozJINCfZlNLBIn+eoQqPyxoJe2XOrf1zzY0ZY/d9MwDK92wR5UuTeZu
	 hoMQ4tl7pQM79p1f2uoy20WjKK61PC1k+s+KlhlnWVzEQDt6Ntpzh22k0/6kUBHHu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797830;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IcS3HznKblhkLJG9axaL9AZdEqkbX3bhP+hAmWGhF6A=;
	b=hBvMdr7RdZJPe0eRJqSwzlzsLwrOf8qfzv/vOTCbaJ/kFh8a0dGHe1LJXHY8AxlbFSLE
	 /EieC04ZxjhkDKbIqeY4EZGi7mLUF0vvHmyFfSm3u4P2/r3oCBJvbndj3zSotI0Q3/+N7
	 Vv2HaZu0hZLavAQYfM9TzVBDO5yBzJnQ07QQjMSuaH7uvUwhsw1TPthKnd+DMLu3ROiGF
	 q2VRg5qg1rNslLwF3a4tH/9ILG5uSfvFy34tRqkJr+hLCmyWDu983XWocfAyMkAl+vhup
	 /rrCDZWyDT5+kvBcwVo44kGsziHRYBEiT0IXeRrM5TlTmbII9Miw9K7UDi/vqiqSl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=Mxwlyvm5;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C580606A31A;
	Sun, 20 Dec 2026 20:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=Mxwlyvm5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797826; x=1798057026;
	bh=IcS3HznKblhkLJG9axaL9AZdEqkbX3bhP+hAmWGhF6A=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Mxwlyvm5c3ArVisS+vFEKDoTyD0wI0ApjkOqXrNPakYswwR6PNdOzQtyzV71AYT+v
	 LaTf6FZp2TmHNrYs+jrDjN92OjOTLSG8xCQrlBxh92wnOoP5I3t88aF5O9Yc4rSrs+
	 x3jAHuCo4vSDRgvH0uLoQO4v1140MWoMh8BGzS9xYsOdLsbZoLO6HbpyzTIGgAJKTj
	 LxzD3gJ6xWrmkw26xQW1B8I9yT8Cwll8k75iTtRf1je+52XsncxM9RD6oMC0OViUEv
	 sPVeVlokZnnYv3J0DWlJ6G0+kvkz5V2LIhubU2CeGnmYNvQhTglkXbxwK8YRG7aBii
	 s0fjhpDvrgTXw==
Date: Sun, 20 Dec 2026 20:17:00 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 0/5] platform/asus: asus-armoury: add more ppt data
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: b3232c4080ca3d662f03948fe841d8be742cc3a9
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

Hi all,

This patch series adds support for five more ASUS models to the asus-armour=
y driver:
the FX608JH, FX608LM, GA403UH, GU606AR, and G615LW.

The ThrottleGear data for GU606AR does not include the base TGP, so
nv_tgp is left out for that model until it can be confirmed.

Best Regards,
Yaseen

---
Ahmed Yaseen (5):
      platform/asus: asus-armoury: add support for FX608JH
      platform/asus: asus-armoury: add support for FX608LM
      platform/asus: asus-armoury: add support for GA403UH
      platform/asus: asus-armoury: add support for GU606AR
      platform/asus: asus-armoury: add support for G615LW

 drivers/platform/asus/asus-armoury.h | 143 +++++++++++++++++++++++++++++++=
++++
 1 file changed, 143 insertions(+)
---
base-commit: 2d2c81b350bf9edbcf74532a842781a7ad8d5271
change-id: 20261221-asus-armoury-ppt-2026-12-d7a885ab105e

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


