Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308151;
	b=qipZG5sqT105CimzzTCz7PYxm7Kcsy3LChQ/6blEDt6fGVAtaxfWZzv6hyuElhZEre40
	 ZY4PzaxB7GOn+HI15Kvpm0KQR0FG3t/ZOXIBdc0AL/kW/ec9771wdRBMwFVJMsFIS0Xkq
	 GcdpAL40L0e5HlA8A6CE2BFT0wvsxWL0prEz2JPA/zeUhVIfUPwD/lecTA1C/jVIelGmp
	 FBkJGLXRmrrfs6dA5+nyQQ4dnLhUQzzITVXBIB4huYX5tw1c5n/1bJrB2eoGXzNTCGStA
	 yCR6Mgi45kCdqCb/uOQmSjk3el7pqIfXyTshMgLNU8iDFdB8YoEAnBvjRdAzwYV6pXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308151;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EwyVIlLCke74U9KQ2fuzgIpQCxkZtfA0QmHYwiRGX4E=;
	b=JEUdwIyqLHyMBA9UGArKDPHBxdsCvlhSpcq5av1P15Kqx6pXFAznPPu3llQR4ogRO81U
	 TEefHoMPMjskrDbWf91h44050SXx3726O9ivbToESFAM/1axpHBUlPZNyVgUh5uQlBg0J
	 xVogCFFGdvKYKdSvFo3+N8isI9l8aCs5JBvJ9FJlJfqyXPTJXRXT5sy4UV80iiKDvtpvj
	 KtW92teOqgYVQo8OnqBpOP+iCRLM6H6PmHC72lhlxTGuPSoh8qnGZo0qshjQpWiGwKVbM
	 cJt+3YLowXC0wqSzyLJ/2sQB8OSydZFFT2dJdFrgD46ObCNti1wSS2a2kr6SWsVwEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DoTsyUeJ;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BDF606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BDF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DoTsyUeJ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fe95096;
	Thu, 3 Dec 2026 22:29:01 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: luzmaximilian@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 0/2] platform/surface: dtx: Fix cleanup ordering
Date: Thu,  3 Dec 2026 22:28:58 +0800
Message-Id: <20261203142900.917411-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa23c4f048d03a2kunm90b9f165abf1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEsdVk0aGR5CQ05DSx1DSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=DoTsyUeJI/gqlT9CW9YVmAD71EzyfCGz2lXHHY5HlpiPyAC4K7+iLnmJ241LDFRnf7w3RT9wpn5jx8IpmzfvENmgjwzo1mxzZE3BpfW304QsaTUFk/3fzUTlPgPnZ9F/1dBVxYFNVa152kNCak2u4NKogGfsPKMTfA02Qb5S3sY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=EwyVIlLCke74U9KQ2fuzgIpQCxkZtfA0QmHYwiRGX4E=;
	h=date:mime-version:subject:message-id:from;

Fix probe rollback and removal ordering so notifier and state work
cannot leave mode work queued while the device is being released.

Tian Xuechen (2):
  platform/surface: dtx: Fix potential stale notifier on setup failure
  platform/surface: dtx: Fix potential work requeue during removal

 drivers/platform/surface/surface_dtx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

