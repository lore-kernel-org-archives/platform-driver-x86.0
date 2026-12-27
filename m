Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409045;
	b=aFDgaOOrHRnMEqX11KCl3mmJLnguY8mJ1DOk+0SeN4PNSh77kJWcs9O1/e4Le5KZ2OgY
	 GqE5PIjYDtGNpteDGT4wMVohrqLqc2D3OaxunIqGBSRsVm0ho4r4I49RPVTXgM+SAGh2V
	 kL7MyZIzMPxqIXRAY34MHtLkqTlqd1hTtemTgrLLvLmlJEV7+2Nf5Hf3MgwliyjNdnGGF
	 h3Gold+t3swfRySkIhpI/tN/hTDkPvEByvpNWT5aHOtLOqUyYyuPOwZd8wEYy9SBDCjjh
	 A1lj6/y0sgvXMF+23oeLH52mUrH8LRO2F/Yls9/z2LDkb+yBGt4zYN94YcmEgjDtW3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409045;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=doLZiSsDF86+E6518vnXp/YyweKQ++R7xJ5f6OLtSkY=;
	b=JZkz0lscYjxZ79z/uhArwuYSjVUhiWj8WycTR/gbjpxeZ15We2j49J0qq39ULE1UpHhr
	 eT/ajq4hUVEKb2irIYKkoy58Od5vlLQkdgx8Q3Mhy2h9jdvCPkVGWWFxB4ITkF3FRg348
	 O/MUVvQu+XO9CUz3JN9YxVbWS2GJ4oU9u67L2UQFYH8lT+DJf4Spit2DE7wu+ptNJAEbO
	 qnGdIXoovSiRbJMJI1HyoMk27E8qgnoscq7fAEfxYodFE6JcOvnZAgGQ60HDumCdhS0VE
	 PI840r/yRGpI03MEGXVP4aMh9a2buO62QKStGv0L1d6QKvzVlDA1pC7pTk3PIgovJhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW2m1+Wa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18003606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW2m1+Wa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798409044;
	b=cCvYHFLAUwIOVZzI1aDwAstLSO8iNzTsIiSX2HbBObOuUDG+YrZ/ZrED1uA6qbakj3XA
	 +t9BGuhJMuRjJkBJPysz2ho63XoXuZE3N+PQCZY6zAeKhgtpQ1SZWa1RTcjcsA/6sh/8W
	 PTChQd7jjlITZOkz292CYGwLHdE3gD7h3VZVkPHVMKRjGLrCMrMWDICNMsX4ipl0Xf43N
	 loXBE/2a7X+eLxtGwewAL4b6MlMyJWpFfCzn05iNOQXCiIvsA0YlpSqiMYl/GqhMFti8i
	 otdeuPgBxFdwdjvzDrsXooQb2r9h53W8VyxxKM7Yg8ur+fL+ffOy3xwaJ4psYIoQ+kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798409044;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=doLZiSsDF86+E6518vnXp/YyweKQ++R7xJ5f6OLtSkY=;
	b=D+MtcytakiePWOP6Nsi394dsu17rWfDE5+i44rzibn8Vj16qcGxWx2h/0FriIaXH+oGi
	 w4qXA2XoRREXjYvP76ucetBUohB3ahd8jqJ+Y7EeKq5vXpC8cnLWtMsq9QFb7gcpG7tSI
	 PSvHDRnO5lVnZMCNxqRyaSjWgqnOwNxhBc+L06CB+np5QkKK9ekYYyQ9ooQWBze3uVKZT
	 FF49/3BClrKQ/SbcrNayUFPGefMGfJeoLhe8cacLZDH8mhEDVeaxTJt6BKWCpi75SmPc2
	 J27Uc98H4uIG5Y6yz4Z0G65Beb2+qCbDnToFoUNe4NUIQ5KW5qG5F0UyEjfvyyTMBQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B5AD1F000D9;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409044;
	bh=doLZiSsDF86+E6518vnXp/YyweKQ++R7xJ5f6OLtSkY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JW2m1+Wam5lBt4WzXIskNK6q9f6MnbmEyz5OG1efK1UvcUkxmV+Ue1tT8MeFQ86tx
	 962vm/x1Bqd5K7NfHFSQ7fyUDyyCZ+UzmVvKqbxFbEoH6syW3BWIUpky3S81XBvVgI
	 pxcaUYpDP4m8ueJRKUUtIj6ULvY17TemiEWFTs9WsXs/RJT59OnUXD2gJrXdbaAM7g
	 2apmVnrbof0eNA0f4oWTNWumOq16rIB3uEVpNZjsxF0/ujHXkvwt8Io+BANLbDYNC7
	 0nDueqdaGxkIzy9EwFjvzsyXApVC4VMsHheJofJc3YamGjZhpZMYfswFSahDGeKpvV
	 u79cvpz9+uERw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B62C581E0;
	Sun, 27 Dec 2026 22:04:03 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Subject: [PATCH 0/4] platform/asus: Notify userspace when the XG Mobile
 connector changes
Date: Sun, 27 Dec 2026 22:04:02 +0000
Message-Id: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1oLAq9SukinWY0QkeZONYi3
 r1jXb7F/xuYRBWDW7FBlEVNx5BRXQpwPYdOUF/ZQCU1FVGLbMnw81aUbkoYxln9F1shR56pZr5
 CTqcoXtf/9v44bek5iJuPF+z7D9erYGd4AAAA
X-Change-ID: 20261227-asus-wmi-egpu-notify-7e2c2fa23aa4
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1455; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=pLiPbgns1zmUi655PPmlH7CqFmIYAzDiRJ6E4CxtbJg=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsg27g1mE3H928dzifVbjN1fI04b9KkMD97SavwV9C
 ycfM1kVfqejlIVBjItBVkyRRfeGJwPLxMkzc4qeL4GZw8oEMoSBi1MAJrKKmeG//8W81hNSHyXE
 bgmsW7/Am+3Ypv4LNxaqHzypuErkl1XtKYZ/Bi5BFopBDW9uZDqXSp/dxHH3Utzkz+6JM5SmfBT
 /oBzIAgAmL0ig
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es

I have a ROG Flow X13 GV301QH with an XG Mobile, and I want userspace to
react when it is plugged in or unplugged. The firmware sends WMI events for
this, but asus-wmi only logs them as unknown keys and doesn't tell userspace
the egpu_connected attribute changed

Patch 1 ignores the events in the asus-nb-wmi keymap. Patches 2 and 3 are
preparation. Patch 4 makes asus-armoury check the connector on those events
and call sysfs_notify() if its state changed

I interpreted the event codes from this laptop's DSDT, but I don't know if
it varies for other models

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
Hugo Sales (4):
      platform/asus: asus-nb-wmi: Ignore XG Mobile events
      platform/asus: asus-wmi: Let other drivers listen for WMI events
      platform/asus: asus-armoury: Support custom show for read-only groups
      platform/asus: asus-armoury: Notify when the XG Mobile connector changes

 drivers/platform/asus/asus-armoury.c       | 123 ++++++++++++++++++++++++++++-
 drivers/platform/asus/asus-armoury.h       |  11 ++-
 drivers/platform/asus/asus-nb-wmi.c        |   6 ++
 drivers/platform/asus/asus-wmi.c           |  46 ++++++++++-
 include/linux/platform_data/x86/asus-wmi.h |  12 +++
 5 files changed, 190 insertions(+), 8 deletions(-)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-asus-wmi-egpu-notify-7e2c2fa23aa4

Best regards,
--  
Hugo Sales <hugo@hsal.es>


