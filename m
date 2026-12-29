Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543296;
	b=IwONa3cabcYssQdrN9q8UrULYmGDLLGJuCE8bUCc0uyY8QAafVTk0UWs/HZ6YPMxZ8zu
	 Ryrrfz569QPLYtRCHdt2LcFTPVOlkXjalckhSNrBYrvq3ggB341DGpxJRx16MaGC0TddR
	 dvkYCHoXo0ywzCs99zieQS1SC1kA8+XttkdZNCHzCcHPg+55Dx8u27TnMt4AN1QnRgBNx
	 brCbeuqMzo7n//Lj/jDBMob/1pkOZRNunVmBdyjc3tSMSgyopy0sPKBPL4yBgDJQ5MM8E
	 vQqnFBgcgeOEJY+dfJrrel+tPQRqSIarbAa8apjOK8RSeq9HZGaPzfdXg28Z9pA7SUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G7ze4YGh9qjP/GibtTyIuU+ftXqQZ+dhvYT5tR7SfDo=;
	b=BJEE7a1ifgfUnAsh8EzxHIE9HCdGs/8/xP3IHZaU9DG8BbW2a4xg3XIfT6385Xd7Q3gX
	 DvoihNR4S0/C+fHNpgcc6hi/3Je8y7sTPMhS+F93SHrrjpGft55PBuNC1GPVojJB1AVTo
	 ZlkB1lZq1q+w88E3yyHyZKXu+X1WJsKSgAep38HjEQUE/mfnxZH1maRpsFxHZD+aUQze2
	 ouIKCvtLTKRQC+o1NJ52pVxpxlW9Dp3a7kAMVjZOPc8BJJTCEUAC6e77BH+Nxi2RMX8GU
	 Mfj4v+qU6Ob9rNpltN6x8WYcHxP7IqaJNU2NahM6mQiDvaAggr41oWcDciQZoc6i78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjShOBM6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74E0606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjShOBM6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2023571f8f.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543294; x=1799148094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7ze4YGh9qjP/GibtTyIuU+ftXqQZ+dhvYT5tR7SfDo=;
        b=RjShOBM6aUPuLvGgNyF8rubdaE61KLlyzLQT7lyePjz9BvZ2e0IOKyYqkGGB4oveH1
         Wd7WCqIFxjZZkwZQwbz367hFIQTdOxiPovKNSta56yOZTSnq8o/4uejzkg0XhM35CEJQ
         VeKj0nJbgyl84SLtwkUmBBSzl4zni3rQ09+5I3mB4pvKqs9n44FiEq5PMGPZ7xnhTTEc
         fOrkoqCtQBHvxonaiNykO3vOzOGfF9GQgsNCCLYn80jkAgVD3zZTMq0w0o+9XAMpmBfX
         zh17nXryAX11FwPhBcav0WuRypeS/p14Ln65c54kOgDKxRyZ0dFJtoSOUuphQyq6pR0I
         s0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543294; x=1799148094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7ze4YGh9qjP/GibtTyIuU+ftXqQZ+dhvYT5tR7SfDo=;
        b=cIQyEoB3kRGo5PRi2Bae/KU+n6Ylz76AlkPyJQJ4nLpQdPye6AecLON4GA1rNzot4z
         JFhU/BVaGT+t0O3GcdmN5q7TyA+6rPjd+iR9FaRJ8Mjtpty/2otfkJ+aNursyUCwGvc8
         N214nQZKO8ocGfdIexU7/XgcD8zy/N+m/YiQiPej3yXlhwmC596Gh4V4tCvqlJKqre0y
         WEbg1ZMR/T7VRz49isa1x1UfB7wsy7XcpSyD51oY6LTNlxaI1JHYbr3JpqNkdMG5o8bW
         tyhog0C55SWTafZM352xkIfcKKLL5jru7fbTmxJMp7NdSk9Nd3qpVABD84R/tHcVIBSA
         z3aQ==
X-Gm-Message-State: AB4q+uHzi7a4SwkSAMeHOpT3Orw99iQdKBGvefa9wtJmaFdHgSxtZBjw
	5e24vTZWEfQBY08jcpPpB++0hi7Rgv1/H87kLXjnby8GxXwdKu0ek0p3
