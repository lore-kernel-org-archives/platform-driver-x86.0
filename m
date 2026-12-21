Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872523;
	b=BVc+d2AjgYpFDt+175366efHWAVStTwbYl3oaU9S4Zb1q7u2E9c/2+WkEAod00umZn53
	 nngW/OgT+qzClXHqrHp2IvMkG2lXz8AGGAmo7FKjINFYB8hvetiAwtzrxkrPQlb/MZoRM
	 +/uCYG+1fYY9975WPdTwWf24zfCrBhZyYy/jFUHPgzYYvXmWByd6hUMW92hue1n1H6oNp
	 wTwuYHUK8ykDIhNIyPHlm+kYicYOas7Ca6CRqLHtpf9SOgk2qmBEzZGUHIaq4LFADHnwF
	 hQh+Ro8eza8OaS4SnVt6WiXtL7svj5L++ZviDnqVVmM20VRneT14/E/7iqknifd89oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872523;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vc3ZuBzMVrD8fM41tDK+v/AyR25pFbilcVD2Puh2IPA=;
	b=Ip6LjvIFA+1Nvv64fNzUGzNuR2xJ7kYH5hqzGjoJO3FJJq15AD79AA/XyjQOx7mQ0e2B
	 ++URB+uhYhSv5uEySnUVrpzo+WczkxeJwIVD4xLFbXB13Tf/xKioqdjR4y/4IwTowfpVT
	 dRb4TMl02d1xm2dYinrfHTuZiqjouPHzdvHJbGc9S4W6J9W7bfjCbwlKrvSbIHKf2vsOK
	 BOYBv9WVhB0aXmQQIjg7V8lLgdKI9RoUUE3fyrWz5rhalC+XRxX/ghpcvO0ffaXw2t7xd
	 PI+p7YgTT7KvcyWe1rxvfUh4sH+D+NUVnX640FkQVlZoiJkCcLh2VtP97KaP7GXc0Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7TpPPPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F7B606A31A;
	Mon, 21 Dec 2026 17:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7TpPPPI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797872522;
	b=Md+xa6Qlp/hUvvfiaIU7FK3bt+k+VNz3IOniwZ+LhxocSClnc3OcsMfP2b5HVeTDgwDE
	 aRLaQ7PDKwG5ZE911leLE4xaHq8JOy6j4CX8nzZrx0dbPMvsyr6+3mCT/WFHelz3FCWgm
	 37qEOWlbGboxtWywCPIgDOfiTTWHO3q1XD495CE2VeJEtO4MtDbxmxtgARFVbGli60k0R
	 O4peGm3wupVKvm85EDkn5D2lxvC8jhIbFUg2yx2lIW6GZMxx/f4u+VE7OoFYSibZavi/L
	 qK52lXy/d0CYutuP/Q0B+S77TSMoAOqugb6ROMeCECxBWo76n60oQ0ee8z2bD+E7Wvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872522;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vc3ZuBzMVrD8fM41tDK+v/AyR25pFbilcVD2Puh2IPA=;
	b=xyhqa/ZCz3V2Pd58ruuCuIbV4EYG5LyAcr11o5Prl8DOVb9Z16cWXkmkyLx9bj3y7iK2
	 bobXhkjQ68OkdbmcevW/biK8va0GQggTQytoRlXBFg0wF/rDBzDetFyJZ0QKd+6LLDzoJ
	 L74dDKMVaO7bX9DNHo2xB+7f5HLvocdRswYnPQRiqj2AVvkY1KqEaFcN8NA/tUw+tfpd0
	 Hb/Olxpt5sbbVAPqWhJ50l8id1+oa6tIjbfVte5X1QM8oAiUemLeX7xTJJt4lCS2bgFfH
	 iALiJrZEYsf2XMm51XL61W6QDIulXswe8WMMIbkdJaNvt4vxAWBW548DR1OQBkJHvzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DCA31F000D9;
	Mon, 21 Dec 2026 17:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872522;
	bh=Vc3ZuBzMVrD8fM41tDK+v/AyR25pFbilcVD2Puh2IPA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f7TpPPPIMakjMwWiD7PR93oER8vWsoEpYpGnJBHVfEZH9FUMY3jFU3vLHbCiAtQbM
	 MCiahhy8kA5WGa/8jgO5QlrUKxnKLfpQ9ipejN5+jPZOIn1NPMCvk+R6yRcrpGJbMH
	 dD9TIOvO4os91Is4Spf1ri+QH+X8cbgv9hRaS1AAWnCiLoMfuWWdOUkFh/OatWyotm
	 ZH/fF5WjZtwlK/qpr5ktmG5dtgGLME7dNTgFqo/6ikhwzD4JAyCjgoaAKfS9TDk6Ex
	 2++dbzJ3Ea38Ywj77L/VG7YTC5z00SuI75W9bG7kpry2u+2eDXZ2hsoeAL8aIvSI4v
	 KfxnJsh+SWHGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C25315638A;
	Mon, 21 Dec 2026 17:02:01 +0000 (UTC)
