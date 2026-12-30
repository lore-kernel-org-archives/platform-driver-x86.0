Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650113;
	b=I3pB8FhWd9vj6MBM+nY5/71KFXvTlMEZ7akw4+R/EeJWOiuSCaIchkG4m9SwPNdzutRx
	 Qw2IaIXOKEeEDfZuYz9kC6cWWm7pQrOR4TPFCbftHWA+dtCZY1GBKphny38hqxlFVY5Fb
	 1CZbcJZ6qdluyOGsFPwkh3ua5VpbxT1rMAR1gDE2OG6ML9FtyC8jn1IvPd37FrydyvW5M
	 7Kx60ObT/noWVoaKi6qJzZH44RQ19/9jnwRdv9RQ4JmxC+kW3XvnC3ctEHM1I+06FRGj0
	 J6WtqQK6oLtZcL5W7Rvws28u30rYLwRkgAA8z0xGKd48Nh9Ea6aIYqC9EO/+qzqRsiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34Q3I0oawu7NCIhMERpacj4a78lWB4Fc/QRiIcy2CHM=;
	b=S4wh6f5fl+xtWJ2bY5ZWxBsJgt99bbsztjqOHaVfYb2NjYrEbyedUZU/tvHZJzJ/Nbwm
	 P4lJ40hlfi4BfUXjvM0Zku1Y45vqH/gMOPhuyr8wVDiy1cXmUa/8rMmGXysFQ+r+V2pyK
	 hQ4R2eu3HB0U4hZcdoert/Ei7Jxf7bvBSiHl118zhCXQ/nRcizMUStcHV1Hh3m/WgUN5D
	 5gVMl2LfBYvAEmP8xDazlvBckP0e3aVgMSk83XvPWlZAslosJCetfw2YFuwxA30G8utT4
	 jLYxiocpTup3AIYxKeO7WlNScG5THXIawaYfLLHkhXbt4yaT/3tpH+t5+XaqBFHBMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9GL6vrf;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE69606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9GL6vrf
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4774255a91.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 09:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650112; x=1799254912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34Q3I0oawu7NCIhMERpacj4a78lWB4Fc/QRiIcy2CHM=;
        b=f9GL6vrfrQLLhgMpOQAOkblcfrWZUt16wJkAqffn4BewhGSiskA131liDwIITm5uLK
         iQy5vTY1WjCEqHSRjyR8CAKj+0mDt+M3q/YnzohzpXNshk6+W9ayOw2l3OguiX3USguC
         2Ut+TN+EN2XtPBSj1rFj/qOSg61v6xt/yNFm7JtZ0BehC9i+VHVMRWuL5jzzKfQkl69V
         9OjYIca/yFHYGRNDJ9VRzCdQm+zsb8xAfalekesdKk3sYfB4lESBLRG2n8cOT92azAIJ
         FWGlBNc47O7AMAohGRkWYfCGfDgOao9IWNYtX5cSf0Qt2I5WA9bxHKHNMpRQ4x0oEXJU
         9aKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650112; x=1799254912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34Q3I0oawu7NCIhMERpacj4a78lWB4Fc/QRiIcy2CHM=;
        b=wC6wCEba15bO6FVLvyUIGRNEorGLhw2GHzI0GRlUDSE7Y2/MNdO6Fkp40s7JUiwQea
         BnAYM8V3ylOt1XFjcPEabyU3utRNr0rYG9czF6wwgxuWxjIp9wh5eCnVgCdvqXLQy9Er
         LICNrvbMUg5DLxZ4Bmyut1xfN3NQbwEYORbXDDIt19XI4Fi5beExXvV78hMhUzjpx+oG
         HYO9p+VpOqi50KRB4bbMp8YmMjaE+elLmMKzARBn3EL6rSIYzOWNhAgehi1RfPZENsMM
         qDAmUERSKA0rtZwrK+t1DAbIz2kXX1SCXbGDKgmIFjLE87WB8EbMlSmlnG/m663hjwIC
         4yHA==
X-Forwarded-Encrypted: i=1; AL+hErFCFaf26xs2paIzkTgS4mSxidYUi4MjxDlkh45cUd+JZh36hQ0ASWKw03pcIxnp2tpByqslyHTdIWaWNGFdA8d+tZTS@vger.kernel.org
X-Gm-Message-State: AB4q+uGy18lWAv9WkvmH2ItSld4Xxatv63t1xqnmhoU2LMXYGQHBbNvL
	wgNl8nlG71hw1bXp3zQnNcvE+L/3gNHZd+FPOZOs8pOS1ObTyn6+AC9L
