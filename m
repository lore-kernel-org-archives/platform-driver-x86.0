Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.98.171.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950465;
	b=TFaDLARGcJSA/A5/qiU8ooK5xTwQxsTkaOK/CB8irczECiAjE/R2Q15O/sNhlO0iunv1
	 6fcOECLMWBdZLjPiBg+JKEhRrNCq0cwKxKxn8GVbV9JEAztfY5ewPns6eFp+EWbYoHRjT
	 BV8i93icivDz4mnwTLIcsKZ68D58a1d+vThyxifvkYllJTM+WCJICxOuKHUhmIxpxM1lb
	 0X2Bf7FxdvrAQwG+nImT7in4NxvzrgB3mvI7GqQnE20McGZzsW7Eez8rEzL9DAS4et2qu
	 9ssOS8ETLVRK9bo90vJzW0KrhkeGDi/bJoeqev4P/pMxvvV2R0t1v5BREyEJdXiraCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950465;
	h=DMARC-Filter:X-Spam-Status:X-DinaScanner-From:
	 X-DinaScanner-SpamCheck:X-DinaScanner:X-DinaScanner-ID:
	 X-DinaScanner-Information:Received:DKIM-Signature:Message-ID:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:To:
	 Cc;
	bh=6VhW+wOt1nL0jJlyw9Wel3hV6xavYXWk4ernBfa91Rw=;
	b=vjD5vMhtALXGTe77/gwtdjvL1NAGqTsC8doG9J82zzkNotq/GklLyJYkVVqjL7BScTpr
	 zGLzUl04HQZEzIh3onoZ4NYHGRFWl6FKjSDuFwSsXGHgOr8RO65dPUZEvy2f+WoZk1Cy3
	 haZ9mEbtmTzqS9VDzxkIJfXCgUCXPR4oV30sLp6ew0r9WE7U2Ll0pgDXcc+zVkvDEjgx0
	 JwYxlHhuJ0yeLbZYxUJ0uR9rb5vdAjI/JYbW4BaF3XN84d+MPuz4kq08+7VN0IPmUSL5h
	 2EuQ+J3VqgBJg6WsDQWC70a+uHhAYqrioASvVH0N6bna5PFKcd/sZe15RTKQzkcG/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=capes.es;
	spf=pass smtp.mailfrom=capes.es;
	dkim=pass header.d=capes.es header.i=@capes.es header.a=rsa-sha256 header.s=default header.b=pksaUrwk;
	arc=none smtp.remote-ip=82.98.171.34
Received: from hl1180.dinaserver.com (hl1180.dinaserver.com [82.98.171.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988D7606A31A;
	Tue, 22 Dec 2026 14:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=capes.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=capes.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=capes.es header.i=@capes.es header.a=rsa-sha256 header.s=default header.b=pksaUrwk
X-DinaScanner-From: francisco@capes.es
X-DinaScanner-SpamCheck: 
X-DinaScanner: Libre de Virus
X-DinaScanner-ID: 07DF84644EE4.A81E6
X-DinaScanner-Information: DinaScanner. Filtro anti-Spam y anti-Virus
Received: from [127.0.0.1] (unknown [205.147.16.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	(Authenticated sender: francisco@capes.es)
	by hl1180.dinaserver.com (Postfix) with ESMTPSA id 07DF84644EE4;
	Tue, 22 Dec 2026 15:40:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=capes.es; s=default;
	t=1797950455; bh=/XHfJsKMwuwzeFUHP6/Kp/iQtIkaGjTLK4hrx8bCAn4=;
	h=From:Date:Subject:To:Cc;
	b=pksaUrwkDOugLX/LLf/yYQ1mp1B4F3lneNnenlxgEo55yuQOfgMTBp1FhwS1JjQX5
	 QlIQtX59AQ1hRR0Dxc6WPLR1abyxlJl1jv2A6lQMvEZ3zER09B13CapZ4HfoGWQ3jI
	 +qePvKmdzMgXCvA1bZ9/eJv5ZRbC8MBSoJGjwE/w=
Message-ID: <b9f0f494ae511c826e29d1c4f65dde49d2b4dc07.1797950454.git.francisco@capes.es>
From: =?UTF-8?q?Francisco=20J=2E=20Camacho=20P=C3=A9rez=20de=20Sevilla?=
 <francisco@capes.es>
Date: Tue, 22 Dec 2026 15:40:53 +0100
Subject: [PATCH] platform/x86: hp-wmi: Add charge_behaviour quirk for Pavilion
 x360 14-dw1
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
To: hansg@kernel.org,
    ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
    linux-kernel@vger.kernel.org

The HP Pavilion x360 Convertible 14-dw1xxx (board 87F4) implements the
same battery charge mode interface (GBCO/SBCO, WMI command 0x2b) as the
Spectre x360 boards supported since commit 929433336e0a ("platform/x86:
hp-wmi: add charge_behaviour support for Spectre 8C15/8C17"). The SBCO
method in its DSDT handles the three values the driver writes: 0x00 for
auto, 0x02 for force-discharge and 0x05 for inhibit-charge.

Add the board to hp_wmi_charge_control_quirks.

Tested on the Pavilion x360 14-dw1xxx (BIOS F.56) with AC connected, by
the change in the battery's energy_now:
- auto:            +1652 mWh in 3 min, status Charging
- inhibit-charge:     +0 mWh in 6 min, status Not charging
- auto:            +1513 mWh in 3 min, status Charging
- force-discharge:  -993 mWh in 4 min, status Discharging
- auto:             +670 mWh in 2 min, status Charging

This patch was prepared with an AI coding assistant (Claude Opus 5.6, by
Anthropic). It read the disassembled DSDT, wrote the change, the test
script and this description, and ran the test on my laptop at my request.
I reviewed the change and the test results.

Signed-off-by: Francisco J. Camacho Pérez de Sevilla <francisco@capes.es>
---

Notes:
    Tested with the mainline hp-wmi.c plus this entry, built out of tree for a
    7.3.6 distribution kernel (devm_kzalloc_obj() mapped to devm_kzalloc()).
    The patch is against pdx86 for-next, which I have not booted. Whether
    inhibit-charge persists across a reboot on this board was not tested.
    
    It touches the same table as the "Add charge_behaviour quirk for OmniBook
    Ultra 14" patch posted on 2026-11-12, so whichever is applied second needs
    a trivial rebase.

 drivers/platform/x86/hp/hp-wmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index d4b840bf8..cae700fdc 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -715,6 +715,13 @@ static const struct dmi_system_id hp_wmi_charge_control_quirks[] __initconst = {
 			DMI_MATCH(DMI_BOARD_NAME, "8E3B"),
 		},
 	},
+	{
+		/* HP Pavilion x360 14-dw1xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "87F4"),
+		},
+	},
 	{}
 };
 #endif

base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

