Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121023;
	b=ZlYYEFyk9eXAeOgBM/UtHaw/rj+jfaD3yJEBVXdUQceoKkJnV7TlUZ5NP9T2YYO2WyGT
	 PVf7bH7satS37NrXVaHLSOO2vPMFP9kEJqtsTMxMpsUUMIm6bilVyCDq9umA9QmB6ho46
	 yZNhd+0/qNdsfhxxc1wy80TObsqyNa0hE+2d5v9lewvJX7Tg0lbpue3ElS3eOmxON1PMj
	 +LwiZyKYvLjOtJy9Y47RNZjkDvXCiAPaNObXpJPZTKGykepdMktx87spbzS+AyQ00Q3da
	 Lmkgc7bXoFSKSDKstD6F8m5S/MBHboKCgbKEYKG4VXW+bsOUOZXx6rUCHgbpKdLMWyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121023;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NvrxRVVBVx8o6pewJQrW+UPS8+eh6LwOB7oWRhK1p2g=;
	b=2aNPZtb9QURhguvvwIR7QSon6JE7I7mDoazISitrwfRRijN9/Ib2mo0DDLJahinL6XL4
	 3fVnsfznFQ5FXttPLg0WBJZCvibE77JwlzkCc+UQ1MOi+7clYE0neaBZfk8leLOLEkntV
	 gt5HLwAvqlkfrTnWfP8Tw2SFzbuNg1rkCFvztf0U7ntlkDVM4s09UiHEVHOC9ZUj2uw70
	 rb5SFszwzfZEqiEUydBJhH265glxs9llvUiMkNUjramrYx15lnubWxTaiiWfBBOLsUm+y
	 yKKUlgjXNf5igiVkRlmj45grIAqlqtigawMOZgmOvtOtrvW03WUstqmvbt1q+2enKtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZcUS6Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDB0606A31A;
	Sun, 13 Dec 2026 00:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZcUS6Vq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121023;
	b=bOlkzj4kJlDx1c2Kj9a8x0bHRTn8bJyIDwaEN2C2GXdxL9547FoqpWyy6EkRuXZbeCoI
	 4jH/wSYuyJQklWezLScZBrohdTMlq3z3I5psrxP43ladd93H9LMSzIrEoLdrrn5CCEasq
	 6x5h/32gZbFT88UPH5ho5oIjeE68WWeaRm0as5AFl44NJyVTsRpQjKZDj2a1HL/ABSDi2
	 KoicajRBxBDW0EZZfedqWJaNda9VWgXNjLS+EBKt/DR5hQoSBNkfhouDzhUPx8xqOYEkQ
	 Shqui+lhzqi3CMxbfrafMmDbzbn6Oxv4OVjbB419JuQoVdbF0N1JRl9OLoIxcytvLbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NvrxRVVBVx8o6pewJQrW+UPS8+eh6LwOB7oWRhK1p2g=;
	b=lpMkuWJPZMK8bV5rKc2o+xz24zxSyC8RAqep/LsD0KpPkZZbVhbjw8MbmqFqIGB6JYJW
	 uzEF5e1nUXRV5FoBUrfW60ikexm05zPaywlz3Wr9MT9mhsHLIrrf0t2rI2KlsQ7Jh0J+K
	 iEbL84KTR2L/PEBB8vFrno7pgwu+TlewO67gESHqoRWTM0OhxlWdEcDCBCeS1lx2We077
	 hx7Uj8pypUWLIoT/6qQ18L2iQ+h99bHBwk+4mdL4UqFBnZsx4AudzsujiPXvBDPVUF3wi
	 V42wLFjElV2ZYEW6vT73DmhA3iYA95CvcuWj1aalY7/JTnlH7T6c8S8pwKfnDc/6yfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A328C1F00936;
	Sun, 13 Dec 2026 00:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121023;
	bh=NvrxRVVBVx8o6pewJQrW+UPS8+eh6LwOB7oWRhK1p2g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hZcUS6Vq1uDNqnEA77SygAlun3mkqmco1l/H3vBdlgTMS1sfSv5Bx2FQctwIYD88V
	 mRY76Cm1D3Rzf7+DQEokZ/aZk3Le8zmQlBlo+nnt6JRnlMvGfKUMOkxpxyvXMI4QVL
	 SjjOprlyU59GxPmcAN7j1JmA78bxTo4MCnd8Rh9uYMWSeksNIGQBya9pE5UnQ01Fth
	 veWPwS1AHJJD8mXb6O/lRKipuddDuvNOa9m1zTGRIhTOEC3ANxXh0FSWm6ohtriYhJ
	 /OMJ8ysC/eyvrAeQDfwvmn0NBda+lezX904sKbbGaz7RoS6+2zpzxBjWlyUwp6CVrs
	 J43oDQ+zK+48Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 006E05313C;
	Sun, 13 Dec 2026 00:17:01 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 01:17:02 +0100
