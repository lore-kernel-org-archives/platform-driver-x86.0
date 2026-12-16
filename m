Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437382;
	b=Yt27qSii1rw2tbATq1uAv94kgYl9PKe4deRRxoakVEMlG6X8zEgMFRrxGT/YKiWNp9DY
	 4oYtJ8ONVKo8K3e/0BStEv+kIsOH8nP0xXVwB/vEQIrz5gcODapjpFbe4l3CmFXyWKYz3
	 epT6MNG5y7hwY4W8AaAsL/5o5bMyTv0j8x/z5qx5bftYl+IGs9uavjNTl6Yw2TtsD6Qvn
	 WJGYQy+dwmtai7JOAv3ds0mGddScuU6rerSWeI7eZChfjTTZe1qeJSUpnhpLYcWtcqJ0z
	 GGZ7CcCJ0LspLShDrYkQAMSRyQVDCqSyV+QnxAJAYce6KCQsEBYXXgVUIZ7c6lx2J4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437382;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d6/4WwQCyiVvbaA7PjVg+onGDb9CCSOnGvAHw5t+OD8=;
	b=1ZLbAs6h/ZuEU0S5UA3Uoa0q3CsvEl8NTyY+vhT9WjF6zIXNE9LFF11Zt3fOuww7OVNE
	 wcpPl4TrTDX+HaWMCi1X4N+vNlyOSjQX+npmdVGbImEchxtIjOIxfiic3BAHdynDM9ynn
	 mOHjrWX91d7Wrr8xFQqWqm020vedK6LI457ff1byXWeioOVjbiN0ZDxqveC2VqIAATjra
	 c/vseMz6gcESdHrabZcK617AfC61HVPXsziWkZ1itT9LNjLG1UItrCNFgj53Pd8LrBlHK
	 Vq4UHeM5wsxTgxkETtzuNwGjjWcgOqVl50WNu/vu97YzXcghyGwDfltEOv6ky0767Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPxchlV1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ED9606A320;
	Wed, 16 Dec 2026 16:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPxchlV1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797437381;
	b=y6ukjVCovLeT2DUFjaLuuf3o7hb4NiWyAldc3ncD4rosUMR56sve34BGCgC4x7hwd52p
	 AOI8nY6Ew7jYiMscBQhej5XvxzIJ5CmWEk1tv4q/CCdZ+Ex/ysDwVoPjfpw6a7s9G7aMf
	 prjlZWv4NZ/fOPq+ZFZbe7/ydrnpNX4+pi/NAZe8rA5IE0a6+H+5F+z/BeaP0N9PEjmKO
	 aH+G7U9seBqkb8PggrlNnSCK9XOE5K2X0PrBAOf1t7feS5dridOpW/nurxX+G1ngo5BHb
	 5AJwM1JEaEeNNLUhvnK3s+bZwYrgD4U/aX05JZPjCGRFzaU+jRz6Bq7AWgRixXzwT0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437381;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d6/4WwQCyiVvbaA7PjVg+onGDb9CCSOnGvAHw5t+OD8=;
	b=r/cm4VtHL6adNRE8MihIjfjjOgXVz+jui+LTc05tnHQpzTN13aWjl+lf59lMk+Zu3yei
	 +Pl8yn/I/gVNVP0WpgP8+M86nx1eFBwxnOecS2K1gpci8A3v4MmxE3/VHZpTaO9WiDO2p
	 ALMt2xoO6I86+ovbtijna1Ro2blg7luEieblo7DgNoh0ORRn4Y+DUnaHgDF6Zruiz5HBK
	 Lo/GCwRbGyMyiax4ZHQQU7Yk01gyXJnrINrMKVcvP279ngd1mfnRYq676eeZ+9SHvC4eH
	 31C61RZc6msjZMiWw8dE1r4QxeWkDGwxGW+UDYdTvguLMke0ptdqx7XMtb/h4HxZzZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56ADC1F01566;
	Wed, 16 Dec 2026 16:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437381;
	bh=d6/4WwQCyiVvbaA7PjVg+onGDb9CCSOnGvAHw5t+OD8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dPxchlV1du6k1emZVv0PWEPfVFUvXX2o9LW7Lh/4fBCd9P5Wro9wSp03hyEPkpKzx
	 ozdM/xXxQqUnNBJQjVQSZHUj2NsIPdKXQGxVt5EXtiWzDqEQhoqYK+7OBDUlo63E9M
	 OMQkZQ9pfCgqIFa/LZ8MTbmcMP0GESIcdUgV5pWkquwUJqP4iqZ8TrRRNASpISwj6Y
	 YGuuol+mhs62LcZ/iqncW2/jkq5i3AoQUhL7KFpZbiU293DWluxVJyISkQfm0JIIDo
	 QY6H8b8NhOzoBntojWyMRaFuuHg/kol/tREf2qtkoR/rGFCYVwq95CSZ90o/jytfwU
	 hPjms60a0AakA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF386547C3;
	Wed, 16 Dec 2026 16:09:40 +0000 (UTC)