X-Gm-Gg: AZFdTZfSW56jkVJ8oy8E9bF3Tr4OwMWbaMLHZeXgyo9wpkmxUFE8j/lhCxV8sXZ6pXn
	T+N1hoou2cq77SguKI0WWBToc5tw71B5f2sIi0sg2NLbyFLPGiLgAoMzfFaz7ttDaf5NAtYSxgz
	OwnMLeJ189zhQ6t1wTEPXILJKD2hL/nSOA0w1d0ucBoNVicqHbABJjLrEzP6A1qvVKhiqePplan
	vaq5V77RaRZw9jnqslwNQfL1sHIpVBhvSJLrOh1khTF2p2GAHc2c+IrVURPnaTxDjJB6UxSyBTy
	jGp5KU987Rad36HvFFjHDmjtfpOZJvibsyIjJWRN7fMepyLAq8eSLM6Y0yOIgnayeBpTlSRZQva
	EA6hF4v3SP7G5CwkOs4cJQHdyQhthmUGxoRwl9vkMqspiBMctMDiuJQ829XQZz5QsAhLCG3O29w
	jZRoQN9vCuaSCBNGVp1pCRwdj00du0bM9dhVyT4hE65ucbI6qs51XG2GFJarqWOluIorEcxYr4/
	zyNZabS67bvc5fx3U7Qu+Qzl4m3yrsHL/4wGfLvr94ED1FQP0nNt2LAabZ0zs2lXrE+Sl2M1u2E
	4xn4+dl1YskA8c/SDcDYvOv/V5pbybbW/6Oo3b1aKQEn6W2JieTzO1dUbwxaoNFs1MWBsUmIJUJ
	b3/UNlegumz+ycptpO7XzFAFLmflCBF66WE0=
X-Received: by 2002:a05:6000:2507:b0:4f1:6f23:28d with SMTP id ffacd0b85a97d-4f16f2303c8mr6715555f8f.5.1798543293699;
        Tue, 29 Dec 2026 03:21:33 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm42151561f8f.52.2026.12.29.03.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:33 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org,
	andriy.shevchenko@linux.intel.com
Subject: [PATCH] platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
Date: Tue, 29 Dec 2026 12:21:20 +0100
Message-ID: <20261229112119.738412-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

GPIO controllers are already registered when the tablet driver
attaches secondary software nodes. Setting the secondary pointer
alone skips software_node_notify(), so fw_devlink cannot resolve
the supplier device for GPIO references to those nodes.

On a Yoga Book X91L with the two actuator clients described by
software nodes, both probes remain deferred waiting for INT33FF:00
and INT33FF:01 even though both controllers are bound.

Use device_add_software_node() to notify the software node core and
pair it with device_remove_software_node() in the existing cleanup
action. Keep the node group registered until all nodes are detached.

Fixes: 37e586675993 ("software node: add fw_devlink support")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
This prerequisite is separate from the Yoga Book board descriptions.
The two proposed DRV2604L clients reproduce the problem on an X91L
and in KVM. With this fix both bind under normal fw_devlink policy.
I also checked a simulated Cyberbook T116 GPIO keys path before and
after this change. I have not tested other physical tablets.

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 drivers/platform/x86/x86-android-tablets/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 5cd200489ee2f..54b75bdc60ff5 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -378,7 +378,7 @@ static void gpio_secondary_unset(void *data)
 {
 	struct device *dev = data;
 
-	set_secondary_fwnode(dev, NULL);
+	device_remove_software_node(dev);
 	put_device(dev);
 }
 
@@ -428,7 +428,9 @@ static int gpio_secondary_fwnode_init(struct device *parent,
 					     "No physical device for ACPI GPIO dev: %pfwP\n",
 					     fwnode);
 
-		set_secondary_fwnode(phys_dev, fwnode);
+		ret = device_add_software_node(phys_dev, *swnode);
+		if (ret)
+			return ret;
 
 		ret = devm_add_action_or_reset(parent, gpio_secondary_unset, get_device(phys_dev));
 		if (ret)

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
