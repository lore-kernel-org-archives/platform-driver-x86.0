Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470720;
	b=mX6BcBtbOWXlaHmExWHyx13xz8F4k6YEeV2SmZhD3lNWKHzm7eBdPWwr11WsTAVKOhRa
	 36hfsK1GJd7NX6WSHcP4ujgzNXv963ap+5Prv74hA3mb26SOvhv5nENyEcsYY9BXQXqKK
	 f8MpnQV0JFY7wA+1r0LVxC8eOkiHvP6aDV3TyUBHAdQLZbpFfqxyDdIzdXnGQiCcMldTE
	 4pvmiXzjsizb7Lk6m6qFIgoqukp92CH1EAkl2QZeV2oh30ktoPu68WAAIUKII/4OOKuTN
	 fpbsYuuXEsZxsvy4K9WfLacYg3hO2OO0ZI9Xp28SvM6vpSn16ISgPzNYhqJcPl74ojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470720;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=b1yeyYC4zxhKGe5b/dcdwIKg5p5rTviLFrIzaDNdrZY=;
	b=FXUMSe7mpFYIWupNDrj9unOearnWvwnLftVcOiberDl1hBfxZ/GJHNr/lPSjkKkCLX5M
	 dXe3fdtOBQVgcg+R+G4GOuvH0k7JG6ryAWUK2jRq8DlNUMhgL8nIU9oGHdXIq8tBU/JHw
	 TUZtcbOPOEXRNmQc0ZWWou9MQ4fD8S69aH/TJydJSpYqOfGZ2UvqAftmvB4ZnK6inl2Mu
	 34tM3tmL9rsIgKIHHpx0/J3gOrw8y65fiTpf2rNi/FY55ifzq0soU2682uoOXoIFXKiox
	 O5/SYIyDDWhnawfH147E68cMBzrE4e4Io11+OF25PcLl/9yjSAEbNoqDKXUWvilOWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=eqi70bo3;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387E5606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 15:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=eqi70bo3
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id CD39F2FC0049;
	Mon, 28 Dec 2026 16:11:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798470711;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=b1yeyYC4zxhKGe5b/dcdwIKg5p5rTviLFrIzaDNdrZY=;
	b=eqi70bo3gJQh3gQzxPoCjUTKZxEzZosMiHNmbJX3L3DjvBbOrimPlp0siQFuDrEPLyUGyl
	MyTqFEiBVbQ7cktpzaaPJ/CstdDHvcmdXWT6Ss0tppbGCcY5T+UWSYJaLBm71CEP7ZqqTV
	gkroRmWc1biJRgm2IgjHh7FziLPEk+M=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Subject: [PATCH v2 0/4] platform/x86/tuxedo: Misc fixes and improvements
Date: Mon, 28 Dec 2026 16:10:40 +0100
Message-Id: <20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com>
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
X-B4-Tracking: v=1; b=H4sIAPB7MmsC/3WPy27DIBBFf8ViXSrzMsar/kcVRTzGNa2CU8BWq
 ij/3iFedNUdV8ycM/dOCuQIhUzdnWTYY4lrwsBfOuIXmz6AxoCZ8J4PjHNOk+slneONbimmWCk
 oEwJYH0bOCW5dM+Dvk/h+OnLZ3Cf42jBtYomlrvnnqdxZm/ufvjPKqOhFb/WoYQjmrW43CKtfL
 9etQi6v+CKnxyHK8L1hg3rY/wpgn0PAaLFliV/ruYnOTaSFZXoMQup5nvAcJDlbgCL3EuvUWW2
 UFJ71DhncORicV0pb6flspJqFM8qAATzi8QuspTX9TgEAAA==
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

The final two patches do some minor code clean ups and replace
deprecated wmi methods.

Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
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

 drivers/platform/x86/tuxedo/nb04/wmi_ab.c   | 276 +++++++++++++++-------------
 drivers/platform/x86/tuxedo/nb04/wmi_util.c |  77 +++-----
 drivers/platform/x86/tuxedo/nb04/wmi_util.h |  32 ++--
 3 files changed, 185 insertions(+), 200 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261222-nb04-fix-uninit-e59ddeacd822
prerequisite-change-id: 20261221-sashiko_nb04_fix-73a178d347ff:v1
prerequisite-patch-id: ef110cfe7f70ce1a5029f1bd6c376852e4096dcd

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

