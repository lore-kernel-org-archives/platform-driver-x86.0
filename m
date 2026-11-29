Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980248;
	b=kqqCIXBqMpvDPhxtEQiYDGOfvcYt5mNwzrLByqKei9/zhePtGHKHJrKiXW8dm0nFaEtb
	 XxrgaB41i5Wa833Dd4Xk/FX4RrII2wPJOtCqtrlo3sVakMPpyTZrQZDsOOrzL7nD1CEKd
	 ShHNZ6jdcASfy4DTxMFhP3r1TLHNPgwLHqdSgxqz5AG+1zvCUibwA3CQOY/nSgY4ROMFu
	 MeDQa7dIznS8TefVs6M05ouuxZuW3IFd0jpM/FUe8Ever/d4K/6gc842KhFrZwkGNvZ8X
	 kL7H9h7GEePziXiHJhGHR5QDAWaSZFp84gfF46i0p2tlB5zonKGy9h7bs2gPQWnx+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
	b=pPbp04K3ARITmM/YbXqxLUt418keWhB2oKOx5XPT0ONb7h5iyRoYWZl0wSq60LgoSf8n
	 GXqi9Ikk934chGwgmxM1Sn7g2vQCO++Lk7FXTHCcyCFA6UmlC9ENrGW5nNAVuarf3FpXX
	 AM+Cbyd4ngGlSgU2M+GtL/at4oO43TMqJmVXeIX/7kxg7QJ15DaBWAcsSiaZ9Zftz5Y6W
	 1DrNTl6kKXf+hEjrn/qDB8xrE3r2ayWU6XTLsXqBhvZEJioJiOjT2TIMeia+B5xnl92gn
	 zaDeZp1VvpjlgrUzZ9VmNQxvLND9SzrxfQlYIePUoGaCfMVuZ7XrZYz/NLFttj3qQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="oUGRl/TW";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDEE606A323
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 19:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDEE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oUGRl/TW
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d360ca878so86581691cf.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 11:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795980246; x=1796585046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
        b=oUGRl/TW7NwRVoQA1vUKASsNBfedIJxRv1GqJ+A7uItvGe2CDYUtkM0vdW++xaK0su
         GVr4k0o+1Ctlbq1SZc9VgHzuUjkL0M276lOd83HW8fBw8exvrHYjO4EbQApehpRVAavL
         F2YsjAqXOxLA/pCIzSE6E3E4XqxNDBlk4577YPWUoiP+Jo1jt2TT2WlFe9lkHjak76SD
         YxBvWEvAKLYLAFUx8r5TzthGaCfvqhkjxez2BFCfmusnV3onWrZapCSSJcmIn8fMbs/d
         MER8S4XGvJJqgh9+Ku4t5FbehFl+4FmhQStPhOcP+Njg3U8EI826CKzxUtDqCUYy0CVO
         3GlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980246; x=1796585046;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DCuO+1qerjSeWIF08fO95k7chrTh32dlJA9d9fnq7Y=;
        b=V6YhsSgpIE3zy/jvjkCPBjBF8tdldpPDmLma2kOJDLXV3Pakjorv9I9JU0pSC8Kkd1
         r5aQeL/uo50xCF5C8425d7OKwlTzfAuSIsFHEh41Nrbj73whpztKyyhITqRjCy3KyPzk
         jKWdhP+K3+heGAzkwazmHEiZjPzG7cL65U/Adgoz8gqrU0cAW9ZhHMyOUwI3oOzBDDKq
         G1P5U9iL1B1HslbokvO7M6fLoM3zDVVgTjAVrSBYUWAOiiSR0ARrE0QQc0uBBjApNsXY
         YTq7HR0x9FQEclFvDjVjwzT/iMIZwyfoEs1XIHto1MPvuXA0U9pPRjJR67iMWzvBaENN
         zUjQ==
X-Gm-Message-State: APuU4Z8hRrAJQsHvvT1+6Fe8I1YL2Q/GmMRoLpFAozs9+RI0szGVx3AP
	5VHdALzeR+SOCHUvQ+KbwVlNFekmSLu/vnaMdG8ltGFd7n1pM3hz9NZV+d8Y2QSYtFk=
