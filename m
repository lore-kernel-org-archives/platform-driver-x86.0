Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238755;
	b=LkS/cIX000l33/XWJlK+IC2M9l0ZEREbNuo77hUwg0/SOtXeIrZXmrSZTe73QxTRqjjL
	 bV3K9VfQsVW6wW+/Z0NwcNkDbsPUrIHCaICVblE1gCzTEOrv/Z9iN/qEPj6pCm2S+rxFE
	 ZPF6kiVD0tsjA6aHGE8ySfp0dSvm9bu8rrwzUkhLVoIylY243SuT8F4wmPl9Ka1n0jvZY
	 Z7aNpWWBMWn/IGnRY6XZ5oAccjyIhjA/MPtxArjopHn0lao3t6hilSvhgI9GLMBlN3IIZ
	 DBZUWJIOx5PRRv0wO/AkqqZGKN4ik9a2ZJDHhGvd4c9/6+/gtTTgYd7f2gzZlrthhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1jAhNRr1GEkPzL+EQrRHbrBOwukmOl5P1TEA8u07jWc=;
	b=I2ffZKBWaJhwZTJn/xWeqYPBnvkIipgQUBk4do8OgtYjVOMt55N75bhKvKHMKYSeV6HM
	 a+4cpJ8xmAosdWfIJrzzdfK63o3b9aDxDJZ5j5pCPPqhZKlcVzr5Pgk1K6GqcANXwRF6K
	 x9aFBWdwTDDLMqnpfeC3ry7dNtgSkV3zqeRLlr0lAEJ04WeZEcV0a9VDctHahIMo4TH8G
	 FZfn+RIK8m1ewJUsCqH5FwXPDwm+L831InNmQgxft5iPdZQbhpiAiXPKGXOX1g8KOvuag
	 r9ljFNZZ7D0rNZHU9Hzr//QlsSWrl+IIYUMKMizLqTkX+yc/lTRoocK3/DGMylh0OSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbNAahw8;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D72606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 22:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbNAahw8
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so3647060c88.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 14:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238754; x=1798843554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jAhNRr1GEkPzL+EQrRHbrBOwukmOl5P1TEA8u07jWc=;
        b=NbNAahw8DTMA13doG5MZb1ayFhyT8Hgdu7eeiGojFHa+53Z+/lZtIVl9eMPrNnuVin
         md6A74N38OvXVsEB3PPHrInjnJNG+fO7B9vLa0V5jpV1be2W20jYgIpsuUb9tFCsphu2
         o8VhYV9BxU7ouK/eVW3cl3Ris+SpkJqJciiZgZO5Iv28F0zunCktLX4YHORhku70BsM9
         xfGLwhQTWrTOZIhlTfYT85IDQbU0GpCvbGBX5YRVoV3JvHudxOwx1iRW+GURcigA5TUD
         o7IlIezXykJb839VhIibLyfsA9vhyhadIgWK4vnwWIFgJIaEEAFcJVhEZSBBY00pjI0Z
         XhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238754; x=1798843554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jAhNRr1GEkPzL+EQrRHbrBOwukmOl5P1TEA8u07jWc=;
        b=rdl9GXC5BOsY5IJ46FzOdIhhNPe7j3ub26w5iu/0mWvPC7dQlnb1HYjIgXLCMCWfhU
         t0J4Lp+ySruSPAYIGQUNVAKzSU5vv7jl9sKGbkI/xl4YbVS4s0x92o0b2HzAMvshH7Fk
         OvWwuaSZNXmxNOY9C2HA6vSYIwglpRgZVcO6xojyHqmPaPmgZPuYjxV/Px464hLyIupa
         MZOkDTctZIYmg3rfexcmAskYTtu4iyAm1ueys94wCcAZlbNW9xLtaa2b78/nBT89u1nL
         TzvIqA4P0Cwwd2Ve/PdTUK3aGq3k9Z6l53LykzN4yGYfmjbpdh/J7Fm3FcHwHrcqjHvw
         AJtg==
X-Gm-Message-State: AB4q+uFdrwAQS+OIGS8wCvhjquGWxQBYVgtpYVqRXdw/IfW7cyt1rmCp
	tvBtMCEOpS3Kf/cHPRoX6Mx5NkFNyhOa+0QlYKumnwmpjfoSkxnAkWp8Cq4pm7Xa
