Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996782;
	b=oES8x1EKJvyabaG0072scw9uiBHHh618RdnV22Y4/P8gbz3BDS2/iOhbSh5odOqKSQmj
	 MHdGJP9eUt2NOE4bWlOOcNLt2bXU80tndQj/JhYWl12JH6n2USWyFv9AHua1bWBoKCVIn
	 68MZwocE/LZOsMBjhx+CNCDONNjCGRvp0KNPTIhSxdFZS0NZoVtGwIgnVAoC+KVIAINke
	 KeZtsndAP7+9SVCjAAQeaoXAvADsySIi3B0vKEkANdv9ZrrekbrA/m/k3tGmJFCjftosr
	 ZIxb11oe04U/D3T6ItqX6n4iz8RIMtq6ewZjzzziUmE8KySGOxY64oUQxozV3PWVI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZZGbw2mcjnOrAFJJFgoobjErIjgl6u/FdL4gctWuK+A=;
	b=ldn8Y6YTA+S87OsRoIgkhXQGk71ZUMlxgTLVP7UHkz46TzvaBNc9ZBulAoJnXRBZzTlZ
	 XYqfnxwF6CFnG626HhQTr5kE5qiXVbdUnGGFofEPI5BivL2BFMlhVosreJx3Q+DOBpLib
	 DjjKfuw8tSvoUSqwqj/aexgGUJwy4V0yPTjCp12QfOURDXDtEOsm3kI1tpvJqRO8l2Fbq
	 tOUmUPbeCB8zErR8KL5A8Gw2OX0rx7IcX8idvbHODwD41tJO0hOjWALOqWKZk4RB8FDxD
	 rRdUOJnChqcYjVY1Tf1gQmYrySthqlsqUL81kX5a7JzD7uhtcgFnA/CktQ74K+t6zrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFk48n6c;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3EC606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 13:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFk48n6c
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so753277f8f.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 05:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996781; x=1797601581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZGbw2mcjnOrAFJJFgoobjErIjgl6u/FdL4gctWuK+A=;
        b=IFk48n6cLK4QkIE0VM90N0SdISd5CFkuv1HMBYFqoxIeqVzfjar2LbSTbqvGLv7Xep
         Xxxl4dqa1XGv8/ZOI34LDOgaWlbDt0DeiLH6JN+cGws23SKTG8/Zk8t7EUDbrytrxVfX
         W8o17uyqh+6UpAUrjZ+slf9/2yU+S+hEHwRHO7AX9QNlld6XML1OLdsjauxNA4ud7ko4
         Aye0JY1aUjFKXVb4TkghDctSSAwklsEt08U8aJhqgF9nhhQ+pJ7xdk8izTAehgZCgPTb
         2VmaUZkSLcCTM0wHeeY2Mb0vLIxbdMPQJ9zBTay0suhmdm2uiNdTmA8DSVG8VfF9JGUl
         zgsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996781; x=1797601581;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZGbw2mcjnOrAFJJFgoobjErIjgl6u/FdL4gctWuK+A=;
        b=vIj1hYtH9fsZ2WJXA8RyW2TOz7xQmokHOJQO3uhEch8GE5TIZaF8M7TJbEP4e51jWT
         hlRlaVWpKnzIdTaEk04PtkHzUcxkkI3YXvKNGL/d8HwuYaPYJOJ1AfUBQVEwpiX8DAqe
         YUhaDBRsewH6TVGZyzSMjFGOdysEsgWuetynfXf7R9YdJn8L5zjaOn8jLW3Azy9t8W8+
         npkd++2WCtLCggO4dzHaO+s6J0Mwxku2C9voXH1lvVSTkxOG8ePZ7grsVd28d6fHMbFk
         LhvOOro3SnhklF6vOahPGPQEwymZp/xq0u9zDs6ypK+Wzsi5EPLRebu1ykoJn0TFmxIv
         J0aA==
X-Gm-Message-State: AB4q+uF4c/SS8vMN9GZcMEtav9vXEPfyffoRJREwpfClZHurSPa5jjCF
	gnpSgUpRBYF0omgS1HSyjUN1E9JGbAa29pcOzx1bVZ+PfXIbo109anyA5RYE2Tjr