X-Gm-Gg: AZFdTZdZnIq7QkIqDx4kkT8BZu3g73N7wbLafB95Ja0bWNqrpn8Hx2309NXLKO1WfDO
	Aag361G5ok00cgBTeTWnMNIC1j1vqwIzimq3T/5wcssA6S7SCSo2IPvF5wqEYLX7ME96xrK2g5r
	DFlP5w6qKprczd0T/asliWpXg9KTR0JXjQr802hSe4yqe9DUqvhYx83lbeba7/HguUKw/3HHGiy
	U+pM319WY80LdotQ3fk4seo0tkMMfpuHQgyBDvVSQwzZbd7dPME1wAOecPHQcx8st/G74WEQlKk
	o2+7HBhEl2IWdzs9Sl1FSTHL8ZWh6WkhixCBbQX1QEqR4RJSPhOlWD1OmRKVsIuiJvyXVUvqB5s
	Fxc9WocbMIMX6fcID+7oyjfH6HYVTDWQQZdyoKa27D10C2TN0SfLVU7p8cjY9c/e8vcZEKKJgpD
	jzNpXcGVpvozFGvxrBJL1dZUvvyUH4GaoWLHUBIodK6bxuBD3wHXW6Trw1rkbwZnX2naDG9DYiD
	JKyxjt1FlzDnfmm5wyrqoKhAFpZsVYsGmei98ztCuybMktCiAwIg1Fo+h1RL48lb/ykgSicpzDp
	Ou4rEqhYbO/szjhg3FBUhXxhpyRC/f5esO/DUBgl5gmaGN2bC4YMd34=
X-Received: by 2002:a17:90b:1c84:b0:3b9:edda:ebb7 with SMTP id 98e67ed59e1d1-3bbbaeb7b09mr22905280a91.7.1798650111848;
        Wed, 30 Dec 2026 09:01:51 -0800 (PST)
Received: from cachyos-x8664 ([2001:f73:5b20:3500:336f:6cb1:7d7c:24e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm18045461a91.2.2026.12.30.09.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:01:51 -0800 (PST)
From: kero22 <mega5575@gmail.com>
To: kuurtb@gmail.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	Dell.Client.Kernel@dell.com
Subject: [PATCH] platform/x86: alienware-wmi: Fix legacy AlienFX runtime LED control
Date: Thu, 31 Dec 2026 02:01:28 +0900
Message-ID: <20261230170128.5818-1-mega5575@gmail.com>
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

Legacy AlienFX LED control does not work on an Alienware X51 R2
after the LED control refactoring.

legacy_wmi_update_led() initializes legacy_args.state to zero
and compares it against LEGACY_RUNNING, which is defined as 1.
Consequently, the runtime WMI control path is never reached.

Check priv->lighting_control_state instead, preserving the zero
state argument for normal runtime LED operations.

Tested on an Alienware X51 R2 with BIOS A12 using:
- CachyOS 6.18.68-1 LTS (GCC 16.2.1)
- CachyOS 7.4.0-6 (Clang 23.1.7)

Both the front Alienware logo and side LEDs respond to RGB
changes after loading the patched module.

ChatGPT assisted with source code analysis, disassembly,
the proposed fix, and drafting this changelog.
Hardware testing was performed by the submitter.

Fixes: 21cc9dee7d0b ("platform/x86: alienware-wmi: Refactor LED control methods")
Cc: stable@vger.kernel.org
Signed-off-by: kero22 <mega5575@gmail.com>
---
 drivers/platform/x86/dell/alienware-wmi-legacy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/dell/alienware-wmi-legacy.c b/drivers/platform/x86/dell/alienware-wmi-legacy.c
index 4a84a2f..906a2af 100644
--- a/drivers/platform/x86/dell/alienware-wmi-legacy.c
+++ b/drivers/platform/x86/dell/alienware-wmi-legacy.c
@@ -31,7 +31,7 @@ static int legacy_wmi_update_led(struct alienfx_priv *priv,
 	struct acpi_buffer input;
 	acpi_status status;
 
-	if (legacy_args.state != LEGACY_RUNNING) {
+	if (priv->lighting_control_state != LEGACY_RUNNING) {
 		legacy_args.state = priv->lighting_control_state;
 
 		input.length = sizeof(legacy_args);
-- 
2.98.0