X-Gm-Gg: AZFdTZdWsJpiQEpSRrkjI/D2fb0U7JEaZUrzJ3mELtHOX0jMYDdLT8m6BfMK0x5JkCQ
	B62mFBUMEchJlbIiCH6fIA/e3yDOu/FUai+iLwWWF1eAjxCh0l+4XgJRO/Y/5WI4/0LrC5M4gVx
	tWBxBTtosy0dUnDraK2mMeZ1rA2URhEp1BFh9ee9nuMw3FFEELYERLomLiX8W2bxwFHZijFHgXk
	rD93tzEHVNmjvHKoDHPEiaDPxU2zP+IN5tNVT+v+11zPnnPGSXqEO5YQbX7oZyMDXVtwHU4ckmF
	D+CpwLU3YjQN6koVCMX6cZCJ6nKE9JwurYKcSzYDX6H2Pdguw8gbyA029FkSvGZuJeZE29MfjZX
	SoSNReSWmsqCG0Utis4l9lV4nH9AJG0FIaZ2LstVJo8KA54ifDMzCgjlAmP63QkbfzHludIqVY/
	n9oW7TiXBe+fJ+C/d+fDWd20sNRhpLTweShRxsfzEa4jPGy61tLLGQfZcjJTgmc0OY4uFnKLi+w
	2tF67H0oE0pfcqKwWHRdjTor9aB3hXeIAPcZSvTAUbFXKH24YmccG5AU9AHU83TjzWixfkepoG6
	80n+BGaHmmPS8xRpHxNa1D806jO706VLFdtww7mMsuasLyxIPPINV0Hgk1aL88QVcsn8oF8M/uW
	Itp6x
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr19103313eec.11.1798238754229;
        Fri, 25 Dec 2026 14:45:54 -0800 (PST)
