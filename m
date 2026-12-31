Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746060;
	b=1HBOXH2NL6reAXJMxWujzoxJOw8v9ctUog0XiodMEkVUFrHXDokv9bFJvqsX7NvsHRNp
	 ZHR5A9e5GSWqh2E5Yx2mJAfFr+bifnoKdiPS/lLaaB1mA7fjWZVEQ6Ju0kWWufdrV0kuG
	 gePsEX8sDdrke2IeTkbwJsZNT7vdMc6LAqxOX0PXUSmAV/5dbmpBbCeANZ1ieoBl/9Nd7
	 ErOipHyRLXPFCCZnjWVgaGdVn6FFh8biSwxh6RzXTpMT2etUEBSpu/VuJ3PED18BtNpsT
	 VAc3JyDbc2VSuZTOj0QPzD6sxkTMt2PAUxmVfX9ruAOhT2OMKIocuCJTTyPByHxr91w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746060;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Received:Message-ID:From:To:Cc:Subject:
	 Date:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=;
	b=s99AykNJ/WK6ZlU55HXDMdH1VgGPM5uspdRYsUKk8L9V5tF4ZKvS68kM5cwugvU2SZ+z
	 ywjVwJMS2u52P5ZFpkcssDnTvlIoA57MHy3m2ZmBRp6z/4w9gxFmGTGHMpy5BjlSFPpqh
	 Ni1U5WbRoCgEbPFz3RUxbq/X46SKq3xrMdxBPwUgGsS1cLyg23CRvt3TLvBrckHLUWwL4
	 BasovQcizxPfKzD1AgPWwwsrAjV8C0gt8GcnM2y6j5PM7okWBNdmhleodx9AXI8vM5DHZ
	 Tfy9Xpy9BPMnq3IH5omdvIPuizINsCXsx9HeGibM4ESqtcOBIGADG7ttiatUN3MKLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=robsoncassiano.software;
	spf=pass smtp.mailfrom=cf-bounce.robsoncassiano.software;
	dkim=pass header.d=robsoncassiano.software header.i=@robsoncassiano.software header.a=rsa-sha256 header.s=cf-bounce header.b=Ol3h5K1B;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ese1Tig+;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E51E606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 19:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E51E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=robsoncassiano.software
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.robsoncassiano.software
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=robsoncassiano.software header.i=@robsoncassiano.software header.a=rsa-sha256 header.s=cf-bounce header.b=Ol3h5K1B;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ese1Tig+
DKIM2-Signature: i=1; m=1; t=1798746059; d=robsoncassiano.software; mf=PGIx
	YXVrc3V2N2w3eGM0ZGM0amludDdtdXprZHJoaXVxNjJkamRyb2Ftd3N2NXhiMndqaHFAY2Yt
	Ym91bmNlLnJvYnNvbmNhc3NpYW5vLnNvZnR3YXJlPg==; rt=PHBsYXRmb3JtLWRyaXZlci14
	ODZAdmdlci5rZXJuZWwub3JnPg==; s=cf-bounce:rsa-sha256:L40Z85yHmnGMH0lyQyp3
	24G4XCL10Mk5a7OH3WOw1RNVzkaAEhOFYrxXipMPYaiUm9FgVffhQLZ/fJguNje3Vr4XH/Sy
	enllcVQNvbIpem9jB7maW+ib1qfKRn3QcjZ6a5Gg7hXD821HF8zjmwfY+lr6pkUqOSrtTWp+
	M3fT/jOYoV3AgpIglqHJi1pGhZcny26p6YARUn+MFpVaipqoy+ipDTj8WboehDqQZcsa1AEU
	/cDVk6n9H2nhFP+j1DsXh+HB4wiB83GXHO2maEAkWokfIRkQ4gyqkWyUGA8ce+a/qRqM2ifE
	WG20646L0PrpsrNIdjsTwA24a5wcw/Qjhw==;
Message-Instance: m=1; h=sha256:SEK6r9Tz34LdNYctPibylyH61WFLXc7T0Lspa/9A
	emU=:KpEyuZMnsm0NZTRdxIVbTRm6Vg9VybR4qCrnGfWGX7U=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=robsoncassiano.software; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798746059; x=1799350859; bh=
	L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=; b=Ol3h5K1BjsV7ireFPU+aPLviLDN
	4j5jYVYBH6LEXsAYFcZl9KQZOZo9vT6SD+MXEHLrQRHuI6LVNFc44oiDRMjt8ysvm+bu1S7/B8N
	UUSFOhN7SLTbAxFw8kWqTxsCxQUQO1GbVfwa9s3oGJu8GaUsc8eIw6KQFLEETp6IEF+fbQ9sh0d
	OQcz54S9EvvzAYtObbBxmvAGSBnsW6IFwNTOQ0XwcwiKZZ/bZUyIzh10yROITnhthaPqjbWQ2BB
	gECfIMMMabMiLQ4+mBBGvtzued8+n+MuwOcjaKoYOzALvIR4kf/xVDa3TKHw6YWd61UQNvBgr1P
	s7A89jvlD3vO/0A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798746059; x=1799350859; bh=
	L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=; b=ese1Tig+L+qsib8a7FGyPN4dU4g
	VGyF7Nb1xbbTpbnfEn5wSWAOsVpqyO2vj1kSmQFDXMlIIYYGSeOSOmzQde86CG5ecHnlOmE+Lig
	lWr7zUeL082EqdGqP8OJwtjDfEn5nANmnUpUV2y+20q+kfJCK28F6QhmgAFb+iGAB0ODH1KfH3c
	9wYmJXaddCSmQonUX7zTvEMvSjIWsiC+uVTiahx7swU68odTMQBLMIofKjznJKxtFPh6jqdTe8O
	ikVbzGM33Y8W8JCb/37bcUHgjb5SqAKsfV3GOvdDrArgPtoj/WlkyUpifvMj11mBl8m0BeNgTvf
	yhiNMadfiduKWjg==;
