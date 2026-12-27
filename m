Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373510;
	b=4GXlFOStoIvejM9wdB3HRqOCfj46VIOMDIAXbywsuE+sNNhWB+SkpOA4uXeoYVg42IQ0
	 /XmWCBsjGCCCJpauUUanIaD3QIjrfI6xrLw68N2q8E1ZrO/n1gciKfDuZLnWP9ipZ2Pc5
	 n++xmjnPVMD+lZ1ZXjjg04xQG8MxPuYeVkn8CbWrYjRC2EhhAieGpNLTocgBVb+w64pxC
	 xmjHi9qdtdkO59tPFM/PiIIusZvEbLHzNER3jVlHh4tQCqh9nKapzucictqyh9ci32I78
	 WcHeVfD6xNtggSceaKUq2uSWgmD/hvipXNoMBSIEzZwbJVoQ2ImCLlwDTrvc/FsQbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nbrUpEIzJizBbS/ipOc3DX/J0dHNLiMM/R2Gdhwu7kM=;
	b=P7dbcmyCOt6JyIRwvvwPZ794gTH2XbEXnpqYWxFcvPeRXa+J8d1SY/eK3L+6e6cwE1jT
	 10fjcygF7i4clRhpqbnPM4oRxNG/UY6I1TFqBSO80ayzq3cNbquoR2jeqGARAhCDi2/8f
	 yvk904Se5Py7dXLz0vC8NxRseFTr4v0ishmSHhHHfboNFa7G+edkt92cdjseJWjVLWGdM
	 uiOpo4eSTUJ2yLVO/08XzAGbbQ14dAQIsesPKaV/oJQQJvjTvp+SV0dupatrQG+ITYiKe
	 MKWshnFIgnaoEGBppjXxmPF1JYpiU4Czz+JmT/J9I6ebvAfs3VbnI6KGkXtqeE+HCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh0su+iz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966FE606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 12:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh0su+iz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso44399855e9.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 04:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373508; x=1798978308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbrUpEIzJizBbS/ipOc3DX/J0dHNLiMM/R2Gdhwu7kM=;
        b=yh0su+izmjwcW2406m8f9mM+bY9IQgC9hixla+bGTFsrmYXYRNBD2OVQsjB19ffVEv
         US3LHrya/rHz7oCSIxfubTwWqLXLtgvasJi6GHENM3KFlOtM+GJ5b5cV0J8N8TnvO0Ro
         Yx8/5vXek/uYSCfcOxc+C9TscTylezQmmkdvpGbiJ677UxzrlNjozEvWZqj2YUM2+Mee
         yCJoQ8xzL/F1zWHJ4U6gVCmbs2w54hJdjlwvQKaWZEzFm0qVOjb5a4sDDQF7FKYXf6DI
         D7q9AwBHeaj4LMjDmfdJpUmkh55DdoJ+P8CV5c3dhn6Vvbabc5czGsvq9Rk2zm2CI782
         hnGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373508; x=1798978308;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nbrUpEIzJizBbS/ipOc3DX/J0dHNLiMM/R2Gdhwu7kM=;
        b=UZPbH7VbkTko4iMNE8FYTA+N+u6t94lYKKi6HwjRwhn6KelYhhxXpOqqOdf/lyi2OL
         0dnV7VxME+dlHSOdfjE+Vms7gHapP7l04/9YKnzHUUbQIgrnEJ+9KWgrIOYX6G27R6Mv
         mrcyy1YYi/HfHm3qH7lvFER9N9rLIbqeDg3HIseDUiL5XeG2rg8CFTTdTxWvFRwpQRAX
         EWzxdEEtKLwqdp6yhL9lzjnG4rubA0GQxBkDkbyZrtIGr9eNPI2Cxd40iwOIOuSgmj2F
         8AH7DaSMFZirFprjKy9GH/6mqtzelcS10gk9lAyaO7wQLT2yRugqo2o9I99p51OYXXLQ
         HEWA==
X-Forwarded-Encrypted: i=1; AL+hErE3UMwp7Wl2vV+vEluf04insaioD95WJpPOLufj6HHUa3Z0JDBCkBhbhhFj3OvEi8nbfXCP1HqVqA/HA/WcLMbojYrv@vger.kernel.org
X-Gm-Message-State: AB4q+uHz3/TbrUF+tvPsoBn/WBQQGEC4biIoiqiaX3Tmxz8+6E4mVFfr
	W6CkczL0imL/kE472EznvkiuSELrmQoU2G1SVmsN13ouNvDlYQimOOyF
