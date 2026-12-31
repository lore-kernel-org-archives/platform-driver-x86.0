Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720078;
	b=Ns+UBFV76nDoszXYFYXP1VyxgqOh1s9fM0V3RYfN/4pI9unOrd1sLaQtZix/9FBdk1hL
	 Dl6DuVutCu/IUwqgrH9fuTVH1+zBWlb2l/0eyOqSP2Onu3K5s70ASiY4ilCF4NgT0ZetE
	 TVBX6wKEVbTshgieO3Tb75vZuRP9aJF6ZJfNzdDtJilpFKYNwRt1vFdEoGWUBqCjyCbTe
	 fQCfoswbMfrfQvCVYBXygVu+KhshAkJCp5Tm4bgy6d7/yIKFlREQm86/VZ3FcRiLsV1eu
	 BAoLJu5lKOG+MNNbvuQRpyPCGv7l1x9i17KT0Ben8xHxD1sUU4f+omUH5S6uKMJBxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nibp622tYpMB0HivZysSPiu8IuiwEWtdZsen7w3VDZY=;
	b=ffQnDUPgQM9ndNff8+1kiPdW1pMzimyHnBoPIayXF50IiteuhCem2DCN5X7bgiY2mMQI
	 y35ePSqxmCV06qLDlX9Nxoe6+DyLlbH+B2qhRX+vfs+igxo87c7DCmvfTOjZ3he8Tgrij
	 pkY2zAou7WAIHYerYlp+biYfmrZ5A6ch/R/r51FRK7Yabp1qtGxXEgZGgtHzZTtgEmoHw
	 QSkNT1F/UEM3jm0/5zYRLmPoQghGoNY7iEnpbypFtj0WDXKy4PZZ2XPqiRltlDzUTTN96
	 Xnr/NchBGotUSr8U+D4Fx84xbnMLk1M7/q7wDyQO6/pIhbdqsAqMk5RBHxptfYkaMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piksLucR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E257E606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 12:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E257E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piksLucR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6374256f8f.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 04:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798720076; x=1799324876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nibp622tYpMB0HivZysSPiu8IuiwEWtdZsen7w3VDZY=;
        b=piksLucRUo50KLYkRXvCqlQ9FQJt9EviBSM+OrVtr8NeHJ2FbMD16r4yYjXiXloN3e
         G7AufCCEZGtat9gda1UmdEhIApJ283X/ZYyMPuhJ4VzMa1D2HNnU7ZAjOfgCDZH/ogY8
         LiGBoAv/ByBM885G0o2FWEsyjhVaKu5YyNUN9v0P+ChA1bCi/c1nCoFTlYc9iODct/VV
         HR1X+hS+hrtm75gst9fWNib1143ENSK5aCTibzoGDh1aOBqu7BKc3GK1rVPhshlyqwor
         VnQXfD7MDlVIJLbH45sxva0DxlgjQBvw6pfa5B08oZb6H0ZvyaoeL9KWIV7qf1nZn7Xs
         3znA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720076; x=1799324876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nibp622tYpMB0HivZysSPiu8IuiwEWtdZsen7w3VDZY=;
        b=yc0RicsNag8cxb8m+rTJ5LTwU3OzdYuqCykjM7zRoCz3/ctyNWYXiA2enR/exutH9H
         1aJJ3ZJtqeG+SG0tbDhOsOYX2s+1MvYO0V2YRtEOIuW0S6IA+iP64wgXh1NTfMKpD+Ou
         QaJAhOQXH6g5g+SV1zvOgv9fhkOUqN8wKRV5gnhO1eyGmjquTF1pe8y5RgQu3hoA3yz9
         ytprGMZkt33nVa0dpnoe71PfrQc+eWfmTc6q4cJLOgii+4PXz4tt+nuDCWp/svMyeE4F
         Ik5zzfIMkUEQuEghYB5MR6bL8qqQAlD695U09SPTlT59VhUtgeVpzcj+F7qrcMLthX0z
         zV2Q==
X-Forwarded-Encrypted: i=1; AL+hErEUwAuKSg/skK1rsMlLIv40bnUz1gtMQhSTKX6OEAnfqpWWSOu5wPMpMTZsOfsgsDJXnl9NnRMf96O2Ugqwgo3kiagI@vger.kernel.org
X-Gm-Message-State: AB4q+uGN42EeTdLEGg1CgFe8gItbf0QCqcGXROONxOz+n0mn5lzVIBfl
	o4dtmwa9p8TzgbAMjTwUvzmXSC6pKL1eBGh6iOCWGBj/DNijYswjk7gL