From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay_via_B4_Relay?= <devnull+qaghan.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 19:09:12 +0300
Subject: [PATCH] platform/x86: acer-wmi: Add quirk for Predator PHN16-73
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
Message-Id: <20261216-phn16-73-quirks-v1-1-e48580262616@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRaipxFbHQGgxJ0UEk4u6Kz
 Uu+xfsvYAyEDGVyQcCDmGYfIdME3ND4HgW10aAyZaSSRiyDj1vkYt0pTCyslkVuOm2c1RBfS8C
 Ozq9Y1b95tyO67c3AfT+MvhQicwAAAA==
X-Change-ID: 20261216-phn16-73-quirks-b41736f46cb4
To: "Lee, Chun-Yi" <jlee@suse.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1311; i=qaghan@proton.me;
 h=from:subject:message-id;
 bh=QqS+P0jFrHiOrW2uUhy7Bno4iind+Ci4G+858PEsdw0=;
 b=owGbwMvMwCWm+1L2RKR8znbG02pJDNlK2zeplzp2JFy+4H3yosfmexLCnW4/wnuO7vLx2Lbue
 p+x267PHaUsDGJcDLJiiizWOZ9P9STN+tbNss8DZg4rE8gQBi5OAZiI9lyG//FRYVPiZwWGpKhk
 p7S6LXuc9cR46d4ZLazhoqz/c/qFtBj+SgrXy5jxbm3Y/5Jv8UPpBtubkppK4Z233nUcYr5iPE2
 RGQA=
X-Developer-Key: i=qaghan@proton.me; a=openpgp;
 fpr=3B6CF3CA8C629AF68B04BE482DE91DC8591F6CB7
X-Endpoint-Received: by B4 Relay for qaghan@proton.me/default with
 auth_id=1900
X-Original-From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Reply-To: qaghan@proton.me
Content-Transfer-Encoding: 8bit

From: Kutluk Kağan Türkay <qaghan@proton.me>

Add a DMI entry for the Acer Predator PHN16-73 to enable platform profiles,
hwmon sensors, and PWM fan control. Reuse quirk_acer_nitro_an515_58
since the model does not use the WMI turbo button/LED interface.

Tested on a PHN16-73 (BIOS V1.28) with platform profiles, fan/temp
readings, and manual/auto/turbo PWM control.

Signed-off-by: Kutluk Kağan Türkay <qaghan@proton.me>
---
 drivers/platform/x86/acer-wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 24dbd71fe..59badc0b3 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -808,6 +808,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_predator_ph16_72,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Predator PHN16-73",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PHN16-73"),
+		},
+		.driver_data = &quirk_acer_nitro_an515_58,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Predator PH18-71",

---
base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
change-id: 20261216-phn16-73-quirks-b41736f46cb4

Best regards,
--  
Kutluk Kağan Türkay <qaghan@proton.me>


