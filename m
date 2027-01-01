Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840291;
	b=1OT1HBcjGg56Wbm+RaX22zZHep/aDydYqRlxYMZVGmHDMi8NSvQgguMh6VP7VoDR/6C2
	 mrQcfBLBzGqWqp2eoRJrm6w6Kibo0qFVo2wFCrnJ3X2pQGIjhC1tg7K2APskHOb3rvUEK
	 UoZX+610bgBWyn2jZapz8mwwqkeEyfqelloRFIxAxy9yotwj9kCjImhxQuK+zAZwoQvuO
	 s8FOWVmmBWwa4jil5bSTt/+OOihd8zJevJJGg4Hmx4v9ZsIprWUdhFdYbsL2gipzDDuY5
	 RBP5hjQBOsliMVRlHjBKsfhlqRoyavrkjlgdJpANxCpeJLN3HGpWBrh1vTb0vWxqWBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
	b=3eNQ8aQcN9F1qj0e3unUOkD7DQA/gRAewj5ZGExiGWBiIXD4yS7cvLkblRGIjgFRHOTc
	 gtNcJksjReWKu/nhuFkC7QgQuB7gR9YmUrvWGZip9G/65WCtV4DtswKvirIqIIhOtn6bc
	 r3w1wymFg8PMvOiSxdpwP600cmr9qBwq8QmfqykT9+goKXTYfP72BtpymYBOt9XcUd54P
	 qe2oItGmEXERSCRM0WtR3N7jV2kICB2+1D6yVisUUS13A3NjS/NWgJm4CqkMIh5UVLg0L
	 5ZnNt2RcuMXzIr2EsfxGuRxcQtTPmZmpp5QKAOEUym8l621EOKevDG3w5RE1RwePiJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5d716t;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8124B606A687
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 21:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8124B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5d716t
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f154008758so4887600f8f.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 13:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840290; x=1799445090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
        b=xg5d716t6ysOM0oukithGjGKsuaJl6U5eVIf8nD1UAPO29kEXSnxeDrkgqhBzmPabm
         s5ymGTxY2LSXq2mmZHwBJKrTCO2qcPcJ0W+87+Z3HiP/1Zlg95aqYjm3DI4RtFWF2Nia
         nzQnYvp4ySA85lNyEaRHEfZV4x8ekd2uvizBt7DN8XsBFGTgoSrassLWLQR7Q0mkxTk6
         g1BEx5jq0OOxLOm9Vej2ECASiqbHGPYyyxt2IBZdhc/Ub0waDA60f8G+TOK/1jRyP+IC
         js8Peinjn+EcrIVKb7x/BtoDFqJcKa0B7RMmx0e+EDJTlBI5oJiyrhexBjw/67+vuFWF
         C5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840290; x=1799445090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2l3z2yGZkf109qiF+aZ4u5bHjNFH/IAwBdqVXyCq08=;
        b=xlPvJijMMJ+XMxiwd/RgrnsUFJXUxWXCz3k+nRiY4JRHGZr9Pd9u5T710mDs8P6f8R
         pHDhDezXIvcWXK+1QXKIUC8CVQCPfMPLO3X4gfdw0DFMpPPzv1KDjrH0JZ+DtRRowwDx
         RskxjSf94N62sSLw7T1tyFAJjLlotg7Amt83GVP1FZkFdChmUGS3CR8tWQCIEMbN+zuo
         qDYA56K3C4vperOE6z1MlnjqnoNLH1yxyFU8Sh0d+r4tIq4AcnHO7/CVRgeYRG7M87K9
         Ui88CzKAHA09lkaCmM7FkUf1TCsexdNWHDxTmgTvq/Fju9I9wTT52R7sxNMq3yUeuAws
         ijfQ==
X-Forwarded-Encrypted: i=1; AL+hErH6o8dSnzqSzSHOoJQnMoBTFTpDGxlnEveyTgEB2ztU8KMkL/EqjajzaCrB56xYfpgTbL/Wc/v6YClGWgbgCfpW+Cfa@vger.kernel.org
X-Gm-Message-State: AB4q+uFGUBD/LarX4FwtjwGh3TymhBBw9vKy/ZXqBdkkhZG0fkIGcvGl
	PGc/duSf/nCMnlZIXrpeIuPihM6gTUrOlqp2pTT3L153uhtRjDwMftWl
X-Gm-Gg: AZFdTZd39RkeOJNLUC2wM6aLhNuN/rUhq0ml+nEei9Xn1tgR9i7IW/obP1Ar1R2gABH
	ERtfn/anhneHXXlwCs/02qvO/7r3qzVHXcKCMj1kTgW5KcFWXAlZGzI16MjSwlld7WX7rxj3bR5
	zI+/PtONMlKgyCvpk0dDtxe0eU3uGO0KBdQ4g9UfBRYtYHTau0OUz0uqICGpWpR/+7p/dw7IJpU
	SoMgpU5tHqEYq9xslb2A/ms8jGwMg+gsFecwwldHDfVE2yZTWtXcqY8L4j/c1r3J8Lcc4Je9QyX
	HnaEAq8gklXjzUTmaNZv5EjZlP6KlqR1omFbSYi/YRcC35LVEqA8ENaajtPofNNkqECmiV/cOWL
	g49gWTDawzEyc0PZJrFmWgr/0yjj+qlFMnw5UCeKzXqQXnxe0vC5sdn3BEAdBPb4K7fOS5nuOvZ
	Tlzz52wA3abQGK8BULRIt3MYlEFb0nlolRd1cnj6eipJdZfFvyhKNB8qjDeb2dkaVqBrasXqn30
	HSA3Jjy6cAS7D31y73sg6eAp9VEsPOI4uxfJZM8ST8XzJ5WB2mgAXLWtoOUEiZZfpZwZX4UrwWR
	OgcVwoT7IkSHSsnEl02ifk68AwR4p7GqUjZeHFspdSGQ3lHDN/BNWHMUldnE/mWStU7bfNStAX/
	U+p6YSFl+8iTwZd5wpzRkmNc7MzaEvwOqtsDsSuUtnlo23Rb6zzywLT+RUA==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr510733455e9.22.1798840289828;
        Fri, 01 Jan 2027 13:51:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:29 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v10 1/3] platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
Date: Fri,  1 Jan 2027 22:51:22 +0100
Message-ID: <20270101215120.1106701-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
References: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with the code, validation and description.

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
