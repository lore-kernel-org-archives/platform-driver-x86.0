Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880049;
	b=rv3RRJSRhCZqTBnQ7BSTEtwLQ9jvKtg923GmQ4lsgmqXf39GtheIgbyt52zEHMkKwr48
	 Q8EMN1ICy5bNwJ+a3e46fkDkUIxjsRwo3gysMVme6T0MVyzjACsh+8cNR1YRTdz6BUa3L
	 o4k/7GP+A4hLxtxihIu+acIehFepVBHDhKr7+n8kirs5yh/kgMNBdxQlBCKvVCsCvy5p1
	 7DJ7fKnIY+ik4OvyTOJaQ1HvaA2Cj5ahsxroL6UxAdLlY8njD2opYu3lI9vbAEVJODJHj
	 7B9/OLVLBUF3PwAmKSw/R3RJ9dBaSfpqbhhuG66PM+ZE5/gzdbORqVcNQqg8nAywhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
	b=4x1eBQ7zBZJ9047plRj6x75CwALgl09VJhUS2WH7VbA5A+hVyOvYrRGrKudSfBr2eXx1
	 Z0zODCvgYcjjvSvlH1fRKz/MnpeUpdkZ7ZSiSLKyl4Y5UjXQPxbUZ12vBxC9BTlNa6Nck
	 7Zw4YKsKEQArAWGHw1x2hHg/755+b3hxRxOZqTnLV2v0dntfGnWYKi5NKn+ReAlkzWZJN
	 DX61Qfq5KV2Jpuujv3PecL7sjkLDbvtGU5B+d3hinPgZiyvWq2lp1BWy3J7/3bfasl5iY
	 LoYnOoXxYh1lqOSio0Pfw1goyXdVgDwlcA3brTnJuj0zYcGApyVlSrde0jFqSTMJgbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qUx/Y5mp";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9FA606A32D
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 05:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUx/Y5mp
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so2537821eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 21:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880048; x=1797484848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
        b=qUx/Y5mpggkuvE8oozr5MDrzPSKOtFRggL2kc6e6N2FhIxsLOzBHaNUGHWGJTmjEv/
         LbxJuFAFpFXXxv3BXPtQaUCet1O0Lj1GIUymb8PhQ7xcIYnfCWBYXHgtmsSytaKArKnE
         8J+5JBHcBBFzpqt42cSJeVhwn3APUABTThx4Bru7REC2lwGFEbatZ/NGBs0RcewLoFk3
         tql5HXrJobMLja+Ze+OjQZ1vtM1YgAkBkhwsPJqruuRowSw0tPIPVX1oH0BqowCkeXss
         kLu9hjTM7USW5bV3BUgwSnZt5L0wEH9WOwZ4K0agZMl16kC7L7Rp6Y0i6NA41Tez/0Zr
         AQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880048; x=1797484848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
        b=JFUrQnRVZGJOtluF+Qz1IJDjVdMYcatHI0nTzkW8ialOOXuNPWVZZgF9CeyinZMUZa
         hanVM6UzfBCyWmg4B70937dgiTaYT34KHfiZ3KbFVCaxIOpEXbhjT8OpbWMNRESS7AJ6
         rYQNZm5cMVvcGrfSZ1R5glUecjsp08W4mfX9B/ckq+TH0sLhanwl0phbj+A+Gg0jSeKb
         Epht7afwmgD47cXaau88TaG3ch6G83wFrpXUsj406xXFdxD1x3qIWVO5E32jPASv/+LA
         2Rv7vLUUnB4azBGchax7HIv2Edq6u8LphFOxx+0L6+FVUyRNvG8FHYM3ezopU3faiXTn
         N5Bw==
X-Gm-Message-State: AB4q+uEG0Xz8guUDHtpVm8Mwndrui0+KY12RSRfRxtWf+/IAPbyIM0XL
	SfmY2Rr9lGpu6RgdV2cDRCo48z0T2hY2T3JDBLpiCkwLa43gla9pJeb0
X-Gm-Gg: AZFdTZfyN0+/LJZiHl/GFNxJ9wAaGPdxd/9GIaqu6JkJbAkRd1ogDqm9I0LCoijpDdV
	qGvIm6+hm2v2XjtnYgduMFj9MevbZZIsIAoqHix3fOZcu5FDHBOlRthb7ywuIfDQQ2hxPhyfcvE
	R0QNIcJi3veW7bCKXtECKTV2n93Pl0uRLILHMl88DIjkmqDv/9KLm2rnRg8CIp6JVekXTdgwknM
	qNQ0cbVZCHa/6NMBQYsgX9qC6YNVrpRRhj9KtzEmYuWN9rz2R1QQOBeZXJtXDpQApLutHabvyi7
	SCvur9HBQIbFfk0QPMTIKgEWi0ZGOns+ZJbgrLaHPlWnin+FzVEFCMlGks0o6LQqXQUmTUKASv0
	P7a8Aoo8jesn2F2NnYw6lqyg/Und06ymtuI4K6FzmrvSS0zwlzUewnB5zu+7TRRdkr32SA1jp8l
	e7VYu3HHQcmiiCxBEIy686o7Dh1baZGIigF62a/+5PQ5RKM0qEMDI9Ez9i8kgdIzOnwWvIC7D4g
	rGplRPCIGkoQXJ3sPkqGY6fiFmsa2X+qBcSBTXJOaH0BKmwtfgwDV1KMNqEQNN6TCurvZthDKOG
	DjYnvwHoM+vmrTbOlR+aAvH0MD+VJVxbXwinGXs34AZg9ATEASKOuHrpdYLVaUw0537qbFxjpX1
	IMg==
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr6396902eec.23.1796880048031;
        Wed, 09 Dec 2026 21:20:48 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:47 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 3/4] platform/x86: hp-wmi: Add periodic thermal profile keepalive