X-Gm-Gg: AZFdTZcc2XY0kdiR15F8V96v6Rs3JW9LsKq5Dn8t3CFialwTUUX5JbrbJo+E1gFSakm
	Kky/loqMlFdgQOsInCwf3BvbcMjw6onAxG/weJN+AIR4PAjcNlteDljvxY3Z+0x9DcXW2DN7N/B
	EKeiw64NGgky8TMnb+ekoWc29D2xXANID3A4hPzwv1yXWuduU5TNmUOKwUXLDBlHlZU5rQR5vum
	9+M/XSXk70OcByrG4C1NArBDxrsCNt5d8T91J9cKSS70pVC83JFt9GEZIbrShYEBbjp2rv4i8QL
	S/+rUEgR/PXhmF3XfYmuDd8/k3AADWeiUUY8Naap/tcjhIdXShEhFhZQINX08UsLj+AKnpQttpF
	at+7bgwfPenC+ir7BmNRQpsFTTLyet1HFL/nGytGq6RAZgRyCii87f4TE5V2vqRPOuOtijZVNFi
	N3kmoOd7Quq3mYZrD+OPW4G7SWflfWeFdxCpEw7iU2hKM0FYvUFwtcFSuqBIzzvaHKF5WskdIHP
	lpIw++A5tbA2VtDZ98quXL+P3jov+WYE5mK9KFGS2GV+4wtFpFpeQCWM9BnzzP1NJShtNhr+bUm
	PqaMamgeSvJtxNulVjJJMnrdW/NtxIBrXlvN7WIyxdbexPjM1Vh0vS7nNMOaSY3y1iKXrl7tGcd
	y8nqb0a8Y
X-Received: by 2002:a05:6000:2087:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4e33dded08cmr4676970f8f.12.1796996780648;
        Fri, 11 Dec 2026 05:46:20 -0800 (PST)
Received: from Zbook.tail8cb26f.ts.net (195-192-77-110.dyn.cablelink.at. [195.192.77.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm5047775f8f.26.2026.12.11.05.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:46:20 -0800 (PST)
From: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
Subject: [PATCH v2 1/2] platform/x86: hp-wmi: Move legacy fan speed fallback into helper
Date: Fri, 11 Dec 2026 14:44:50 +0100
Message-ID: <20261211134554.12411-2-kayiscihasan@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211134554.12411-1-kayiscihasan@gmail.com>
References: <20261211134554.12411-1-kayiscihasan@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hwmon fan read and visibility paths choose between the board
specific get_fan_speed() callback and the legacy HPWMI_FAN_SPEED_GET_QUERY
based on hp_wmi_fan_control_supported(). That helper currently only
checks that the callback exists, so the choice is the same as checking
for the callback directly.

Move the fallback into hp_wmi_get_active_fan_speed() and call it from
both places. The other callers only run when
hp_wmi_fan_control_supported() is true, so they keep getting the
callback.

This prepares for boards that provide get_fan_speed() but don't support
manual fan control.

No functional change intended.

Signed-off-by: Hasan-Hüseyin Kayisci <kayiscihasan@gmail.com>
---
Changes in v2:
- New patch, split out of the fan readout patch as requested.
  Instead of adding a parallel hp_wmi_read_fan_speed() wrapper, move
  the fallback into the existing hp_wmi_get_active_fan_speed().

This patch was written with the help of an AI coding assistant (Claude
Opus 5.5, via Claude Code), which drafted the code and changelog. I
reviewed it and tested it on hardware.

 drivers/platform/x86/hp/hp-wmi.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..0e5078d4d 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2296,10 +2296,10 @@ static int hp_wmi_get_active_fan_speed(int fan)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
 
-	if (!params || !params->get_fan_speed)
-		return -EOPNOTSUPP;
+	if (params && params->get_fan_speed)
+		return params->get_fan_speed(fan);
 
-	return params->get_fan_speed(fan);
+	return hp_wmi_get_fan_speed(fan);
 }
 
 static int victus_s_gpu_thermal_profile_get(bool *ctgp_enable,
@@ -2974,13 +2974,8 @@ static umode_t hp_wmi_hwmon_is_visible(const void *data,
 	case hwmon_fan:
 		if (priv->fan_count <= 0)
 			return 0;
-		if (hp_wmi_fan_control_supported()) {
-			if (hp_wmi_get_active_fan_speed(channel) >= 0)
-				return 0444;
-		} else {
-			if (hp_wmi_get_fan_speed(channel) >= 0)
-				return 0444;
-		}
+		if (hp_wmi_get_active_fan_speed(channel) >= 0)
+			return 0444;
 		break;
 	default:
 		return 0;
@@ -2999,10 +2994,7 @@ static int hp_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	priv = dev_get_drvdata(dev);
 	switch (type) {
 	case hwmon_fan:
-		if (hp_wmi_fan_control_supported())
-			ret = hp_wmi_get_active_fan_speed(channel);
-		else
-			ret = hp_wmi_get_fan_speed(channel);
+		ret = hp_wmi_get_active_fan_speed(channel);
 		if (ret < 0)
 			return ret;
 		*val = ret;
-- 
2.56.1

