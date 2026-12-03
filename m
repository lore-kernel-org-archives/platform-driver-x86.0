Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288414;
	b=gDekaNaJ7yXKyTw3ZSYWPFC7jaGs5SefG3aKYBfHrc3A8YTRTcXUmZmP4d1JsT6Edtom
	 kfvEmO1iEr7cAG1HbSA6mRFmbNohQDS6M+P59i22LlEriqKqKRuze+WnMwISqeai8QuAV
	 IL3HtitQVjhLAJPV9M6FGcZoIqIO4OP7wvkyBs8seexLwj/mhwSQeMN3MVzmbZQ+ZRD2E
	 3d5kynREDYwzgdnr38nT8++nSmMmQEfYImwbGSbxakqdetNEgOgUDfvM5ZfkT7s9lOTAw
	 RDwa8X+qobanz7hRctkaoQc72Xo5BF5suwPg6AN98exxUqNA0IPhKxsaKSKPU4/k5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
	b=gjnYki9BFMHI5ZQqnvE9kmnsJtS1Pm/xSmOrRQvjqtV8WUDXKdjfQlzpRtx4hiSTLHpE
	 lHVmHtGlgtIVYp7gvIDqmLE8H5DZp2ktDPFI0gvMHbt6CWyDIk9raurUcGDMaH+DeyzBa
	 cMwBa4NaIcXSTpBq4xrvPQ1jH50yXH0RQs+ojy5kqkPdOediHLhdtx6Vqy8ymeMoj1jTS
	 vSTes0nuE233p/NdGE8/AsKQvLbI7GpEonQ3Fy4aNR6XVVtQzVlPqXjWqM3VHhwPMeP0+
	 WPdj4fveoSPeGODOpSIww4Of8LDD6GI08lk8Jw8LNfA2zJw3m/7P3azst2N13z2l8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deMdYrtr;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5762606A339
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 09:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5762606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deMdYrtr
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04bea9a93so124239095ad.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 01:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288413; x=1796893213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
        b=deMdYrtr8CsN3mm47qwb3fWP8Xb7oQxrW7R4mneqrihQuFZe/pV4zZx5I/ptM8HGIc
         ZCMENZQ1RWpBtrs8SXgHDrD1YlNAJ8XOwvsVKe4JOkCPdxMoTo38onL7Wzdyd9tffir1
         HSmO9hIKz8E3r+SDIdbKKNrCOaYG+x9MHYS59IVhIkIIBiWdJGmjVhFfXPQ0o9wime3a
         LbMbb/HIZrf42sceETz+F/N0jH+FXfM8QzxzubFPOjNckCQWMfiimyOOJHCIx2LFU7KA
         xGx8TxMOukC3TxJtRGqwOSFxMSwTdgF1OLhQ/1VV6IRtDv+hXjS88LYPVzpoouUjUtpZ
         a4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288413; x=1796893213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
        b=Cv0tFIn8tSElJCM1Gj47pukFAZK3kTAr7IOOELvq2SnBhNmPSTYQTPsVTCt0L9iP0A
         9LhFM6b5/Iy7PBxjDKqAh3yeoSEEg6Y3NQwru32cG7Ov01L7smxQeRgVyJlSgrLKKyBY
         lD6vIBiV7rO7f1VuyLZI8ngewmYWqa9ioq24uh/QgBKxDHKk996EfmW4jdTUbHxeQc14
         BB4Fy6/QUTBB6J5LE/nF7aleRYCFX2bmmMZljcxekRmpHMjVaQkJZoeczG2aFNaWWKzW
         rsYbzn0H2q2r+iHAb5FphRG3JKqpTTrzj4DtUPCWi6gu3VuxvEd/BxU9oOkDWxT9U7d7
         bQ2A==
X-Gm-Message-State: APuU4Z83VtLVJzgoIy9GVYDYD60jkwqmnfAeFBbXdpC6DgnicvDxj4LI
	VBYODXMuoC2SqnZMNdHmP/lmn8LIMQtt1HP5f9H1wba9KW7OelS919Wtw/t12jaGjhkU3Q==
