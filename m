Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798397638;
	b=PuDqauZ1Yqq9H2QAB2cnsksgmvectUYfhD0b8wktowLCFzfyTi0jmWPRUxkp8o2aCclw
	 2xeeI5QL+QERWrzgTWA01AOj5b1IvPJ6g4ZfuyIH2xmHnDjg24jpx5JTP+RIpSXCxwZgG
	 ntjiub1tDjj5RVMUrNIKVFQ+sjxX/l0nWEzZsOsauRwpqDeWyxmbhTPvXBdhZNSW6FNbj
	 imltVK1kcjkx8RRHpuxI//II0MCuO0azGjOalsNpJeDkU4BNInjoOcYL9I92ch60q5xSE
	 jwvGSy9u5/80alqb3VFNXIOvq29FYQucSSLWdnhOx3icKTaZbaOm0r4xIG7jVv2Uifg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=cs3RjDJKMQMIr1Rr5IrbZp0v5PbVYgN6bRg0yBcHMU0=;
	b=Qbz00sfVs9msDly2Qs7ybRK4PeinguJfS9E/UgcpCEaXIG3zjrMqfFpezi8fx1bkbZq0
	 Y1UaK/UiCHoSjY5d3iGmR5YkXowKUXACkVPJ6lGkcI6jVZNPWwGS83MDC+Su+4PaFoETd
	 QvqOaQ/kKx/bI3LbPg+fgvJP3c1HpSa2DTxHzGXsbcLS6M3it7tUNZEqQCmUCXDggXJfC
	 gvQScZEa1PwW1GcYU3wC7fDpbu+OCuVy/OVu0aHcjPTx3mmgKKW2EOUL7ZTqNSsubnYcv
	 iU0j2XrzshtC4IgImBk8t3ucUDpTzRsBX1WAX8GG20dDn2TWTOHE2s+Lux4MEFDyChA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kemmerling.me;
	spf=pass smtp.mailfrom=kemmerling.me;
	dkim=pass header.d=kemmerling.me header.i=@kemmerling.me header.a=rsa-sha256 header.s=zoho header.b=uJBdCNL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.120
Received: from sender5-pp-g120.zoho.com (sender5-pp-g120.zoho.com [165.173.182.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25BC606A31A;
	Sun, 27 Dec 2026 18:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kemmerling.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemmerling.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kemmerling.me header.i=@kemmerling.me header.a=rsa-sha256 header.s=zoho header.b=uJBdCNL8
ARC-Seal: i=1; a=rsa-sha256; t=1798397576; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bQwPltOZtlXoP4qihOnGZLWqhn36/hvDkJU8sY+nVlwFbLXrlW/h5Cck7PHot73MVWzjwrhyOdZosTILf0gtOHZQseBVxGc0mX56I9j53XAw2j9jBXqO3WaPmL1WbioxwSBXRMKqg/GWsloN/RIQodGGHitXsG/cVyPj+9T2HSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798397576; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cs3RjDJKMQMIr1Rr5IrbZp0v5PbVYgN6bRg0yBcHMU0=; 
	b=XVsIifb94y34woedcULaTZybSlnsIYvAZ3lapSuVpyLacMopaPIib0hAKa1nDDE2PyrwerXShdaoUtBEUG+WYeqrDZzZPuC/IUFh66yBNLMpydYwFpH868BBVGWRASYqmxOqalMr+5iaDeMLiHC8jEeziN1w4jsPChRnThgqfPM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=kemmerling.me;
	spf=pass  smtp.mailfrom=accounts@kemmerling.me;
	dmarc=pass header.from=<accounts@kemmerling.me>
DKIM-Signature: a=rsa-sha256; b=uJBdCNL89vNkfalZAWUZPGzt1mmrv+hn9f0xH855yVPovag/qLRc5bvBG94CpcFmeccoJIkbUJQoX5/0xt4//SjSNw759B25x8+E1KnmTbxV7+xmO/jLzJ1CzAJ3Wbq4rphNeugd0zof/uFbRN3HBMtjWgKNl8XJ7pd7/7cU5R4=; c=relaxed/relaxed; s=zoho; d=kemmerling.me; v=1; bh=cs3RjDJKMQMIr1Rr5IrbZp0v5PbVYgN6bRg0yBcHMU0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798397573933274.7009793879488;
	Sun, 27 Dec 2026 10:52:53 -0800 (PST)
From: Marco Kemmerling <accounts@kemmerling.me>
To: Jonathan Woithe <jwoithe@just42.net>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Marco Kemmerling <accounts@kemmerling.me>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: fujitsu-laptop: Fix check for missing charge control
Date: Sun, 27 Dec 2026 19:52:38 +0100
Message-ID: <20261227185242.24151-1-accounts@kemmerling.me>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

fujitsu_battery_charge_control_add() probes for charge control support and
compares the result with UNSUPPORTED_CMD (0x80000000). The result is stored
in an int, where that value is negative, so the preceding "< 0" check
returns it to the caller as if it were an errno and the UNSUPPORTED_CMD
check is never reached.

Machines that have the FUJ02E3 device but no battery charge control, such
as the ESPRIMO Q958 desktop, therefore log this on every boot:

  fujitsu_laptop: Unable to register battery charge control: -2147483648

Check for UNSUPPORTED_CMD first. Return 0 in that case, because missing
charge control is not an error and does not deserve a warning.
charge_control_supported stays false, so the battery hook is still not
registered. Real errors are still returned and logged.

The bug was found, and the fix and this changelog were written, with the
help of Claude Code, an AI coding assistant.

Fixes: 14c8a1451810 ("platform/x86/fujitsu-laptop: Add battery charge control support")
Signed-off-by: Marco Kemmerling <accounts@kemmerling.me>
---
Testing: the same change on v6.12.122, built without warnings (W=1) and loaded on an ESPRIMO Q958: the driver loads as
before and the message is gone. Not tested on a machine that supports charge control. On current mainline
(a79543c10b20) the file compiles without warnings (W=1), not run there.

 drivers/platform/x86/fujitsu-laptop.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/fujitsu-laptop.c b/drivers/platform/x86/fujitsu-laptop.c
index f435371..88252e3 100644
--- a/drivers/platform/x86/fujitsu-laptop.c
+++ b/drivers/platform/x86/fujitsu-laptop.c
@@ -261,10 +261,14 @@ static int fujitsu_battery_charge_control_add(struct device *dev)
 	 */
 	s006_cc_return = call_fext_func(fext, FUNC_S006_METHOD,
 					CHARGE_CONTROL_RW, 0x21, 0x0);
+	/*
+	 * UNSUPPORTED_CMD is negative when stored in an int, so check for it
+	 * before checking for errors. Lacking charge control is not an error.
+	 */
+	if (s006_cc_return == UNSUPPORTED_CMD)
+		return 0;
 	if (s006_cc_return < 0)
 		return s006_cc_return;
-	if (s006_cc_return == UNSUPPORTED_CMD)
-		return -ENODEV;
 
 	priv->charge_control_supported = true;
 	acpi_battery_hook_register(&battery_hook);
-- 
2.47.3