X-Gm-Gg: AZFdTZe9GP3LW4sNMJoBnmnWdW2ByDHVmjgkm99iEzeB3qV/N/X3V1MvqhwO6xp4xYq
	n9/bDDxF+19VBDDyWkf/kerqasVAHVrncWQkR1YJzi7XwIzOTZcYA3sq/lf6uGzn4ZPHaVHtnzC
	B+HUS6e9Lfx2dqi4EyiayH1dlO/0lf1lNkLXx/jFPkwMk5ssqVJ3NMZ1vJ31bh7dNwIZoGhzLas
	5ZoYxFB/Dnvl6A94TJRlPVAO+5WhYz6yIB2jR0U7dKsISgeGjeot/K7eLWm+2iVoBAHounmF7Dj
	Ss/D9Zxj3apRWkV7GMcnBRjLp7uK564GcLK7ZH+lg1/bV/721+K0ef8/5f+YojM1iRnT5pcGrdH
	G9NasKzPFceR+ok90IZR8bifzYufk9B/JqHkj4dUzCC2kGOFYiA9bk3NDJVQWcWehU0btJPPDm6
	KTFQYeKcLHF5R/mlQkIZsySPMhd1hiZ4IITDb+Aw2xxf5ABQy+ivnlkoxSjLAxJbqOFN4FT1WL4
	J/47hDyF0SC2r2RejMo1QdGP1qEib/H+nVoMnpDCfU5nHaBmdT+mEtwYCf6lrO+XT7cHnNC7a3O
	TSc4mK92FqTkq6OkfXjs1cGHQrha51Ta6vh16wi+3W3jKJIFiq3GAlwtULU5iSS3voTCc66mscF
	jU1iVfvzl8HTtfTs4sFivs0cWmpuqYqAmkmRnQxqtJ3hjecB6mWdHp9J+lQ==
X-Received: by 2002:a05:6000:2885:b0:4f1:5918:91d7 with SMTP id ffacd0b85a97d-4f1591893f1mr29203097f8f.25.1798720076124;
        Thu, 31 Dec 2026 04:27:56 -0800 (PST)
Received: from fedora (236-14-48-195.pool.dsl-net.ch. [195.48.14.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm52007889f8f.28.2026.12.31.04.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:27:55 -0800 (PST)
From: Ramon Zumstein <ramon.zumstein@gmail.com>
To: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	hmh@hmh.eng.br,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: bberg@redhat.com,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net
Subject: [PATCH] platform/x86: thinkpad_acpi: Accept unknown mode for type 4 multi mode
Date: Thu, 31 Dec 2026 13:26:39 +0100
Message-ID: <20261231122639.61581-1-ramon.zumstein@gmail.com>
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

On a ThinkPad E14 Gen 2 (20TA, BIOS R1EET67W), the driver logs the
following error at boot, on every resume and on every read of the
hotkey_tablet_mode sysfs attribute:

  thinkpad_acpi: Unknown/reserved multi mode value 0x0000 for type 4, please report this to ibm-acpi-devel@lists.sourceforge.net

The same msg has been reported on other models, including the E15 Gen 2.

According to the ACPI tables of the E14 Gen 2, the firmware reads the
current mode from the EC at boot and on resume, and stores 0 if the EC
value is outside of the range 1-6. GMMS then returns type 4 with value 0.
The firmware itself handles this case like laptop mode in another variable,
and does not send a mode change event for it. So 0 means that no valid mode
is available, and is not an unexpected value.

Map value 0 of type 4 to the so far unused TP_ACPI_MULTI_MODE_UNKNOWN and
accept it as valid. The reported mode does not change, as the error path
already falls back to laptop mode. Other types still log the error.

This does not fix tablet mode detection on convertibles where the firmware
always reports 0.

Tested on the E14 Gen 2 with this change applied to the 7.3.11 driver: the
error is gone on module load, sysfs reads and s2idle resume. On the current
tree the change was only compile-tested.

An AI assistant was used to find the problem, analyze the ACPI tables,
write the change and changelog, and run the tests.

Fixes: dda3ec0aa631 ("platform/x86: thinkpad_acpi: Implement tablet mode using GMMS method")
Link: https://www.spinics.net/lists/ibm-acpi-devel/msg04411.html
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Ramon Zumstein <ramon.zumstein@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index f9231a2f9707..9fd66376c651 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -1937,7 +1937,8 @@ static int hotkey_gmms_get_tablet_mode(int s, int *has_tablet_mode)
 		/* In mode 4, FLAT is not specified as a valid mode. However,
 		 * it can be seen at least on the X1 Yoga 2nd Generation.
 		 */
-		valid_modes = TP_ACPI_MULTI_MODE_LAPTOP |
+		valid_modes = TP_ACPI_MULTI_MODE_UNKNOWN |
+			      TP_ACPI_MULTI_MODE_LAPTOP |
 			      TP_ACPI_MULTI_MODE_FLAT |
 			      TP_ACPI_MULTI_MODE_TABLET |
 			      TP_ACPI_MULTI_MODE_STAND |
@@ -1953,6 +1954,11 @@ static int hotkey_gmms_get_tablet_mode(int s, int *has_tablet_mode)
 		*has_tablet_mode = 1;
 
 	switch (value) {
+	case 0:
+		/* Type 4 firmware reports 0 if the EC provides no valid mode. */
+		if (type == 4)
+			mode = TP_ACPI_MULTI_MODE_UNKNOWN;
+		break;
 	case 1:
 		mode = TP_ACPI_MULTI_MODE_LAPTOP;
 		break;

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0