X-Gm-Gg: AZFdTZdxHsjo7WO74w7kxhTRlVQdw+CgpLUqdFikzLkZFXBw9LlzPKJ3ElLf/4EPhxq
	H2LmFXF5i0w/nnVFIMI82bU9920QGKE9ohd/XxgZq8smgd+8a8gW2i85Jw4r4G2W9aYWIFxC5T8
	bX7JRpCWK0A5OUWCVjp09wdlMAld02vFM7+bD5WS6+xqMEigI+ZMiL2qbkp0eeoyz6HBLX+AOXq
	svaocHYlpR/BhvMaq5+ny22JdelW+cjneGGAG5XSebaay2L6WSSBaYn2Fe+EoHlOHmRD/lczejv
	VmAyu99guuttCEkbUel1C1YBuRxxTHuIgNehU0RK4zX7zeljKuVfZMVIPlzw5OuZEnqhy/XgqyN
	1arcIPm9ltR9ZHcHi0YOVSv/Psns/0WSKLwI2pgc0iBek2JsCT+A31nBr40oWAoaAmuSOFCN3H3
	uj9GQ2rGZmHSpM0ucVmA4xLliLDl+ihI3JZlEab+DMVhT9I5H6cwB0T1hW84z9p9qAPGHxwJhaR
	LwmUvDYMJA4q1UR1qJp3aQYT+KQJ8L4s4vvt1OuLNu3qRYLbpyBODTZffae+SE3HT5yoOKHzrFX
	PYo8zyidw1C/dTELppU+BO1oQFwwz6Z3JxKNHAi2TrQCKZeHWhzZG6NKTeaBXxQ=
X-Received: by 2002:a05:6000:4503:b0:4f1:4c52:2738 with SMTP id ffacd0b85a97d-4f14c52296bmr11927867f8f.48.1798373507655;
        Sun, 27 Dec 2026 04:11:47 -0800 (PST)
Received: from localhost ([88.214.21.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm27872482f8f.11.2026.12.27.04.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:11:47 -0800 (PST)
From: =?UTF-8?q?Maksim=20Va=C5=A1kievi=C4=8D?= <maksim.vashkievich@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Denis Benato <denis.benato@linux.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Ahmed Yaseen <yaseen@ghoul.dev>,
	platform-driver-x86@vger.kernel.org,
	=?UTF-8?q?Maksim=20Va=C5=A1kievi=C4=8D?= <maksim.vashkievich@gmail.com>
Subject: [PATCH] platform/asus: asus-armoury: add power limits quirk for FX608JMR
Date: Sun, 27 Dec 2026 15:11:38 +0300
Message-ID: <20261227121138.22572-1-maksim.vashkievich@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add power limits for the ASUS TUF Gaming F16 FX608JMR.
The limit values were taken from the Armoury Crate app for Windows
(manual mode sliders) on this laptop. All the values match those in
the existing FX608JPR (related model) quirk entry.

Tested on the laptop itself: the reported ranges match Armoury Crate
both on AC and on battery. With a custom fan curve enabled, setting
ppt_pl1_spl to 30W and 40W on AC resulted in a measured package power
of 29W and 39W under load.

Signed-off-by: Maksim Vaškievič <maksim.vashkievich@gmail.com>
---
 drivers/platform/asus/asus-armoury.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/asus-armoury.h
index 723cbec85915..e3a409e89449 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1201,6 +1201,34 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "FX608JMR"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 28,
+				.ppt_pl1_spl_max = 100,
+				.ppt_pl2_sppt_min = 28,
+				.ppt_pl2_sppt_max = 135,
+				.nv_dynamic_boost_min = 10,
+				.nv_dynamic_boost_max = 15,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+				.nv_tgp_min = 55,
+				.nv_tgp_max = 100,
+			},
+			.dc_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 25,
+				.ppt_pl1_spl_max = 53,
+				.ppt_pl2_sppt_min = 25,
+				.ppt_pl2_sppt_max = 65,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.requires_fan_curve = true,
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "FX608JPR"),
-- 
2.56.1