X-Gm-Gg: AZFdTZfM+NQw0oXbMGdfC106eIsLXQya0pmizXJx+6ZMx7OFA2wyn5R3EioFq+Kq3ar
	0nGskTVmLWcAzd9qFYsjHoNrVTQwjTTs4r1zPaXGjbnJxOFO9iaJBKzlRa25RUooay7NFYAg8GX
	Yik036PniQzPiWkj66sCsA3ZnlrvGmzgrKz0+o7XtS8pWZvUJq6axXqmnDNIxSV1ydQH1cnEvOi
	o/AFAZ2IAL8p6ZObmnCEuonftQKoTu9HU7oqcx3oqegFrBp1hgZO31uNQRQQZ+rIP3eMnA7vnN7
	Ok17KBL26JpeuOZtc0q85FKmKVVhI7jk273S+Ltsy6r6CIC4n2Xo/uW4z5HEdbaXE84FpWc7RQT
	k7vz9+OYwTpjKEXRiA3ApqoJnVf0zzGzKnIrSbOW60loMe8vGXxwv2QziSwgG+1SkTxqnbnqa/R
	gD1D2RUx/X0ieajol6xL7mfoV4WKzvQYJo1WQt/7nggSk8VSqM5yyRsIrsjqT3g6vgQcmORHmqy
	tR4l4Cxvb0zv0QY4ioNAchMvyAVEpAruyuUuGjRjEg3jlTHIfT9R2XnwqGs8N1WqlSnWqt0MMn3
	hoHCDS+Epe7z0YU0QtXKz/R6+gL3JKvjXX7HriMVYOmGC/2mJb/HxwMoU8hdvw==
X-Received: by 2002:ac8:5a0a:0:b0:55c:7541:8db1 with SMTP id d75a77b69052e-55d76aa5cf0mr549195351cf.32.1795980246635;
        Sun, 29 Nov 2026 11:24:06 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm256556721cf.5.2026.11.29.11.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:24:06 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-wmi: Ignore Dynamic SAR event (0x24)
Date: Sun, 29 Nov 2026 14:24:05 -0500
Message-ID: <20261129192405.1658129-1-shan@rizvi.nu>
X-Mailer: git-send-email 2.56.0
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

On the HP OmniBook X Flip Laptop 16-cc0xxx (board HP 8EA2, BIOS Insyde
F.07), hp-wmi floods the kernel log during normal operation with over a
thousand messages per boot such as:

  hp_wmi: Unknown event_id - 36 - 0x4
  hp_wmi: Unknown event_id - 36 - 0x3
  hp_wmi: Unknown event_id - 36 - 0x2
  hp_wmi: Unknown event_id - 36 - 0x0
  hp_wmi: Unknown event_id - 36 - 0x8

Disassembling the ACPI DSDT shows EC query _Q80 invokes WPMF() and
DSAR(), and DSAR() notifies WMID via WMID.GWET(0x24, RDMB(0x3D))
whenever the EC updates the device posture / Dynamic SAR state (values
0x0..0x5 and 0x8, also consumed by WLAN.RWSI and WFTE.WMDE/MTKW for
Wi-Fi RF power backoff).

Add HPWMI_DYNAMIC_SAR (0x24) to enum hp_wmi_event_ids and ignore it in
hp_wmi_notify(), matching the other informational firmware events such
as HPWMI_PROXIMITY_SENSOR and HPWMI_SMART_EXPERIENCE_APP.

Tested on HP OmniBook X Flip Laptop 16-cc0xxx (board HP 8EA2, BIOS
Insyde F.07, kernel 7.2.15): live 0x24 posture/SAR events are handled
silently and no longer flood the kernel log with "Unknown event_id - 36".

This patch was prepared with an AI coding assistant (Google Antigravity),
which helped analyze the disassembled ACPI DSDT, draft the patch and
changelog, and write the module test script. I reviewed the change and
ran the live hardware tests on my laptop.

Signed-off-by: Shan Rizvi <shan@rizvi.nu>
---
 drivers/platform/x86/hp/hp-wmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -410,6 +410,7 @@ enum hp_wmi_event_ids {
 	HPWMI_FN_P_HOTKEY		= 0x1B,
 	HPWMI_OMEN_KEY			= 0x1D,
 	HPWMI_SMART_EXPERIENCE_APP	= 0x21,
+	HPWMI_DYNAMIC_SAR		= 0x24,
 };
 
 /*
@@ -1735,6 +1736,8 @@ static void hp_wmi_notify(union acpi_obj
 		break;
 	case HPWMI_SMART_EXPERIENCE_APP:
 		break;
+	case HPWMI_DYNAMIC_SAR:
+		break;
 	default:
 		pr_info("Unknown event_id - %d - 0x%x\n", event_id, event_data);
 		break;
-- 
2.52.0