Received: from rapidnitro.tail3d07d.ts.net ([177.53.185.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm28233630eec.23.2026.12.25.14.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:45:53 -0800 (PST)
From: Gabriel Braz <gabrielbraz827@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	jlee@suse.com
Cc: W_Armin@gmx.de,
	justinyvar@gmail.com,
	linux-kernel@vger.kernel.org,
	Gabriel Braz <gabrielbraz827@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi: Fix performance profile on Nitro ANV15-51
Date: Fri, 25 Dec 2026 19:45:42 -0300
Message-ID: <20261225224542.1452552-1-gabrielbraz827@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The firmware of the Acer Nitro ANV15-51 has no turbo thermal profile. The
driver still registers PLATFORM_PROFILE_PERFORMANCE, which it maps to
turbo, so selecting that profile always fails with -EIO.

When this happens, power-profiles-daemon also reverts the CPU energy
performance preference, so "powerprofilesctl set performance" has no
effect at all. It worked before commit 9319f8ff8394 ("platform/x86:
acer-wmi: Add support for Acer Nitro ANV15-51"), because no platform
profile was registered for this model and only the CPU was managed.

Add a no_turbo_profile quirk for models without turbo. With it,
PLATFORM_PROFILE_PERFORMANCE selects the performance thermal profile, the
most performant one that the firmware accepts, and
PLATFORM_PROFILE_BALANCED_PERFORMANCE, which used to select it, is no
longer registered. Use the same limit for the mode key in toggle mode,
which would otherwise try to select turbo as well.

Only hiding PLATFORM_PROFILE_PERFORMANCE would also avoid the error, but
power-profiles-daemon ignores platform profiles that do not offer
"performance", so it would no longer change the thermal profile.

The mapping of all other models is unchanged.

Fixes: 9319f8ff8394 ("platform/x86: acer-wmi: Add support for Acer Nitro ANV15-51")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Gabriel Braz <gabrielbraz827@gmail.com>
---
Tested on an Acer Nitro ANV15-51 (board Sportage_RTH, BIOS V1.60
04/08/2026), on AC power and on battery, with the patched module loaded
on linux-cachyos 7.4.0-2. Its acer-wmi.c is identical to the one in v7.4.

Before:
  choices: low-power quiet balanced balanced-performance performance
  "powerprofilesctl set performance" fails with an I/O error

After:
  choices: low-power quiet balanced performance
  power-saver, balanced and performance can all be selected with
  powerprofilesctl, and the platform profile and the CPU energy
  performance preference follow. The fans run faster in performance
  than in balanced under the same load.

Not tested: the mode key and other ANV15-51 variants. The version for
current mainline is only compile tested. I did not read the supported
profiles bitmap on this machine; 0x53 (no turbo) was reported for the
same model and BIOS version in https://lkml.iu.edu/2607.3/11762.html

"balanced-performance" disappears from the choices on this model. If you
prefer to only hide "performance" instead, I can send a v2.

The problem was analyzed, and the patch and this text were written, with
the help of an AI assistant (see the Assisted-by tag). The tests were run
on my own laptop.

 drivers/platform/x86/acer-wmi.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 59badc0..217e310 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -405,6 +405,7 @@ struct quirk_entry {
 	u8 gpu_fans;
 	bool hwmon;
 	bool platform_profile;
+	bool no_turbo_profile;
 	bool pwm;
 	bool commun_bluetooth;
 };
@@ -490,6 +491,7 @@ static struct quirk_entry quirk_acer_nitro_anv15_51 = {
 	.gpu_fans = 1,
 	.hwmon = true,
 	.platform_profile = true,
+	.no_turbo_profile = true,
 	.pwm = true,
 };
 
@@ -2210,6 +2212,15 @@ static int acer_toggle_turbo(void)
 	return turbo_led_state;
 }
 
+/* The most performant thermal profile accepted by the firmware */
+static u8 acer_predator_v4_max_thermal_profile(void)
+{
+	if (quirks->no_turbo_profile)
+		return ACER_PREDATOR_V4_THERMAL_PROFILE_PERFORMANCE;
+
+	return ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO;
+}
+
 static int
 acer_predator_v4_platform_profile_get(struct device *dev,
 				      enum platform_profile_option *profile)
@@ -2221,6 +2232,11 @@ acer_predator_v4_platform_profile_get(struct device *dev,
 	if (err)
 		return err;
 
+	if (tp == acer_predator_v4_max_thermal_profile()) {
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		return 0;
+	}
+
 	switch (tp) {
 	case ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO:
 		*profile = PLATFORM_PROFILE_PERFORMANCE;
@@ -2252,7 +2268,7 @@ acer_predator_v4_platform_profile_set(struct device *dev,
 
 	switch (profile) {
 	case PLATFORM_PROFILE_PERFORMANCE:
-		tp = ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO;
+		tp = acer_predator_v4_max_thermal_profile();
 		break;
 	case PLATFORM_PROFILE_BALANCED_PERFORMANCE:
 		tp = ACER_PREDATOR_V4_THERMAL_PROFILE_PERFORMANCE;
@@ -2274,7 +2290,7 @@ acer_predator_v4_platform_profile_set(struct device *dev,
 	if (err)
 		return err;
 
-	if (tp != ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO)
+	if (tp != acer_predator_v4_max_thermal_profile())
 		last_non_turbo_profile = tp;
 
 	return 0;
@@ -2284,7 +2300,9 @@ static int
 acer_predator_v4_platform_profile_probe(void *drvdata, unsigned long *choices)
 {
 	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
-	set_bit(PLATFORM_PROFILE_BALANCED_PERFORMANCE, choices);
+	/* Without turbo, the performance thermal profile takes its place */
+	if (!quirks->no_turbo_profile)
+		set_bit(PLATFORM_PROFILE_BALANCED_PERFORMANCE, choices);
 	set_bit(PLATFORM_PROFILE_BALANCED, choices);
 	set_bit(PLATFORM_PROFILE_QUIET, choices);
 	set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
@@ -2330,10 +2348,10 @@ static int acer_thermal_profile_change(void)
 			if (err)
 				return err;
 
-			if (current_tp == ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO)
+			if (current_tp == acer_predator_v4_max_thermal_profile())
 				tp = last_non_turbo_profile;
 			else
-				tp = ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO;
+				tp = acer_predator_v4_max_thermal_profile();
 
 			err = WMID_gaming_set_misc_setting(
 				ACER_WMID_MISC_SETTING_PLATFORM_PROFILE, tp);
@@ -2341,7 +2359,7 @@ static int acer_thermal_profile_change(void)
 				return err;
 
 			/* Store last profile for toggle */
-			if (current_tp != ACER_PREDATOR_V4_THERMAL_PROFILE_TURBO)
+			if (current_tp != acer_predator_v4_max_thermal_profile())
 				last_non_turbo_profile = current_tp;
 
 			platform_profile_notify(platform_profile_device);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0