X-Gm-Gg: AZFdTZdEWcAB66Cui966iVb8PtSZ2IO4Yv92Vzknb+yrrg0p0DLIkGK/jAZFnRWcZJd
	jJpXLSVQ6bMIVIunpmzKRWMrfJt/HWB7v2MQKPhXbonInjmozFLEajm5Z+CGAjjWj9DWKknxaXk
	kvL3N8ceTetz+rZ4m93bSkltUctGZCkyxJrbDB9bTkYPXDYkW7fz3x3j9ZhkuejN7eJJSVgYuko
	ue7D/GETlVsRLijmWGp5xssAgQcKR0n6+UGtqCan2nJCZ7aoSKgyAGOs+i/AHfRJ5yDmT46sOHZ
	VVbWVCRKZn8C3yfTIgw6yc3l0hWh5LVAnKQ5UoUhrWn3HvH6cA5wO4+AXxEAXA0hCarv4Py5jBu
	EZjgu9wiAT+wr7+hGfkLc80octsmph3A3vkwU9ZwFsUqIsHQQm3jvP3qvsuszICdn3XaHii8rT9
	xqzjxQD2roZUCu5QlPCfLbgpVxCZ76evncjJAeFpBrzmtIl4HHJTonUzNk3RgNRVX3Oft4msu9P
	CEBhIdDgL4Kx45cxVoroV5jJgCqZ9VbuHcgna1TpLI3G39b9W0WVFY9zyD5dtlB2oWGXyrvyLOh
	TZ8vj9mfptdRrjkUUQfmTOTnm4pppvaSIaZmfrqJtGysQuDkTbu+Qr1ZEE1h
X-Received: by 2002:a17:903:984:b0:2f1:7ce0:9f41 with SMTP id d9443c01a7336-2f17ce0a08bmr47797285ad.35.1796288412908;
        Thu, 03 Dec 2026 01:00:12 -0800 (PST)
Received: from localhost ([112.204.100.142])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm213845645ad.72.2026.12.03.01.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:00:11 -0800 (PST)
From: Alex Yeo <alexyeo362@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: alexyeo362@gmail.com,
	zepwu@foxmail.com,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kenneth Chan <kenneth.t.chan@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] platform/x86: panasonic-laptop: add CF-SV1-2 platform_profile entry
Date: Thu,  3 Dec 2026 16:58:55 +0800
Message-ID: <20261203085856.1005881-3-alexyeo362@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203085856.1005881-1-alexyeo362@gmail.com>
References: <20261203085856.1005881-1-alexyeo362@gmail.com>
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

From: Wu Zhipeng <zepwu@foxmail.com>

The CF-SV1-2 exposes the same CEFM/EPLE fan/TDP policy pair as the
CF-SR4, with the same boolean mapping (cool = active + locked, quiet =
passive + locked, performance = active + unlocked), so reuse
quirk_cf_sr4 and add only a DMI entry.  The remaining combination
(passive + unlocked) is reported as CUSTOM by get().

Measured on the unit (BIOS V2.00L24, i5-1145G7, EPP=performance, turbo
on, no userspace fan governor): the TDP toggle is the power lever (~10 W
locked vs ~26 W unlocked) and the fan toggle is a temperature lever at
essentially equal package power (active+locked 9.96 W / 50 C,
passive+locked 9.95 W / 60 C, active+unlocked 26.32 W / 84 C).

Notes for this model, because they do not generalise: the SEFM curve
bytes behind the boolean differ from CF-SR4 (0x00 cool / 0x05 quiet /
0x02 in S0i3), EPLE/SEPL select an IETM table PL rather than a fixed TDP
cap, _FST[1] is a fan setpoint and not RPM, a nonzero TFN1._FSL override
masks a profile change until released, and the EC boots at CEFM=0 /
EPLE=1 (active + locked / COOL).

Alex Yeo confirmed the cool/quiet/performance mapping for this model on
2026-10-26.

Link: https://lore.kernel.org/platform-driver-x86/20261025191300.1259541-1-alexyeo362@gmail.com/
Link: https://github.com/numuly/cf-sv1-2-platform-profile-evidence
Signed-off-by: Wu Zhipeng <zepwu@foxmail.com>
Signed-off-by: Alex Yeo <alexyeo362@gmail.com>
---
 drivers/platform/x86/panasonic-laptop.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/panasonic-laptop.c b/drivers/platform/x86/panasonic-laptop.c
index 06b45043d81e..cb0b9bd49e38 100644
--- a/drivers/platform/x86/panasonic-laptop.c
+++ b/drivers/platform/x86/panasonic-laptop.c
@@ -332,6 +332,14 @@ static const struct dmi_system_id pcc_profile_quirks[] = {
 		},
 		.driver_data = &quirk_cf_sr4,
 	},
+	{
+		.ident = "Panasonic Corporation CFSV1-2",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Panasonic Corporation"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "CFSV1-2"),
+		},
+		.driver_data = &quirk_cf_sr4,
+	},
 	{
 		.ident = "Panasonic Corporation CFQV9-1",
 		.matches = {
-- 
2.56.1

