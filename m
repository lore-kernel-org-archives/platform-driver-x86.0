Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532882;
	b=cWVhALhNetaowrsTsJIPjuhrVOFvPZsQN0FtGlJ7L8JBLk9YyAPS1MJlxBGS8KcXBZCo
	 XRObZXiUHHbVbJm6f78KCmP46IoF5AgynX/yF4LOQyya76+00s8reu85qm2FWptQ6Hqdy
	 A5txzVbTxanHXiL6OTXN7OT8G5dFZE8eGFKC1zmFKeLSGVXH3GVUtIdcFwrhfQ9NHRAcl
	 0NY2klvG4OhKuMggb9z1D6zAytP876XIdCASnL3nScP5hy3jLz5uKxwv/XU0Yim5ar5p4
	 w+8c3zVHqUgM7qoPk1QlhogHWb1r2n6QxpAL4UerLHTQP3KV2xxEQ+mRm1LX7IJVDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=PBDIg7Bu4/otK4Rf8KxlJtF0UXg89WClN41OwiWdnlA=;
	b=OTaIt8ENFTpafWtnAmfOKYxY8zRnJDrz1L6G51O90As/Uyhc8pOopjTzWdwjVSj5w2sJ
	 B8EkpJ5GiIX54nA5SXzHUGavyABm7NPYYBoCV57dywwQEljpR92Fv5ToyynZkCvchegv+
	 Jo8zkGV24Hqn0Z69oo4MR3zARh2R3cAqNVkhTkJ7FhMbX0kE/5Nw9PesxTZ5fgNKPwdJO
	 gjTVzCL9Cg1yOSvqXHiCPw0t+Qo1y0AfOCdZxnbYWDIT4ma9MtOvy+I5BkoGS2qTi+uGH
	 5tx8tbaeVSoXUOW2hO+W1TW3Udt5E6cOlvbJkFzL7ILeYsLfPWhCeVyHpwzFP1G5vUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=HEJKroOw;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B96A606A335
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B96A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=HEJKroOw
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id B1BD62FC0049;
	Tue, 29 Dec 2026 09:27:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798532878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PBDIg7Bu4/otK4Rf8KxlJtF0UXg89WClN41OwiWdnlA=;
	b=HEJKroOwAqpAorZ70tdDV4czm5TLy9/1m5w+XOJU8dJ7FxoyPMrbEDUil3ZyOr758Sea5O
	Faxor5YmmXWPfo/6jnkk9RP9qrQCtuMAwBHSiHp8Xe+ZAClDW0L3EA1JEdVuTDucDiy48W
	VUQGodosy6AC+MFUSM0toupcIXRKfTo=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Subject: [PATCH v3 0/4] platform/x86/tuxedo: Misc fixes and improvements
Date: Tue, 29 Dec 2026 09:27:21 +0100
Message-Id: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOluM2sC/3WQy27DIBBFf8ViXSqexniV/6iqiMe4plVwCthKF
 eXfC3GlVqqy44qZc2bmijKkABmN3RUl2EIOS6yBP3XIzSa+AQ6+ZsQI6yljDEdLBJ7CBa8xxFA
 wSO09GOcHxlDtOieov3fiy+ue82rfwZWGaRVzyGVJX3flRlvdY/pGMcWccGLUoKD3+lDWC/jFL
 afzWiDl5/pCzbOxv6ThP4lhgp0g2g2USCEekG77yAk+13qLsu/xe4qx+xFQnE2ew8dybKJjEyl
 uqBo8F2qaxrpYJVmTAVfuKZSxM0pLwR0ltjKYtdBbJ6UywrFJCzlxq6UGDXWI2zeKICwbmAEAA
 A==
X-Change-ID: 20261222-nb04-fix-uninit-e59ddeacd822
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>, 
 sashiko-bot <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

The main concern addressed by this series is a null-pointer dereference
of driver_data that might be triggered by attaching a bpf program early.

On top of that, add locking around tux_ll_raw_request() to avoid data
races.

The final two patches do some minor code clean-ups and replace
deprecated wmi methods.

Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
Changes in v3:
- Fix returning 0 on error in probe (Sashiko)
- Fix duplicated bound check of wmi buffer (Sashiko)
- Accept oversized WMI buffers to mimic Windows (Armin Wolf)
- Link to v2: https://patch.msgid.link/20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com

Changes in v2:
- Send correct patch (fixing null-pointer dereference)
- Add locking around raw_request
- Clean up names and minor inconsistancies
- Replace deprecated wmi methods
- Link to v1: https://patch.msgid.link/20261222-nb04-fix-uninit-v1-1-3030a787e6d9@tuxedocomputers.com

To: Werner Sembach <wse@tuxedocomputers.com>
To: Aaron Erhardt <aer@tuxedocomputers.com>
To: Hans de Goede <hansg@kernel.org>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org

---
Aaron Erhardt (4):
      platform/x86/tuxedo: Fix null-pointer dereference of driver_data
      platform/x86/tuxedo: Add locking around raw_request
      platform/x86/tuxedo: Minor non-functional improvements
      platform/x86/tuxedo: Upgrade deprecated wmi methods

 drivers/platform/x86/tuxedo/nb04/wmi_ab.c   | 289 +++++++++++++++-------------
 drivers/platform/x86/tuxedo/nb04/wmi_util.c |  75 ++------
 drivers/platform/x86/tuxedo/nb04/wmi_util.h |  32 +--
 3 files changed, 187 insertions(+), 209 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261222-nb04-fix-uninit-e59ddeacd822
prerequisite-change-id: 20261221-sashiko_nb04_fix-73a178d347ff:v1
prerequisite-patch-id: ef110cfe7f70ce1a5029f1bd6c376852e4096dcd

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

