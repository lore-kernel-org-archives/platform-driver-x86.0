Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676701;
	b=AibhDwqWkb/ucAjDl5NY7FcV3i6q+VQPQ1duF6wwMGeGcGR2rluuHPfUrMkXy8W3oFFv
	 qEuSez+aXeY7SRMD48D9lkTydMO0kivDhIpjYdTJj4lvkhMPxSkb+cDnIvOvIWybpB6JE
	 3wpnKlAngY+H2Q/0UzB5oDEouAIMmSJvLXcKA97LJJoXjnkNpNVugXEL31spcfzUXquD5
	 7vjUSf3Pq5x212ci80Qg9KpNy37BQj5FDG3n7JDAgy1xTu+dZpXecEde+IEOczdkzr2JM
	 pZ5dzdc5PMaLI8KDUZwmNDeQ16iyFBVJ257/ktYSdjthvXt3+s7Y8qK23XsSkLub8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z51GwUmB8SpmAf6/Jh70VSQUnJJIcZGGHtG2THki28U=;
	b=T2PJnx4niq7SxinNvX/DUUA1xjpKfw/zsfqCsaqFrudT7scanKxyG3xmHueZ/hgZknjC
	 Cam433/Mp6TcB/eQjwzCtZOqfddlY/tZe7Hvs1btm3hAToPF7NGzLmpmQazstgmSe4Sm/
	 xWmRQdRgeOcjLEbr1aDPnQjWYrM3dTgzzwG/mEDVwXc5PodazY5Zpq6yNm86MXh67kyCR
	 a7wihu9rLMA4JeaESnHgB9qnIeSk5s0shdOH20wDtxERM+ghaG2Ist2hkF9ww+uQshSnb
	 Fw/QVnlYK1pJn8u0d3h/ZWD5gDvbpdzrvzcagxTDOC0tbw8bOYOcvOQ9Sem+ikq1kBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be0sGocG;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA8606A331
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 10:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BA8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be0sGocG
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so10634705ad.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 02:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676701; x=1798281501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z51GwUmB8SpmAf6/Jh70VSQUnJJIcZGGHtG2THki28U=;
        b=be0sGocGgi8tjHrlRgrj9axrMOZbsYPjPi5rFyDfvjl8ZY4x7Fary8swGvdZy93/s1
         Z3kj10eMKVjrX1z++BkWeNTuYEewyHXFZPdyabYzzT38rPp6qF+qshA7s9xd7/obF5G7
         bQLlAFNgQbyEfYRpGNBaMUfcf2cX0V/HpPYvee3omz2jd5CyaZh+IjnfBiRqtkDWXqXC
         fsapWStqYzT1Rq9gmg4nPuwHRgYwslV1R4urL9BtvSlYhoIDjT6R/S56GI+mN7O81tPh
         be1Ev114iOx7J+CCnKP2wprrdumLv0Ol6GWFRIznBW2jAt7MSLRuMFaKSQifYXwLLreL
         2Hng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676701; x=1798281501;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z51GwUmB8SpmAf6/Jh70VSQUnJJIcZGGHtG2THki28U=;
        b=PXLWVzZVjmT9NIuIraGw8MdzkqBmrsVMwc2P2AwKjpAj532yPryaEGl/sHA+Df9Hvr
         ScJCWzdfmCSmrzc75Dh8H8OWQp/+SCI51HRxp1pSeNHwoxNbPTkePOkJFfuW3Sj75V0y
         HUIkr/muyZIGSo/cl11IN8Y6yAIjqBamYCk6t0XtoQUf3MjGZdTw4UBo7AOEhO34ht1k
         UMg8iZCvB2rFBqFEBAGjaADEPoyBMjK/I/aeluOkEKarWSkvoZdG1CbUQq71XICPws0n
         kQhmZ4LxXCcrBRCb7a/8EX7dBONJnkqxb+gTNop+Nakz7OyoapE6zog/U2WBrfCjZaUA
         Zcbw==
X-Gm-Message-State: AB4q+uFDxEwy3xfW5MpO2Ui/y5fsgGYh3qPlZuG8MD8uBr/NX9bASCqn
	hz07pX5ENGSWFNRUfCXlQRSlJknQQl85cURs9oT7r22X8zxf84HHTsB8
X-Gm-Gg: AZFdTZf366SC5uKVjRwU7OYeRU0u37H2xbF/4K/LYJXtt4BAoPWZ02g3qt/LD1423Wp
	2cqm6fmZwNEH9AjGLdGswwc5uF4CymtZqSDwY3v4P5vHm8e6J2S0fEq9yx6GetGD5Ij7R+T0V+z
	PenLgTTUug/TJGuS/hOSajKIIxQ0CR1u+1VKdHv2BVTit76wf2CUgHkHSKSJ6gacY3A1TBVs6mD
	cOqMfG9QX8+PplTwEXsoY9zy+bK1aJ7JV/bTHEI1MxZG1DjivU2k+DwZYkhWOfXkpVat+9413OX
	x9X3hl/LePsqkvoFe2P9TrV7k9RQJHJNjgQuYM+l4KqXDbopnWMPrWPEhk4aKB//C9j9Zh3yDhN
	KnmHx1wh6RM3HUrov+iYhh2kN+ZsZJPQzx5aVNBC/QnRxCYDAZ3Ou9HhRuN8LVZWTyTgh0jy3C5
	VFEv7jfWHV9ydaWU0TIltPIgGvBlYCkh6sEOUqbbz9IBLwJcsi0WAQoLNJSFd0jW4AwP/fZ4X54
	U8Rja1Me5JRfxpMTZnbEhZuEietb+OkdBzqKAtcqEWBA/jja+v/JYxiObi8O0yWO3sG1GQlGNiT
	W5Mp3DkpUGnlXwUJiZXsKqIo6cf93Poaqxp+NOcbBxDscyayal0MMmtASHvUbgzOcY5AZg==
