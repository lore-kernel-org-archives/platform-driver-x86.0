Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082275;
	b=MpFz70jCSkwM8USiRfGecppChiWa+FBjf8kRRP+Mj6nXJV+9anLQAjyu+IkLbKTRDFHY
	 qP5EedizDr8PsyVIPl3xJE10gTP9v1OCCgpUqRBEbnTne9x/mZTjeFmn6QA+r0KnccSat
	 4rQmJ1Dxp5aLWX0ObFXQ0lfAvyQxzwL3AnLB3iucdgYoWTW8WZAtbzi3k69ui5msQmIF9
	 yGqX3wBsqQQx840h4bjQiotuHi4P4dLsM3ale8TrEv9eBhQ+OKhbNxxAfoLv+JcaB/7pu
	 hNRguj8tLa5qfuVY6vjwKKIusIlkUyoVL6gnn7JcdbUobDb9eMMptv0FY7q6stdtFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082275;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=csBdUcDqDSfBowvQAcP2OC7Dv4RZbBIAO2wTY8vXFTk=;
	b=VJv/Qpoi9XU/zrw4DA98YlYqPpL7uCBq4Kvnv5kxv9a9lha93gMVIPabZp46tykr7850
	 bV4TM00gtl9OzqY10gDiCe3uSZ2eG0uksdS0EH2jRmPCrufKq1av7comNmdp2MRPc07Pw
	 WwGP/lPs9/yZ14H5PPGtDlObwLlUABImO2v9hzfmssGz/FqtkY75k5IfwCj7sKahu+RYB
	 Aih+5ZlEH2ijWefAUXl5GZe5cD59rSVyb4ci/I8VDZcnQnujPMcxDXi6DOPoSl00BjX01
	 IF6o3hg6c+ULZPrnGl5Xt1hitZJuGWsGUOukk8CsLk2aCAwf/AwpS0okURe1zbMJBgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FXxhnN3X;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1725B606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1725B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FXxhnN3X
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:7168:3a4c:c0e6:a2a1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afbe2ef;
	Sat, 12 Dec 2026 21:31:08 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH] platform/x86: eeepc-laptop: Clean up rfkill on hotplug setup failure
Date: Sat, 12 Dec 2026 21:31:05 +0800
Message-ID: <20261212133105.1299970-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26a73422703a1kunm3cbb41de11cfcc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0JPVklLSE8ZQ05MHR8YGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUxKTUNBSBpPGEEYSx5NQRpJGk
	pZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=FXxhnN3XeMs906mFOI4DF8MMFWmU/mVo6T4iRP2i217MvyubYsOqYN17IKeWr2Mhs/zAiEnM/J4eIS+6Z4X2SnIj0QRvVWk2hz/VOqiidekhUkYDQPbDqyhirzwyxiTbaz49C1kfG0ZVG9U1XYLqrSoxQmsUK18vZZeHgsRcmc0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=csBdUcDqDSfBowvQAcP2OC7Dv4RZbBIAO2wTY8vXFTk=;
	h=date:mime-version:subject:message-id:from;

When eeepc_setup_pci_hotplug() returns -ENODEV, eeepc_rfkill_init()
still tries to register the ACPI notify handlers. It then returns
-ENODEV without undoing those registrations or unregistering the
rfkill devices. Probe frees the driver data, leaving any installed
notify handler with a stale context pointer.

Run eeepc_rfkill_exit() for every error returned by eeepc_rfkill_init().
The per-radio checks already handle -ENODEV for unsupported radios.

Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 drivers/platform/x86/eeepc-laptop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/eeepc-laptop.c b/drivers/platform/x86/eeepc-laptop.c
index 8a640c25830a..b9e773849495 100644
--- a/drivers/platform/x86/eeepc-laptop.c
+++ b/drivers/platform/x86/eeepc-laptop.c
@@ -873,7 +873,7 @@ static int eeepc_rfkill_init(struct eeepc_laptop *eeepc)
 	eeepc_register_rfkill_notifier(eeepc, EEEPC_RFKILL_NODE_3);
 
 exit:
-	if (result && result != -ENODEV)
+	if (result)
 		eeepc_rfkill_exit(eeepc);
 	return result;
 }
-- 
2.43.0

