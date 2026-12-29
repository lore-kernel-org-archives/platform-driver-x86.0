Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586260;
	b=F+4cwDncMnVuNoc4kgl6fWb1pkgMdb3HUw5FtDdvTlkePPa/s/TVBbDRV+BcPoqtC13Y
	 Lhcs9EMInQlzaSXrZAyXqBPEGncqwtyaDrlVphwNJcmCnGBbpOeLHYu7zQAPyXYymLDNo
	 vRqz/Q1MZCYgwK/sDJLqMDgCKxOZlWxErk9Unljii1qz0+fubYc7lobCv20IFmw5OCilU
	 3d3uinPD1qREv9jq0OfUcUapXvYSgVSwinPUuuz7RWqVkmmp1EYr1zpVp5vk14mWRHCmx
	 SpRSJzYstfYADoSlvnaRH7EnjwliIgDditVOddeYyJYeI5MvT7jImuzFNnUAOJEtCfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
	b=hDkywS2y5g1/+hXjehLGKzan9J3hxvwvP2weMdlPbr61sHT1Peqytbl0fm4FDw0rHWMy
	 Ru/j29VdwCp6t5EeiAgNaU+/gVU5bpEFm50UHUxu3tW5oufHOWmTm/oZEOARhrQdsTiMK
	 /Yui+Imn5uxxDuPz3hiBIUC+ITgqyTpAHcQKmzgbNIB70MdtQmzwG8O0Ux2aYFvrfTY60
	 UTcEETxHLPh/VRX4v/WYGRyn7M5g4e+9P6jdV6abDagnLaW35UhDJJsQSX//5+PARRTzM
	 +RpXNK9Qj179wVhKurdweLPPOHT0ZN2MiqZW7n+RemnuYaZ4LeA2PWVDXwer0lcET/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCYGFSZL;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF47606A685
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 23:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF47606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCYGFSZL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so39588785e9.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586258; x=1799191058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
        b=CCYGFSZL4RM1pDTww8jUvbWsWbhuyevny0Sj0Gt67clhTVWFEq3ayvt9rjrETE2F6V
         ECxi7EkVXOOkUAeW38NUG65X2Xc1WuOmpnXv8tRgr3e64xWD3tiQb5qb3cUtdbXhaoX7
         tQRsCzFKtMUePS/12k1PxRxTlp9fX1ExuONBR0oheumM7YWNce+ERboW7k80EiraBFXV
         6yE0tBKM1oXDa1xl64C4FuLNd6Um+09FvsmG7ENk0sRUS/bp0nspLjyEPSwW6lHaJG+Y
         v0Q+MShPVyYaurT2/T8b0IfNX2tsZm1hifypvj3LzcMllDDe8+34M27GNkjbNSJ+foUO
         8Nfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586258; x=1799191058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqWYErzfz8TMFwOWQvW9cfBmklVCdB08dKGhvWpUGL4=;
        b=CmLegc95r0cCzWs/fWTM7CgCRgp9cfmw2mfcm+eQywNc8MpIYuXTRZdF+t/9NlKKD3
         jOcBnXBark1HuUlfWuH2mWkVZZt3mshkOZDdxOiqp2K90S/pCiJOjdSs0y9WONfKC4kJ
         hsWqOsooH++nYPb/70O24f16Gfo6w+aGVLwjI9+ZW3f07rWFSnD24hBo9Ast9zyHMgnn
         yD8FC5hC3s6KALf6Z9K8VolUR1vu9c/NLixX4grI36wF8sGyWNNJOIoVvx/4kE/sWs9/
         UdhR8o9l3O3jbeLjnmO72tRcM9HonAiLOx2JAHO4wxCmsaLWev6/1vKSreULqYVm1+u3
         i5jg==
X-Forwarded-Encrypted: i=1; AL+hErHKulBONQxcaxr6fZueZx7AcQL0GbDZBBrwEsvf9nkzgfcmRQ3fMCbiG5zYXjbEYwsfKbO6T+5qTzTPONEuOY955W0j@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPMOeXl+eNQOGu48ti+E94XnVatcGxPUxTLUq1F/ae0i7dj6c
	L0za3Yb7Un7M2JgZk8EOhwfRkqCBxU2zNemEjWQRtjeq2Ad1DySqC+CP
X-Gm-Gg: AZFdTZeUdyQpM9pWIKXgyXEhcdgG9GGeDi4al9McEsqhzzVltNU5s+A6TH2Qe4auX3d
	dIRybFHNjeADna79PnWhvd2CqMxwZ7C97vggYVw9cz552+3IMIVFvMDIzRVsYFoutvF+O38E2+q
	lkTU7u4hzKRXyS2FVIz3AGYEuaWyD6RqfFSPpuz6HTUmnc0jVM/S4lJdOvZysatJVZ/SreO5WCw
	tuoPWfhdFtjtyIoRgtbls3I9jk1INgAkytoVKNDraYvAxWu1pybxGujg/9YmmQ7GDAaDRCkpP7Q
	Hu9ehmXC0uLsKyhJ3/kqz9vnehlFXJURKaD6b9v4oAo/sExZOO8GeuZvkdkIbOek0Ff2rn71muB
	tvMJxP/9IQbWjjphOTgGjR9206ddjMhi683LWnRQUlLOhQ19CojG73HmRraxCDDcYOw3YY2YOuY
	Ow0LYXG5WV92tc3pCQ+sxs93aDV7ucSeQ5s56Qh5Y2WRwLmdSpAtzNDF8bz2J44JKMKW9XQA+q0
	77YsCzPZQDh6vSObhZd2bD6F44UM7N/G7+8yyT48c6CT4RAbocL5cB7qynPcQWLWbc4LCay36oG
	AjhzBglJZ8rELLLjQTroG/KVB8C1sacc1A+eKdas4M9DXNtbYeI+cOpieLyGEG1yBNL1PDafmsR
	k9Z6kEI96TccLL2KHxz5aoMbI1CzjN7EBdpw=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr393673805e9.28.1798586258057;
        Tue, 29 Dec 2026 15:17:38 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:37 -0800 (PST)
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
Subject: [PATCH v9 1/3] platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
Date: Wed, 30 Dec 2026 00:17:30 +0100
Message-ID: <20261229231729.1593026-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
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