X-Received: by 2002:a17:90b:3c88:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9b69650d1mr948206a91.46.1797676700788;
        Sat, 19 Dec 2026 02:38:20 -0800 (PST)
Received: from kuangyufan-EndeavourOS ([123.244.168.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c6c96fd0sm182557a91.13.2026.12.19.02.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:38:20 -0800 (PST)
From: Yufan Kuang <kuangfan955@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Yufan Kuang <kuangfan955@gmail.com>
Subject: [RFC PATCH] platform/x86: hp-wmi: Support low-power profile on OmniBook 7 16-bh0xxx
Date: Sat, 19 Dec 2026 18:38:04 +0800
Message-ID: <20261219103804.79694-1-kuangfan955@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the HP OmniBook 7 Laptop 16-bh0xxx (board 8E60), the WMI 0x4C
handler leaves profile 0x02 (cool) and 0x03 (quiet) as no-ops while
0x04 is implemented. The ACPI tables do not name these values.

Currently hp-wmi advertises cool and quiet for this board. Since v6.18
the Intel SoC Power Slider registers low-power, balanced, and
performance, so intersecting the two leaves only balanced and
performance with no low-power option.

Add HP_THERMAL_PROFILE_LOW_POWER (0x04) and
low_power_thermal_profile_boards[] so board 8E60 advertises low-power
instead of cool and quiet.

Tested on HP OmniBook 7 Laptop 16-bh0xxx (board 8E60).

Assisted-by: LLM
Signed-off-by: Yufan Kuang <kuangfan955@gmail.com>
---
Hi Hans, Ilpo,

The open point in this RFC is naming: the ACPI tables do not name these
profile values, so mapping 0x04 to PLATFORM_PROFILE_LOW_POWER is my
choice. The patch uses capability-based names
(low_power_thermal_profile_boards[], is_low_power_thermal_profile()),
while existing tables follow product families (omen_*, victus_*).
Would you prefer this naming, a family-based name such as
omnibook_thermal_profile_boards[] / is_omnibook_thermal_profile(), or
handling this through hp_wmi_board_params? Let me know if you would map
0x04 to a different profile option as well.

Thanks,
Yufan

 drivers/platform/x86/hp/hp-wmi.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 0069af86800e..11241e3d786f 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -108,6 +108,7 @@ enum hp_thermal_profile {
 	HP_THERMAL_PROFILE_DEFAULT			= 0x01,
 	HP_THERMAL_PROFILE_COOL				= 0x02,
 	HP_THERMAL_PROFILE_QUIET			= 0x03,
+	HP_THERMAL_PROFILE_LOW_POWER			= 0x04,
 };
 
 
@@ -243,6 +244,15 @@ static const char * const victus_thermal_profile_boards[] = {
 	"8A26",
 };
 
+/*
+ * DMI board names of laptops whose WMI 0x4C implements profile 0x04 as
+ * low-power while the generic cool (0x02) and quiet (0x03) profiles are
+ * no-ops.
+ */
+static const char * const low_power_thermal_profile_boards[] = {
+	"8E60",
+};
+
 /* DMI board-specific feature data for Omen and Victus laptops. */
 static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	{
@@ -2148,6 +2158,9 @@ static int hp_wmi_platform_profile_get(struct device *dev,
 	case HP_THERMAL_PROFILE_QUIET:
 		*profile = PLATFORM_PROFILE_QUIET;
 		break;
+	case HP_THERMAL_PROFILE_LOW_POWER:
+		*profile = PLATFORM_PROFILE_LOW_POWER;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -2173,6 +2186,9 @@ static int hp_wmi_platform_profile_set(struct device *dev,
 	case PLATFORM_PROFILE_QUIET:
 		tp = HP_THERMAL_PROFILE_QUIET;
 		break;
+	case PLATFORM_PROFILE_LOW_POWER:
+		tp = HP_THERMAL_PROFILE_LOW_POWER;
+		break;
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -2196,6 +2212,18 @@ static bool is_victus_thermal_profile(void)
 			    board_name) >= 0;
 }
 
+static bool is_low_power_thermal_profile(void)
+{
+	const char *board_name = dmi_get_system_info(DMI_BOARD_NAME);
+
+	if (!board_name)
+		return false;
+
+	return match_string(low_power_thermal_profile_boards,
+			    ARRAY_SIZE(low_power_thermal_profile_boards),
+			    board_name) >= 0;
+}
+
 static int platform_profile_victus_get_ec(enum platform_profile_option *profile)
 {
 	int tp;
@@ -2518,7 +2546,8 @@ static int hp_wmi_platform_profile_probe(void *drvdata, unsigned long *choices)
 		set_bit(PLATFORM_PROFILE_COOL, choices);
 	} else if (is_victus_thermal_profile()) {
 		set_bit(PLATFORM_PROFILE_QUIET, choices);
-	} else if (is_victus_s_thermal_profile()) {
+	} else if (is_victus_s_thermal_profile() ||
+		   is_low_power_thermal_profile()) {
 		/* Adding an equivalent to HP Omen software ECO mode: */
 		set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
 	} else {

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.56.1

