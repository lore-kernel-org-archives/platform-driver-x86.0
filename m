Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522179;
	b=nPUW4F034YP3hZrML1H+1yDUFuHTJCfA/xDBTWIkkCEZhz/H790VGAuZWEPeiGGAzLkL
	 flGvh4qFNqVaR2V6zDkBbApq3A10mL3W1Cp7xY+AmKuXkAXphOZ04MCObxL3lBHo1DqKa
	 TKQCaMxi7r2p4CYiCisJHNdqSXSCZt3gVk2HVUqCzAq0bsgaFkfPHS1JP7vdte0PlV1WM
	 DNyzdDpiNpa2cBfdcNbT/yYyTIpaStuEvuAiQyqcUlB8fQLnHxWY0e0zZcNc2io+Vwzae
	 sjhsDiDEImf8s4/4gQhS7Bt/115gEeieAOqH/IzbwovVWRpZhA4ji6xgHWbdRqBoFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522179;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=p7W+bqXXRwMg/DYyFzD+7scf34NcFWueeTIvu/iQuTs=;
	b=jHEGDjYaoTj3ICrqsI8a88TzAy8ygVOVx6fnf8hbS81ZY0V90PP8qOUvpj0rzL7h9LuS
	 9AzexxkSqRKI2KD7dyeDxvb9neFDaxLYoiROLK5ZS1XubQdr5xt2qv2t9yjrYxzRCR04Q
	 LFyHamTyC4I6MtZmAqYvDGjVtdocZxVrjlr2B19Q7x3KAqJ3nRW9lA5t8OOMFcUlioS1H
	 GidzCs+ftcUOfTA9onVGQbLvUES0Qk6RifDdWRxREynF6QdqPygPqul83KdZnjIAfGnH0
	 r7sCGlrHpWlmfEp08VNKGTQGl9kCAyRD6qPBqzVrY+EUfASiQm8bpI2Jf7HLQ1IuSyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=N55cGSue;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13B5606A31F;
	Sun,  6 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E13B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=N55cGSue
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb52cb5;
	Sun, 6 Dec 2026 09:56:14 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev
Cc: ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] platform/asus: Fix ASUS rfkill callback and teardown
Date: Sun,  6 Dec 2026 09:56:11 +0800
Message-Id: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24910e68403a2kunmf67466b69936e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT01MVhhDQhgYTElDHh1CGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=N55cGSueHTwWMA/GzlYwq8Zz2KshcE1Zw+fFGGgj3ztv8/ALnaAu+zxkt6Y9FPsnd3WObm+vxEoJtPoChVEXrDQYL8pLjP3+rMUQ5k664RPmDJf8pjsEwbIeG8sDEoqbE3XGa5tffoLnppn4eg/tztU3s6dT3DUVfQLCFpQOSO4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=p7W+bqXXRwMg/DYyFzD+7scf34NcFWueeTIvu/iQuTs=;
	h=date:mime-version:subject:message-id:from;

Fix the GPS rfkill callback context in asus-laptop and the lifetime of
the rfkill hotplug workqueue in asus-wmi. The latter keeps WLAN rfkill
notifications working when another driver owns the PCI hotplug slot.

Tian Xuechen (2):
  platform/asus: asus-laptop: Use the GPS rfkill callback context
  platform/asus: asus-wmi: Fix rfkill hotplug workqueue lifetime

 drivers/platform/asus/asus-laptop.c |  3 +-
 drivers/platform/asus/asus-wmi.c    | 47 +++++++++++++++--------------
 2 files changed, 26 insertions(+), 24 deletions(-)


base-commit: fea9dfe6c4d93dc3f4b4b3534dc25bf283eaef08
-- 
2.53.0