From: Efe Can Kara via B4 Relay <devnull+kr.efecan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 20:01:47 +0300
Subject: [PATCH] platform/x86: acer-wmi: Add quirk for Nitro AN515-45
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
Message-Id: <20261221-an515-45-quirk-v1-1-cdf08f119d03@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf52BJDVCchVxEXVah0KqCUpBv
 Huh7wDvQpOq0pDoQpVTm34KEjlDmNdcXsK6IBG89b3z3nEuwQXuAu+H1jfHR+zmSaKdlgxD2Ko
 89fsPh/G+f5Gs9zBgAAAA
X-Change-ID: 20261221-an515-45-quirk-9394cbe90bda
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Chun-Yi Lee <jlee@suse.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Efe Can Kara <kr.efecan@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797872521; l=1835;
 i=kr.efecan@gmail.com; s=20261221; h=from:subject:message-id;
 bh=FyyCu5Vcc6wKbHRB5/uAn+EDf3Qw+RnDbcGulPMMH0g=;
 b=8vJEYuy9/iDoMjdTYE2GM64q74OJRlPpVZdHn6256b1E1zN57XjXZnyDtexQO1OYx8+HfiQJ8
 271Eu500CeiBb3ugjOOEnHvLysyWXoeQLzl4VV6lurinagRDKSxamTk
X-Developer-Key: i=kr.efecan@gmail.com; a=ed25519;
 pk=Wl2762+Joj+qQ6GngOZLSvr+Xe/7I4VIgpqEf3gKJoA=
X-Endpoint-Received: by B4 Relay for kr.efecan@gmail.com/20261221 with
 auth_id=1949
X-Original-From: Efe Can Kara <kr.efecan@gmail.com>
Reply-To: kr.efecan@gmail.com
Content-Transfer-Encoding: 7bit

From: Efe Can Kara <kr.efecan@gmail.com>

Add a DMI quirk for the Acer Nitro AN515-45 (Scala_CAS) to enable hwmon
temperature and fan speed readings as well as PWM fan control.

Do not enable platform_profile because GetGamingMiscSetting queries for
supported profiles (0x0A) and platform profile (0x0B) return status 0x01
on BIOS V1.13, causing -EIO errors on profile reads. The model also does
not use the WMI turbo button/LED interface.

Tested on an Acer Nitro AN515-45 (BIOS V1.13) with CPU/GPU temperature
and fan RPM readings and auto, custom, and turbo PWM fan control on both
fans.

Signed-off-by: Efe Can Kara <kr.efecan@gmail.com>
---
 drivers/platform/x86/acer-wmi.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 59badc0b3..354767980 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -473,6 +473,11 @@ static struct quirk_entry quirk_acer_travelmate_2490 = {
 	.mailled = 1,
 };
 
+static struct quirk_entry quirk_acer_nitro_an515_45 = {
+	.hwmon = true,
+	.pwm = true,
+};
+
 static struct quirk_entry quirk_acer_nitro_an515_58 = {
 	.hwmon = true,
 	.platform_profile = true,
@@ -736,6 +741,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_nitro_an515_58,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Nitro AN515-45",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-45"),
+		},
+		.driver_data = &quirk_acer_nitro_an515_45,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Nitro AN515-58",

---
base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
change-id: 20261221-an515-45-quirk-9394cbe90bda

Best regards,
-- 
Efe Can Kara <kr.efecan@gmail.com>


