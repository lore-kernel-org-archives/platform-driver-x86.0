Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156629;
	b=0apwvT2KyTzwmXc7OdfXoUsreJUahl6xjb6h9N+RTi38lVNvdena7yArciJQG+ysT7/8
	 Hf3v9jwfDw/7s8Ac0iRS2yqW8qf7Gep9GxcqOkdw580xe+QmWlCSS6ZfNICat+GcBRiG5
	 m0Hs+y6HzNSOgCaF8UeaYl+lesr+yu7/Swv3QYeLVDrFzzB8FwHtTk+4LvH91r7qfCEJ1
	 8chaXqhPKma19jYpuLJtar7aDHYjnDwvB0no7kITk820FeKSqEkXIO2+7iufa6hRv/Efi
	 pbHm1j/Q/jPFBVyZzWiVdTO66rFv+I93Lc9LJepEEBzrtNckulsG6xz3kVfqkvi/oVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
	b=v4yeVSB9XcD7W3tbalgIbbiGv3qm0T+G4RJz47zBfrAPNWF9cuUm/T0JAYyAeC4WTz7+
	 yB7gYCKQa/rnnfq+H6uEBXpoulTYIvWGwDdNqoHYy779RF7K73fFmWOBXnFS/OtqUb6CF
	 YM+RCvj2Yn4k2RwmpIkgFD5PnZQcPVe85nTdo9RdqmyQcrLqVTV68eK9h4ZHEpdpRZOUV
	 D1kKNkz4bgT4m03MNG/py+aqMUPOK43D808divGXJg+V48iJFunovzCDQvmjF9kluJ8FT
	 0WyAaH8r7gVXklIWoEjV5RbXPgN5K09KUOQOnEJgUKe/HgeZbQ873HIQbZKp1iI9CdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIGrFh0V;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D39606A689
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 10:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D39606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIGrFh0V
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so20196255e9.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 02:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797156622; x=1797761422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
        b=nIGrFh0VFa4bHg0uHdMBAIrk5WjQjbhyZWZ8F2CZ9trOh+wq8nWpyfuk88uwvGG6O+
         Vi4VrHAoSYJjyovMsHVjWOgl7SXzGot0ZGaBYAD9j1fmafGzFjKfifudy2VmlkT2ovQ3
         pcgn0DvORClpka4h2mlEblg0EbC9d7U2Q+s0o48pRHULNlnVt+x6bA8p87/sQ0DQe6jU
         WJyS35nDQVe8+cA0+5wihd4hJp5PntsyhlIAP10ksJhWXe2tkyNgMEEtE8GjX9tMiDhh
         pm61rn0wfmuNbd4nZ1PLV0QKj5DPeXERoGzy0AlROJWV5KR2KrH8Gvoi8BQs7+0ejpxn
         Uq3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156622; x=1797761422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
        b=MVQaUvu2tBh+qnBU0uEWKsAlzfvdHp0ienOvBogQ/64NEC2gyoUyv1mjjY92hPYD+E
         MVQL+K/bhcuO/0sjAXTkXo6aFfPrtG6NdurJSrx1pn848GuXRBCZ5jl5zkYaj0bcrkLb
         cjsPaeIBJvtzLfesrjhP+7D6o1JDQ9J30wMrk9LKnyhxmO7DgwlaI4+IayiBqe4gDUi0
         tdnF+0wsZCiR92oqJvysMw36NmrtYDNRKPcU7zHaTQvPqeSpjUl+bj6b6hJkfvyBQYo3
         L2l5ACR6MRyUEQ3UFzHc/zxysG3buKO3Pt0PXfzA8uQYPVc3yVizGixzYA+pm4ck9qiv
         ILhQ==
X-Gm-Message-State: APuU4Z+hzm4pThddHJPOYvsp7dpyLmRSF4TmO8RapnGxq/cqQGv5JgOL
	QnQhcK7cHEuBbgI3oM5pw24tURFeMKxQr1NhKPx5jyiKEcYEZ6cdJI0q
X-Gm-Gg: AZFdTZedS1fha+SFiwmWBzCU7DsXRoPyaahoVUcAJSvHF38b5rLMnJ+GVIuV7+pNEBh
	SGitHYt7QL9N9dzre4eLhuRhjKrbwwTjNkqH9A6T0WY5YG1dQiaYsW9192poIMBFiVGKxrpf6aY
	WbyRz3iVl4RWHsFHAWBmxCdPr0e5WFTmjUiScsN7ip65BEbwWbuT0SKFO644GlrGji8kypWYp7K
	UP7wTFTNWPtcF/3pdKOkfhMcm+qrL30u1aKhfEV31qyvvUBwNbmOIVwtbj8QCS7CyvkVQwhhB4N
	QNVY1F53ejNmE7ItnA5F/1zzpvN/hB9bP9kg6AEK0CLKUs8FvnTibKpIEcXQOuXbfJJQdQ7fua9
	JI2lJldCVzALLAkztkAhFp5rS2Y6Q72+pXCKGLTY2tIrrPmmf0S12VDtYuRkZkmw/pQjfRP2AAD
	xw5sSZLDcwOvTewGc8ghnIhoi3N898D1zhfm96BhecHn3I7DXMYSuQVoZmgR4q2tPy0QOUGfRW5
	eEC5GaKdqpQSN/uX6ITQL5NM2k2GhyLoYO3heC243O2CrdxhtNRQUONTVsTn41cA1ALIgtjYs/a
	nzOm+ubfnXT6rw3kVPHqnnoyBM62rVleWPlG1FjT3pUmJlAJ7uLi2BNfpq/zqq5ZmrE=
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc368b27afmr51406775e9.31.1797156621876;
        Sun, 13 Dec 2026 02:10:21 -0800 (PST)
Received: from Hp-CachyOS.google.com ([78.184.228.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm225670665e9.1.2026.12.13.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:10:21 -0800 (PST)
From: Kuntay Keskin <keskinkuntay@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kuntay Keskin <keskinkuntay@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add support for OMEN Gaming Laptop 16-ap0xxx (8D24)
Date: Sun, 13 Dec 2026 13:10:11 +0300
Message-ID: <20261213101011.14344-1-keskinkuntay@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add DMI board ID 8D24 for the HP OMEN Gaming Laptop 16-ap0xxx series
(tested on OMEN 16-ap0002nt, BIOS F.11) using
omen_v1_legacy_board_params, matching sibling board 8D26.

Verified that hp-wmi registers as a platform profile handler
(low-power, balanced, performance) and exposes fan speeds and PWM
readings via hwmon without errors. Without this entry, the EC remained
in its default balanced profile and limited the dGPU to ~80-90W under
load; switching to performance mode allows it to boost past 100W toward
its 115W limit.

Cc: stable@vger.kernel.org
Signed-off-by: Kuntay Keskin <keskinkuntay@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..553b5ec09 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -329,6 +329,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9C") },
 		.driver_data = (void *)&victus_s_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D24") },
+		.driver_data = (void *)&omen_v1_legacy_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D26") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
-- 
2.56.1