Subject: [PATCH] platform/asus: asus-wmi: Restore battery charge threshold
 after hibernation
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
Message-Id: <20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNywrCQAxFf6VkbaAzgqi/Ii7mEZ2IdiSZ1kLpv
 zfq8lwO5y6gJEwK524BoYmV62Dgdh2kEoY7IWdj8L0/OO/2GHRU/LwYhbRVITRNTGvFhlKfGYP
 PfUzp6PIpgnXeQjeefx+X6591jA9K7RuGdd0A+o9vtYUAAAA=
X-Change-ID: 20261213-asus-wmi-restore-charge-threshold-a2d0bcc81d9b
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121021; l=2197;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=3VXEavQ5HfOTWL6dd1DrREkfd5QjFZhLdJbtMM8kjLw=;
 b=2mg3RZjjk26F8fZPq+eulA0zXqwSCHKawhBjHmNw4wdKrTcfDNwferr7IWKBMQA6Uu/+NU2GG
 GYLuQwpi3TyCXpQsJ+I1oTHsFfkkjwhdswue4Ot+4t78MGVMcd7MkOa
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

On the ASUS Vivobook 15 M1502YA, the firmware resets the battery charge
control threshold (ASUS_WMI_DEVID_RSOC) when the system is powered off
during hibernation. After resuming from hibernation, the sysfs attribute
charge_control_end_threshold still reports the cached value, but the
battery resumes charging past that threshold until userspace writes the
value again.

Initialize charge_end_threshold to -1 (matching the existing >= 0 check
in charge_control_end_threshold_show()) and re-apply it to
ASUS_WMI_DEVID_RSOC in asus_hotk_restore() when battery_rsoc_available
is set and a valid threshold has been configured.

Tested on an ASUS Vivobook 15 M1502YA: with charge_control_end_threshold
set to 60 at 68% battery on AC power, the battery now remains
"Not charging" after resuming from hibernation instead of switching back
to "Charging".

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/platform/asus/asus-wmi.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index c57908e6c..3cfcc12e1 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -1596,7 +1596,7 @@ static DEVICE_ATTR_RW(mcu_powersave);
 /* Battery ********************************************************************/
 
 /* The battery maximum charging percentage */
-static int charge_end_threshold;
+static int charge_end_threshold = -1;
 
 static ssize_t charge_control_end_threshold_store(struct device *dev,
 						  struct device_attribute *attr,
@@ -5482,6 +5482,11 @@ static int asus_hotk_restore(struct device *device)
 	if (asus_wmi_has_fnlock_key(asus))
 		asus_wmi_fnlock_update(asus);
 
+	if (asus->battery_rsoc_available &&
+	    charge_end_threshold >= 0 && charge_end_threshold <= 100)
+		asus_wmi_set_devstate(ASUS_WMI_DEVID_RSOC,
+				      charge_end_threshold, NULL);
+
 	asus_wmi_tablet_mode_get_state(asus);
 	return 0;
 }

---
base-commit: efc310878106a5fa976603093814b63d6ac26fb9
change-id: 20261213-asus-wmi-restore-charge-threshold-a2d0bcc81d9b

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