Date: Thu, 10 Dec 2026 10:49:42 +0530
Message-ID: <20261210051943.20472-4-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210051943.20472-1-meghrana2007@gmail.com>
References: <20261210051943.20472-1-meghrana2007@gmail.com>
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

Some HP Victus S / OMEN v1 boards, such as board 8D2F (BIOS F.13, EC
75.54), arm a 120-second EC countdown timer (EC 0x63) whenever
HPWMI_FAN_COUNT_GET_QUERY (0x10) is invoked by
platform_profile_victus_s_set_ec(). Once the timer expires, the EC
silently resets EC0.HPCM (0x95) from 0x31 to 0x00 and clears EC 0x62
to 0x00 while sysfs still reports performance, causing subsequent
platform_profile_victus_s_get_ec() calls on power-source events or
driver reload to fail with -EINVAL because GPU thermal flags remain in
performance state.

Add a generic profile_keepalive flag to struct hp_wmi_board_params and
schedule a 90-second delayed work item using KEEP_ALIVE_DELAY_SECS to
re-apply non-balanced profiles via platform_profile_victus_s_set_ec()
and on resume.

The firmware analysis and this change were prepared with assistance from
an AI coding assistant, and tested on affected hardware by the author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index be5d13169..ad972556d 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -165,6 +165,11 @@ struct hp_wmi_board_params {
 	 * limits must not be refreshed on AC/battery transitions.
 	 */
 	bool no_power_limit_reset;
+	/*
+	 * Set when EC firmware reverts non-balanced thermal profiles after its
+	 * countdown expires, requiring periodic profile re-application.
+	 */
+	bool profile_keepalive;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -2517,6 +2522,39 @@ static int platform_profile_victus_s_set_ec(enum platform_profile_option profile
 	return 0;
 }
 
+static struct delayed_work profile_keep_alive_dwork;
+
+static void hp_wmi_profile_keep_alive_handler(struct work_struct *work)
+{
+	int err;
+
+	guard(mutex)(&active_platform_profile_lock);
+
+	if (!active_board_params || !active_board_params->profile_keepalive ||
+	    active_platform_profile == PLATFORM_PROFILE_BALANCED)
+		return;
+
+	err = platform_profile_victus_s_set_ec(active_platform_profile);
+	if (err < 0)
+		pr_warn_ratelimited("Failed to refresh platform profile: %d\n",
+				    err);
+
+	mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
+			 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
+}
+
+static void hp_wmi_update_profile_keep_alive(enum platform_profile_option profile)
+{
+	if (!active_board_params || !active_board_params->profile_keepalive)
+		return;
+
+	if (profile != PLATFORM_PROFILE_BALANCED)
+		mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
+				 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
+	else
+		cancel_delayed_work(&profile_keep_alive_dwork);
+}
+
 static int platform_profile_victus_s_set(struct device *dev,
 					 enum platform_profile_option profile)
 {
@@ -2529,6 +2567,7 @@ static int platform_profile_victus_s_set(struct device *dev,
 		return err;
 
 	active_platform_profile = profile;
+	hp_wmi_update_profile_keep_alive(profile);
 
 	return 0;
 }
@@ -2796,6 +2835,14 @@ static int thermal_profile_setup(struct platform_device *device)
 		if (err < 0)
 			return err;
 
+		if (active_board_params && active_board_params->profile_keepalive) {
+			err = devm_delayed_work_autocancel(&device->dev,
+							   &profile_keep_alive_dwork,
+							   hp_wmi_profile_keep_alive_handler);
+			if (err)
+				return err;
+		}
+
 		ops = &platform_profile_victus_s_ops;
 	} else {
 		tp = thermal_profile_get();
@@ -2819,6 +2866,8 @@ static int thermal_profile_setup(struct platform_device *device)
 	if (IS_ERR(platform_profile_device))
 		return PTR_ERR(platform_profile_device);
 
+	hp_wmi_update_profile_keep_alive(active_platform_profile);
+
 	pr_info("Registered as platform profile handler\n");
 
 	return 0;
@@ -2917,6 +2966,10 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	if (!IS_ERR_OR_NULL(platform_profile_device) && active_board_params &&
+	    active_board_params->profile_keepalive)
+		mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork, 0);
+
 	return 0;
 }
 
-- 
2.56.1

