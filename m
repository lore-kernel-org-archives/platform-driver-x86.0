Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458251;
	b=4g2KnhsuP0eMJfd93npnzkKJBraO5KvyXqsGX/dmnazmUmTG8ZVxvSrhGtJzZwjruiAJ
	 LlFVU5bet2Lj/GmPVlRxDX6DWlPpAPm9RnBopIU+sS1vTIZpjbW2UWHD3VWCXiUqMpW3r
	 T8f3TlLY9w7/CiWZJ52DEwBMSbZrW0H8SlKrE4LnIIwJOcmFm3BmHuwk2GUiyNzKTZGqV
	 SKwL5s1D9CTJv0+nPTgu904426cHdFdio+JmhhO1q85DoC6y6Umbolu5PuBc6FKQddzTT
	 spUm36ojor8D5pQdAZ6KrJxwzAsPuRNj3RIZGEam6t8BIx0PyS/pwY7wMHZhH230G6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458251;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BDvvCvzTxOpccuphSor1oOzEG3FPJfNWOzUuwIBnN5I=;
	b=xVVaTGlnfit1mpB44CAuJMFVM34Qa9l8su6v/KKkrH+2e34dOwgNpTQD/lA6wn70R2gD
	 CK27szZ11m4sks5Wpgg9njQ8GgcSQb1JK+PS8mJb81yuoQoRmXN7/gXfQQhxK6o4NUet+
	 skT5Ds7+bn0w7brXGZIhkEv2sOd0EcCo2g7xJQyEXHI6s+KFbB6eyhS5uREvcL3QL62xe
	 77Mm3SvQntXJpJQdvqqNNHLsfO9BPnZXGErKYZXFgc62Eehw3ZA0//GCUBhPiuHzbizSt
	 00RWwxE/prgVUG/X0uGy4lxtH8u4H2EtYEDacROYSxQeFv39WuLe3Z6EZkivO86FyoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlpysimD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65A4606A335;
	Sat,  5 Dec 2026 08:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlpysimD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796458251;
	b=iW4PEMSwau8o3aF68/oPTsYutI3/d8UYmYV/XcDeXo/HzgeRK9NaJoHSf0OzIHWTXpoa
	 aLAUKWWvZOs+HwAhXffcfj1+FJ5U+3q+w0Yg4bt+iBSIwZcBjBnolUNdBOSaQHbi9uddJ
	 asCMpCfjGCWxzVwrXReJ2JvXJJVuzKbZg92lcf2xnSFNPd5OBtu5GdBKlMUywKoufqMey
	 afbhs3eeaW0mMf/CB3Fr+lzkDcDfUKqIPCZ50Wh+TmgVgJuVSbLJIo4mDUygQELBmIk1W
	 Y8H+MGSuCA5KzTzGYIvzoEteDtObQ4INsjslE/GQ9ecljRi6itVPffOY4pCbAMq5fRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796458251;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BDvvCvzTxOpccuphSor1oOzEG3FPJfNWOzUuwIBnN5I=;
	b=SDzVdKEI2/zKErkSBFnHoeJWXTmygxg5FrdrZoEt8ZsQWBX0Dx/b6mZntc5BFOWlpddg
	 qSBSDYnX5eTQgfdWEm2Ycst6V0KOy5rOuhSojJ1ByzpE6NW3d2CiRySYVx4xCiRLaKfBB
	 sudXrk7wHk4LeMMbpZH77MrWxM2QBLkdkkOzdLKbDSxAs5Vl6uNAfWqZC7fRImfkad/KP
	 v2N7RPY2XB1lGZCj+rbRyBe5Ej/P3p/ypsVSNN1R0ufKTFbu1iRwECfcmHgGBWJWS3eI2
	 4nY9QydZZh7zOnZRItlDaJOes15+M16KE0EEQm/PL8yIJWxG6iWJsFyegvljz+PayeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D173E1F0092B;
	Sat,  5 Dec 2026 08:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796458251;
	bh=BDvvCvzTxOpccuphSor1oOzEG3FPJfNWOzUuwIBnN5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XlpysimDShgtZ/gscJPM4J3Un2bcyZhxwCxXpBqnL1Et118QeUIZRXuMonVxf4iUR
	 EfxmufSsYKIyKlHZ7nwdy1TeRKXwO1U7XLGntJV/gnoXagN0QYr89ui5UKvdMva/TR
	 Vb3iF36g+rIQv5WTK1z/EvaEUUkZc3x09l9JCg2nL5m9C7i7LSUEtNnk/xsrb6Tfe3
	 MQ7sDKANBBKqf77ebHvDrlIn2VeA1V/CBanQck5Bigix2l9X7ZLdIWO2bpSfHHaxOn
	 /es3kfjRgsOARZZjNn/sIQUlYQXkWPGCdR4iJygEQ5Zn0nYXEt5TLuXPt7hVY0tz5f
	 qPOCBDJPM4F7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A6D250229;
	Sat,  5 Dec 2026 08:10:50 +0000 (UTC)