Feedback-ID: robsoncassiano.software:5:5:Cloudflare
Received: from authenticated-submission.invalid
        by mx.cloudflare.net (Cloudflare Email Submission) with ESMTPSA id LiWv4IxA7zKN; Thu, 31 Dec 2026 19:40:50 +0000
Message-ID: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
From: Robson Cassiano <linux@robsoncassiano.software>
To: josh@joshuagrisham.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Robson Cassiano <linux@robsoncassiano.software>
Subject: [PATCH] platform/x86: samsung-galaxybook: Fix use of input device in ACPI notify handler
Date: Thu, 31 Dec 2026 16:40:26 -0300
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

The ACPI notify handler is installed at the start of probe, before the
input device is allocated and before the hotkey work items are
initialized. Since it started to handle the hotkey notifications, a mic
mute (0x6e) or camera (0x6f) notification that arrives during probe
dereferences a NULL input device:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  Workqueue: kacpi_notify acpi_os_execute_deferred
  RIP: 0010:input_event+0x5d/0x140
   galaxybook_acpi_notify+0x86/0x180 [samsung_galaxybook]

The devres order makes removal wrong as well: the handler is removed only
after the input device has been freed and the work items have been
cancelled, so a notification in that window uses the freed input device
or queues work again.

Install the handler as the last step of probe. Everything it uses then
exists before it can run, and devres removes it first.
acpi_remove_notify_handler() waits for running handlers, so nothing can
queue work after it has been cancelled.

Notifications that arrive before the end of probe are now ignored.

Both cases were reproduced in QEMU with a mock SAM0429 device whose CSFI
method raises notification 0x6e, once while the keyboard backlight is
being enabled and once while it is turned off during removal. Without
this change the first one oopses and the second one hangs with slab
poisoning enabled; with it, both complete.

Also tested on a Galaxy Book3 360 (NP750QFG, SAM0429) with Linux 7.4:
repeated load and unload, the camera hotkey and the performance mode
hotkey work. The mic mute hotkey produced no event from this driver on
that model, so the crash itself was only reproduced in QEMU.

The bug was found, and this patch, its changelog and the reproducer were
written, with Claude Code (claude-opus-5-6), by asking it to review the
drivers used by a Galaxy Book3 360 (NP750QFG).

Fixes: 90dc96c61be3 ("platform/x86: samsung-galaxybook: Handle ACPI hotkey notifications")
Signed-off-by: Robson Cassiano <linux@robsoncassiano.software>
---
 drivers/platform/x86/samsung-galaxybook.c | 32 ++++++++++++++++-------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform/x86/samsung-galaxybook.c
index 9e4f5de..6f3d073 100644
--- a/drivers/platform/x86/samsung-galaxybook.c
+++ b/drivers/platform/x86/samsung-galaxybook.c
@@ -1321,6 +1321,19 @@ static void galaxybook_acpi_remove_notify_handler(void *data)
 				   galaxybook_acpi_notify);
 }
 
+static int galaxybook_acpi_install_notify_handler(struct samsung_galaxybook *galaxybook)
+{
+	acpi_status status;
+
+	status = acpi_install_notify_handler(galaxybook->acpi->handle, ACPI_ALL_NOTIFY,
+					     galaxybook_acpi_notify, galaxybook);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	return devm_add_action_or_reset(&galaxybook->platform->dev,
+					galaxybook_acpi_remove_notify_handler, galaxybook);
+}
+
 static void galaxybook_acpi_disable(void *data)
 {
 	struct samsung_galaxybook *galaxybook = data;
@@ -1343,15 +1356,6 @@ static int galaxybook_acpi_init(struct samsung_galaxybook *galaxybook)
 	if (err)
 		return err;
 
-	status = acpi_install_notify_handler(galaxybook->acpi->handle, ACPI_ALL_NOTIFY,
-					     galaxybook_acpi_notify, galaxybook);
-	if (ACPI_FAILURE(status))
-		return -EIO;
-	err = devm_add_action_or_reset(&galaxybook->platform->dev,
-				       galaxybook_acpi_remove_notify_handler, galaxybook);
-	if (err)
-		return err;
-
 	err = galaxybook_enable_acpi_notify(galaxybook);
 	if (err)
 		dev_dbg(&galaxybook->platform->dev, "failed to enable ACPI notifications; "
@@ -1434,6 +1438,16 @@ static int galaxybook_probe(struct platform_device *pdev)
 		return dev_err_probe(&galaxybook->platform->dev, err,
 				     "failed to initialize i8042_filter\n");
 
+	/*
+	 * The notify handler uses the input device and the hotkey work items, so
+	 * it must be installed after they are set up and removed before they go
+	 * away.
+	 */
+	err = galaxybook_acpi_install_notify_handler(galaxybook);
+	if (err)
+		return dev_err_probe(&galaxybook->platform->dev, err,
+				     "failed to install ACPI notify handler\n");
+
 	return 0;
 }
 

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0


