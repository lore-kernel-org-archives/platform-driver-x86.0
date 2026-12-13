Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178764;
	b=x8oHheClFNVJHOMRp7wK1RWuokCx42zpMliV1TXiMwKyUCD9JbrXH3meGOF1P9s+xLfa
	 AXLeEA+uaL9kdA56R8tjRmtUWcQ00W6dxev5q2DzYFF7qhWP9XM0Mq44QUnWYD+ZJW4PF
	 FvHD+Xn3IPRjvpU3b42iVeckAuw5Y7rpFsnUSgQ9e4qE8jDcWK7Qimk64dHb+kzxEm70k
	 Ap4mrYPMVXBLX5t3JjzheL/v5tWw3Sl1HQFJvLjkQHmJ8Ev2FOY07lX2fS7G6oYmH3sbe
	 aqRQBhMRSd2ntV9tKQE5LMrFnra7/yg0yzjycaGlLRF1Ca3PJiN++4uMtr6c1qqUeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178764;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=2o+Btiyt30TkQBQ2PIQwlBkcQdDKUNWL+eVpwd6Tp/I=;
	b=DtrszOKqWr2cPXkiPdkVCTqz9v41zubbyDyxKizqNs04lbrpsMDhECaICSzAkjtg8xCe
	 JI7qI2R2aSuYixLdAomDr9SrmSqniTgKio9RKFOinQUXsGDDKBDefCPlC2J/Z2eaUzo4D
	 gA0Of0Cx47XHaEiAbFH9EP75ZXH7aaILiuEmd8RYMJb6Am8YXb60GVs1b18zPoTcwP+OQ
	 Awq+Wfmevti28j/P0C8Lpq3xRppdcuUlKuFA4xhdzq4aIsGZtUfRfpyHuiHzm8SVbGZFp
	 uKdsBH+xR9XuPYn39ZCs5inJihGbK2UtQu3lbo9L0sbB1+ZiSFMlo2nCH0MqS2FsR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=MSlrxClZ;
	arc=none smtp.remote-ip=51.250.124.96
Received: from forward100a.mail.yandex.net (forward100a.mail.yandex.net [51.250.124.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65697606A31D;
	Sun, 13 Dec 2026 16:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65697606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=MSlrxClZ
Received: from mail-nwsmtp-smtp-production-main-26 (mail-nwsmtp-smtp-production-main-26.yp-c.yandex.net)
	by forward100a.mail.yandex.net (postfix) with ESMTPS id 6B95EC042B;
	Sun, 13 Dec 2026 19:19:12 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id AJZebWmcNSw0-38yrM2WH;
	Sun, 13 Dec 2026 19:19:11 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797178751; bh=2o+Btiyt30TkQBQ2PIQwlBkcQdDKUNWL+eVpwd6Tp/I=;
	h=In-Reply-To:Subject:Cc:Message-Id:Date:References:To:From;
	b=MSlrxClZm3F0k0ZQqhfPjjoggIHZIJ1vhXpPlWP9Z/xAlrGed0ma1KAWIdLjfZprJ
	 rEAMMev/u7doBJa68x35urGKTnTEOUZawMV9pWBpCg2mUGJ9G452NQiZdInvwg2IXN
	 l5qBq3941+6Epb0ddPzg2ICoivtDrKAdYfgUusMc=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@yandex.ru
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 17:19:10 +0100
Message-Id: <DNJQP48QJP4Z.W7UCB91W0GF3@yandex.ru>
Cc: <platform-driver-x86@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore battery charge
 threshold after hibernation
From: "Slava Birin" <slavabirin1@yandex.ru>
To: "Denis Benato" <denis.benato@linux.dev>, <slavabirin1@yandex.ru>,
 "Corentin Chary" <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru> <e9918830-b07f-43a6-8d8b-45d502211240@linux.dev>
In-Reply-To: <e9918830-b07f-43a6-8d8b-45d502211240@linux.dev>

Hi,

> Do you also know if the limit is reset on poweroff?

No -- on poweroff (S5) the charging LED stays white and the battery does
not charge past the threshold. Normal suspend (s2idle) also retains it.
It is only lost across hibernation (S4) (and asus-wmi is not in my
initramfs).

> Are you sure placing that into a function called 'asus_hotk_restore'
> is the right thing to do?

Despite the historical "hotk" name, asus_pm_ops (.restore =3D
asus_hotk_restore) is the only dev_pm_ops in asus-wmi and already
restores non-hotkey state (rfkill, kbd backlight, OOBE, tablet mode),
while acpi_battery_hook has no PM restore callback.

Also, would you like a separate cleanup patch renaming asus_hotk_* to
asus_wmi_*?

Best regards,
Slava