From: Farhan via B4 Relay <devnull+khan.10.0412.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 13:10:50 +0500
Subject: [PATCH 2/3] platform/x86: uniwill-laptop: Add support for the
 Eluktronics RP-15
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
Message-Id: <20261205-rp15-v1-2-ae8475100ed4@gmail.com>
References: <20261205-rp15-v1-0-ae8475100ed4@gmail.com>
In-Reply-To: <20261205-rp15-v1-0-ae8475100ed4@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Farhan <khan.10.0412@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796458248; l=2542;
 i=khan.10.0412@gmail.com; s=20261015; h=from:subject:message-id;
 bh=zimnm+Z54vWTw4N8h75H0ASjvInkShBJpfCjr35+YDE=;
 b=BmpG+Ac4b4TZPenRgzg7AcZPpSnaQSiTDqYW5X8hFhGhwDkXWwyUomcvbS60cPnqt9h7ku2GS
 PSKhAFnypOFDAQhjhAPaie81c21m764zvRHKlIMIX5LmW7SSHikNylx
X-Developer-Key: i=khan.10.0412@gmail.com; a=ed25519;
 pk=RYXGxEnc8JS0U9o2+L5ep74H0QzCy/meWJdVhjgwcQE=
X-Endpoint-Received: by B4 Relay for khan.10.0412@gmail.com/20261015 with
 auth_id=1749
X-Original-From: Farhan <khan.10.0412@gmail.com>
Reply-To: khan.10.0412@gmail.com
Content-Transfer-Encoding: 7bit

From: Farhan <khan.10.0412@gmail.com>

The Eluktronics RP-15 (Red Pill Gen 1, SKU RP-15 G1) is a Tongfang
barebone with an AMD Ryzen 7 4800H and an NVIDIA RTX 2060, similar to the
TUXEDO Polaris 15 Gen1 AMD. Its DMI board name is empty, so match on the
system vendor and product name instead.

The following features were tested on the device: Fn lock and the Super
key lock (including the WMI events), CPU and GPU temperatures and both
fan speeds (checked under load), and the RGB keyboard backlight with four
brightness levels.

The EC does not apply the brightness keys itself while the driver
controls it (see the previous patch), so set kbd_led_apply_level.

Battery charge modes and USB-C power priority are left out because they
could not be tested on this unit. NVIDIA cTGP control must not be
enabled: on this EC, the registers at 0x0743-0x0746 hold the manual fan
PWM levels used by the vendor software, not cTGP settings.

Assisted-by: LLM
Signed-off-by: Farhan <khan.10.0412@gmail.com>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 1f1d62c39..18190a8a8 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2903,6 +2903,19 @@ static struct uniwill_device_descriptor gkxmrxx_gkxnpxx_gkxnrxx_descriptor __ini
 	.kbd_led_max_brightness = 4,
 };
 
+static struct uniwill_device_descriptor eluktronics_rp15_descriptor __initdata = {
+	.features = UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_GPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
+	.kbd_led_single_color = false,
+	.kbd_led_max_brightness = 4,
+	.kbd_led_apply_level = true,
+};
+
 static struct uniwill_device_descriptor gmxmpxx_descriptor __initdata = {
 	.features = UNIWILL_FEATURE_FN_LOCK |
 		    UNIWILL_FEATURE_SUPER_KEY |
@@ -3243,6 +3256,14 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
 		},
 		.driver_data = &lapqc71a_lapqc71b_descriptor,
 	},
+	{
+		.ident = "Eluktronics RP-15",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Eluktronics Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "RP-15"),
+		},
+		.driver_data = &eluktronics_rp15_descriptor,
+	},
 	{
 		.ident = "Intel NUC x15",
 		.matches = {

-- 
2.53.0


