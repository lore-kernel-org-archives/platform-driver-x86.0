Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180557;
	b=c8c+KcoKhLnOLxmn+lRuNeY1pc705XE4CmFQeM1xdaxZSULCwqcaY8awbJ40cludrgoG
	 WU156XjB+wDQgXWBlwgqWd1XTeo/XrvpREN/7Y7HlAsCoM9/Pdq+3dkXZiXrrn91tXOxW
	 nyyXWGYeqQIAZZwXWEP7CydvluzHDk5XEqrHTsQJefLPYwukdCqPgjtzm1IyiIryTOS5J
	 91nlBXdJXXw2+K4f4UO28rOcYdW0yDanqIV1iyNxqx7OcI4NtFiZM03egTNXVMAwtJyp/
	 ltIfvXA0+dZ8GXTjUQ3CGpimjwJQwhQEFkFJF/Pus24MSftCbMhYmhOF9dpPbmHizjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180557;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gZlvNrvxlcUfSez1DAuxgHirHL0f0zPxhZYrU6ngNhE=;
	b=oF046t3PZpBfBxbpjImMOIr6WFBL/TNcEibM4ZTYdSe4ZX6lwEj8jy8DaxQdqHsOjwLH
	 UsRDoPzK2jJ9IH8hw0of0aGnhynb8Ce4b4xh1vPVH9lTzIDlrpUF3aBjxCTY4F9zjlP+6
	 Y9+i8+gBneHa/PR3rhk26d6StgJJAtgUZnkVCHBwHNjmcUXI+vheymvVIDUeITEqdjFPp
	 bQRUzSAEbaX3otthBzzbOIltknIpiiZr7Y+JxFQxd9DLeWFTe1ZUU9h8F+0P1+YzMSU+O
	 0h+fZhq51nrfXB/JH8a9se0UX7arDQTRZ5M4Nu2JxJK46lb53XyE+d2SiGyr1thISRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpbENFl+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BEF606A31D;
	Sun, 13 Dec 2026 16:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpbENFl+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180557;
	b=A5L4ScyUk369Qt5F6DMRgbVnlgXLD9JQr+oseP5/+VcOOhrcIDscPFGIlLGiCqtr9Ut3
	 JgqifnUDcI1sJcEYdd3UHc24yFX3mpct49mpZRp4cr3E9Zyjm7gASTNl1+/3gY1LckyyU
	 Dkp2QKSb0JJqOtIDHjVjf7B8zamSEcppzcfI8Js+l85oOTfoGhMNCormJI5Y3LzwhJD+h
	 E53Kb8D8vOUF0Ob31QSKo/F0uVLlt5JauKaemAsAYXnzu5UUkkeGPPUBqNV6ihSDvWi0e
	 bH+Fk6uXLkw8dLa3a0YNT/bZHa8jTVon7L7UC4ajhPgEtLSa7FMzzKtH7Yd4Pz2z0uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180557;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gZlvNrvxlcUfSez1DAuxgHirHL0f0zPxhZYrU6ngNhE=;
	b=TrOzYhMf15NxvSJARD3bUZnsx8EC9T6RqzbaEMciwNfWLTif9orxHK5QC075FgEmQFSa
	 3KkTGUdH9ITzSDTxAIgKir0qqSVUUjtCBFhD/xiD7lCdtB/+T8Ev1TfBDeo5l0cI9cBjR
	 9Qf9Hx47GiYed1FbRtlXNwCxdTPnb3E342QArkCeTNbsnVU96l6z1hGccMh1vhdZgHoKT
	 UKlLf5f2ZK9B9P/Y2XIJ0M4p4hs6B7VZ0u3HyeMVfMmwiuGf1VaX/P9Tiw1izCGHjQW1r
	 bnVYfvP8odClqwLcMziH9uxdITKH5YDsHFSlIoYMsohDgJk+ewyLFhFNy5zkVNxG+ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B9431F00936;
	Sun, 13 Dec 2026 16:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180557;
	bh=gZlvNrvxlcUfSez1DAuxgHirHL0f0zPxhZYrU6ngNhE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HpbENFl+f1x2cyQqDMmvKyiH+hN9zge8W1PY2la+SSLzuGwezWBGhnmQrP6OskGXS
	 B7VdahzsBdZvbHVdI5/ovQK6CCxcprBPehk3pfsj8N1+EmumsgLJQeG+f6FhafvDT5
	 PeBX5VDk+OAaNc9f7fGY2FqdkRNgoslwNwh+2K1GhuRvGewEikyZTDrGnrJMB43wdO
	 kf6Z19tw4epNM/mfa9RFhVeES/z+rdQUuEQN2QfdIBLocrPQ7JHEgLBGcsqGsEEgoa
	 +jhc5DBpoX9zRHaJjAUAG82R1d5BxCOIiRzldB/YmfHTpdqdIg4YLhHrmagTIUr0fl
	 EjeT0GLr0/WSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4DCF53580;
	Sun, 13 Dec 2026 16:49:15 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Subject: [PATCH v2 0/2] platform/asus: asus-wmi: Rename PM callbacks and
 restore battery charge threshold
Date: Sun, 13 Dec 2026 17:49:15 +0100
Message-Id: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6CMBBGr0Jm7RhaiYIr72FY9Ge0Y5SaFhBCu
 LstnsDlm7y8bxaIFJginIsFAo0c2XcJ5K4A41R3J2SbGGQpj0KKA6o4RPy8GAPF3gfCpIWk9S4
 dnH9aVNKW2pha2EZD6rwD3XjaNq7tj+OgH2T6HM6G45yatydGkb1/9kaBApuTqjRJVdumusyqs
 zTtwwDtuq5fW+pGK+QAAAA=
X-Change-ID: 20261213-asus-wmi-restore-charge-threshold-a2d0bcc81d9b
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180555; l=1488;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=THEE014nAZgpNGoDbe/TkXjvFizltNun8rcQJ395wF8=;
 b=3jFpArm3BNtzdP5qCQGswfglfZDju5eUofRvX7soDz9IEApMgJ9gF1pAwtCc209XDMJIKAmnL
 fN34WmnsejjB6pyN3r+VjJmYWEk6AFLqWYFoIf1q56zHtZZxHf+qZHD
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru

Rename the legacy asus_hotk_* dev_pm_ops callbacks in asus-wmi to
asus_wmi_* (as they manage power management for the entire driver, not
just hotkeys), and restore the cached battery charge control threshold
(ASUS_WMI_DEVID_RSOC) in asus_wmi_restore() after hibernation.

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
Changes in v2:
- Add patch 1/2 renaming asus_hotk_{thaw,resume,restore,prepare}() to
  asus_wmi_{thaw,resume,restore,prepare}() (suggested by Denis Benato).
- Update patch 2/2 to apply on top of asus_wmi_restore() and clarify in
  the commit message that normal suspend and poweroff retain the
  threshold while hibernation (S4) resets it.
- Link to v1: https://patch.msgid.link/20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru

To: Corentin Chary <corentin.chary@gmail.com>
To: "Luke D. Jones" <luke@ljones.dev>
To: Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Slava Birin (2):
      platform/asus: asus-wmi: Rename asus_hotk_* PM callbacks to asus_wmi_*
      platform/asus: asus-wmi: Restore battery charge threshold after hibernation

 drivers/platform/asus/asus-wmi.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)
---
base-commit: efc310878106a5fa976603093814b63d6ac26fb9
change-id: 20261213-asus-wmi-restore-charge-threshold-a2d0bcc81d9b

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


