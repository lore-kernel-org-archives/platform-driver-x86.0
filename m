Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044604;
	b=2focL0NuazwzQ2nDtdXyBzad1nn4xdC6mHjJ/5IZO+QmYO4bc6QfMcYmDrRvEh0YiEwk
	 mlNorCIMG9/SyavwdcwUpepbDcfKFllrJRKRtsdxgiPNbOQdi7lcq5DWjKhC1tm9bZRGG
	 GrFVYjIGWRdUUUeHLsWRwpObPzVB8yMZVDjv480N7nduU6inMgneMT7KA8Pl1awBJ3NS4
	 KxVRJ+9oK582cD82b7NRGK+0lMoZXMH1YOInvsT1ycz8Rk1XEUTmb87aMDp80Rf015Tgf
	 enefRkN16y2JaWfPxxW/tvWxojADqr6NWAHCG3O29UTgfk2xUDlZIgwUHR0sJDKKbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
	b=WuQYR/0sRU26XfHgDJy7dIeqFiyKmlRqCC2lbznqNwSKc7AFGe2VrrjIu6En1dWGxHkZ
	 JHtCwS7QKFuLLYVA9r6fJ4X4F/2ihoZqp939iIkAqeMAsG4efjwQsaH0/rHC6A5Z1TpMx
	 pJGJVzOpLx0WvtRiYPdmMs4euwNiG/yhsBi+qGIshZMpnzr0YOUpj3rr0E+udOK33Bjv1
	 nHMOhRAWfMRRMfxdXIDq3osuSJ8n4/BZv5hQpTFrQtL8e8BW450RIWA3Ctmd3c9HCpi9x
	 C0Qdl5cPMvRaKw95tR+VkUzl48C82aQFfYzG4VdC4BnpFNPIDDNaRf/UAuVjjgdu7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CF4606A330
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2742471eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044603; x=1796649403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=TgXos1pDrJDlVg55ZRLPg3G1G/z/VF3eQ1GJW2hCBR0CaZIFYWg/odRc5QHTafoi3P
         hAjdkcysy90QFWfwDcRgJK7FiDe93wJez1cOtJm5PyCUNAiTNh/SfjYUPegV7JM/ywcR
         J0NxA+4z8dzsK9UX88tKHvvRYim7kW8EMDHtjFjw71uZaEzKoc0tOR4loCg3IHFxTdWw
         AHYytyn9VyL79hON2BLLeuqpVwq7aKufXp59rxZqQyvc49GvzhCy4T3NNv3vd+aqm8nO
         o94OyBydUnXXYZJum/p/+M9kc3rGUPLNHxKpEtUNjmy/EjvMcdZaH3Z/iYFfjJTgvgn1
         Ytng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044603; x=1796649403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=YUDPBbUkt7k9VmCyXlcgugzcEQBZr97KnUmBK5uCLuCJfZxoO8yaim4tRuLiDfJwXg
         F3VLs42ogD01+C/vq1QOLMKMgUbCYt454l5Nf/1v1Cso9Vh+Du6VcPnzxP7cX6wlyuIn
         YJqPCMPLlnEw9ygf0xCevE/wxCFH1SpLIa+7uCD4tT885wVggYzyw0GzLGHBYOO7JtUl
         /xCXdIzrlGU57sO3jyoxvG0k+Tff6BzRdLJ9qDEtiraitVeUAkGl8oKi7oQ9iMVCfPSc
         uhJRyQ11OaSBSpB0jo3Ny9C26UHndY0ae0WcQrjFIgQxYR48wuXHMaYl8juBjxhCm3uk
         WK5w==
X-Gm-Message-State: APuU4Z+HZxGhSMtPNb4PwpWwysxzYYJd18VXyQEVAkz6HEd1o2GJXZLU
	uIEhLFmfB4Weg62Bf+TzsYlkEmbrom7dYT4IA0zZ6m/R5Q1e07mjz4Zb
X-Gm-Gg: AZFdTZd8z1iTyn8h/qkNP9OCY+e6/NncgFL5fjCWCR0LYZwXWmByWo7i/eVXKy4vQ3V
	J0gC49k0bpqR/YMTiooUffIvl/iHH+iH+BOXZHM/6mxTzWQ8PmP1h7nyEU4/MtDCcxnPrfDW7Wh
	a7nYYXKi0kN1rl3e4a1H/aJV7XnK2hnj1Auw/BLApLomzmlm/mxYaBYgVjvsdVwJKjXJck/M/Cu
	AcHEo7GOKmBWE1CWYddM1kmG5//hxH3fLH5KEeSKl5+4SDNdEmBJmSFfkC36OLYn72fr94OyfoV
	khgwVjYbVMFzVlf/q7wZ3fo4Gx7c0pFO1RQEEN5v0x4fmFGWbcknO9VPUz/EPagUHo8iGkrsN3M
	8pHd4jledbJey7vVVkCpB0mWZJdqkF6ud19TNFyHvp12E5uHU3lfBvUj31BzJqhjf1azZ3P/71b
	sElLCUIP/RWV+q0NS76wUzhQCPJZV5vUpzg8mXtsoCv5CcRbSNjIdRvOjrCelPJT+E4nZkzs2bA
	yEJcuR4dIG63GsahVV9IxJ5/gQ2bGORkqmYWAVD5tQeRJ96GWQXCvmWy1MCTn859PLptHydfr+P
	ndilWU7Qt+7w/KJYjBrf9G4Xs0keQQ==
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr18172811eec.19.1796044602847;
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
Date: Mon, 30 Nov 2026 21:12:51 +0800
Message-ID: <20261130131252.80436-6-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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

MLCG bit 20 indicates whether the EC supports the auto mode of the
keyboard backlight (0 = manual levels only, 1 = auto mode available), as
defined by the firmware.

Record it in tp_features.kbdlight_auto, for use when registering the
auto-mode trigger in a subsequent change.

Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 764b1efa6..c81f36775 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -363,6 +363,7 @@ static struct {
 		TP_HOTKEY_TABLET_USES_GMMS,
 	} hotkey_tablet;
 	u32 kbdlight:1;
+	u32 kbdlight_auto:1;
 	u32 light:1;
 	u32 light_status:1;
 	u32 bright_acpimode:1;
@@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
+/* MLCG bit that indicates whether the EC supports the auto mode */
+#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT 20
+
 /*
  * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
  * tracking compares EC levels; the auto mode is translated to a
@@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
 	}
 
 	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
+
+	tp_features.kbdlight_auto = !!(status & BIT(TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT));
+
 	/*
 	 * Guessed test for keyboard backlight:
 	 *
-- 
2.56.1

