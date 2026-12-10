Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874408;
	b=R4E9pBvRyTwJ4WwTwNxath5Cj8PI/PETKcnyMIQovYvpDya/0PUynau+B6GnT3gktuB8
	 S+nfAuQVyvTyKKv7c8ReoWXJ490mNpjOCxLCnVzf96TwgzbRTtnChdAeIIy+/QvSktcuj
	 8rSiz0Zr8u2+B58OMDCkinfGdkZGDRuYg4ddA8LN9IayVhOtwLBTqP+aMXuaHy72/VJPK
	 Vy5fnDLIRvWU4wZmU2lESXKxPuYbgQPZIgNVFajedHdBSxOurgHaJ09VreqOr9M1aT8L2
	 +1O1w9mVhAmMhNgD6Voj9HXTrsHMCLACwdoL4uXlvDZ/kjK5acrTKsQ5p6HbvXDSLig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61SSvvkKhvgNr7BeleKLfxTiZkJs5tBaTpSXr9hh538=;
	b=XNMn2htqMcrRx2ZW/U6oxl3czkWPfMkdofAybpCv3+KmfNQP92xdVov07VBSbGxu3cqP
	 d6ZQ6sZ8ClfLWLK/rGrMa15IUZ+eZhEOXxoPhDkbbRMRV1OiJDLj21QYz+61iDpa58Kuh
	 DDXyl85KAJBGJGRROG6jefXSy2dPViNxfx8GOQC27GtivK+RRUSTGLVMS67z2sINfmc2d
	 U6DqYrzrGmymDy+8XAj/JC4SJ2C0HhbAsezSBzqGy1eUJ1z9BpOxCjFT/Ij5OhuYfNwPE
	 GB/7mHATm1iBt9kGBg31YHpTyX+Hptj4/60baYuSqAaQ7pYA0pUGdG/lu5kpHnrdwlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGYxZDJ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4DA606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 03:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGYxZDJ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796874407;
	b=OfPvUcQz4uV6pWtxWNtYJ1wZ9roiO63/zM/SUHD92LX5kPKtrxT/aitNG83rNyw1nj9M
	 B/n7GaFF3I57huKFPIXbcCxZJtoeJLHwgoDI+8aUyOxFRjjgqt6Q/FDcTMoxKfh/dQ5v2
	 6Rs5SvcbQUlwYgtEMqMCC1cle3wlE9JKfYrIN3QCPnyAMV66+vl1JOO1eag/pSg0+whKX
	 IJOYdxyWsKmZphafoezFDO8zlnwDkIYfDdfh44duryOzCTEYpgqkTZqD1bQFMHftucL5X
	 1QcJwC06y+a0b0o00DBVrXQnJ4Jw+b7HdCHc2Bz7ORC8XkgijE9WiWKfylyi6teg8iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796874407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61SSvvkKhvgNr7BeleKLfxTiZkJs5tBaTpSXr9hh538=;
	b=p4lwWqtu+uw4lUQEI4Eijn3ZLEVdH3DyI7vR3Hpjb0xKXsOJCL0o8EbcOHJ4koc5I9bM
	 Mvy4nNgmks33k4hDX5ipYR1zyL4s+lasJjQ8b3n0KbkQV6wu0Kgy1bpDPvouSfmY3vWd+
	 xCly8vfcyg2OwIyvjyb++5PxyXypJRCV3K85lmkwPRvz4pOcZoogKBvN3tsPlSGH8Tetg
	 uYByBWZ6Xx9fkDVeBVPC21azc2COqeCevun0xo+IxU8vjWXo9O7W9HKD6Xj2pEiiS3KEq
	 X/NyAoBbxDLPPNF+0AetFtc9IAJL+v48ui4y8NzcCqWXsmdsVoppXLmlrxCrsHF/CEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F3401F00936;
	Thu, 10 Dec 2026 03:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874407;
	bh=61SSvvkKhvgNr7BeleKLfxTiZkJs5tBaTpSXr9hh538=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GGYxZDJ9yRfoX2lgzR3GdiZ/dOZpQFJy6OSYndM3p7Ug+6vB27/YfqGSRj1Uz1M5m
	 Hm5u/M0HpiX5TxV3AM5foYi5FW01KdgD1TViXhBWmXhWaLkKT7QB4f4R+taG6roa/I
	 yZAat3UJlJFJH/MpqD/0ntM5h8+gIjJcD2PLY6BRnzV5mlA4K7K5lKgKnGEvkpHRPI
	 R/TnkzOjVLwsBNcIFNgD/R6n7/YpdXogpte567BipGzXEn7wNohxBOATcbDJ8LKEzF
	 L/UMzSveXriznsLYLBx5wpTdwZBrGpD6vd1w0lU8gfJW5alOlgpZRR1T1FoRcHGUm9
	 HGBxIQ22HjYtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D14F351D70;
	Thu, 10 Dec 2026 03:46:46 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 03:46:33 +0000
Subject: [PATCH] platform/x86/amd/pmf: Fix OOB STT read in SLIDER_OP_GET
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
Message-Id: <20261210-amd-pmf-fix-stt-oob-v1-1-ab60a6838b26@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0Q5EMBCF4VeRuTaJNovlVcSF6mA2odIp2US8u
 +Lyy8n5DxDyTAJ1coCnnYXdEqHSBPqpW0ZCttGgM10orTLsZovrPODAf5QQ0DmDOdmPMVaV5be
 C+Fw9xfmpNu1r2cyP+nCn4Dwv20rgWncAAAA=
X-Change-ID: 20261210-amd-pmf-fix-stt-oob-5ed4bbd17789
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796874401; l=3636;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=4oBUG6O7rzx6K7+iq2f96MNGBokOHWwKaauEUTIowjc=;
 b=pJ/A9T5U8ywBAI/rlSM86KXlxxEIJL/A/h7Qq1fpxsW3sKcuFm+5/c5Rx9J0knb6IyRT2nk49
 Ynf6IBoU2rTBUbJsrHl3No+AdCxRSXac4QygqbN+BSi2z97PVwMV+W5
X-Developer-Key: i=hejtmanek.jaroslav@gmail.com; a=ed25519;
 pk=p5rgPvgeYNAAuw2frvX16o5zGFzK0FTdr5b0dpzabxs=
X-Endpoint-Received: by B4 Relay for hejtmanek.jaroslav@gmail.com/20261210
 with auth_id=1819
X-Original-From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Reply-To: hejtmanek.jaroslav@gmail.com
Content-Transfer-Encoding: 7bit

From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>

amd_pmf_update_slider() passes (u32 *)&table->prop[src][idx]
.stt_skin_temp[] to amd_pmf_send_cmd() for GET_STT_LIMIT_APU
and GET_STT_LIMIT_HS2. But stt_skin_temp is u8[STT_TEMP_COUNT]
in the __packed struct apmf_sps_prop_granular, followed by
fan_id. The 4-byte write therefore spills into the neighbouring
HS2 entry and into fan_id, is misaligned, and stores the raw
Q8.8 firmware value where callers (debugfs current_power_limits)
expect degrees C. The SET side already converts the other way
with fixp_q88_fromint().

Fix by reading into a u32 temporary and converting back with a
new fixp_q88_toint() helper, the inverse of fixp_q88_fromint().
Only assign to the u8 fields on success, matching
amd_pmf_send_cmd(), which writes *data only on AMD_PMF_RESULT_OK
and returns a negative error otherwise.

Fixes: 4c71ae414474 ("platform/x86/amd/pmf: Add support SPS PMF feature")
Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
---
 drivers/platform/x86/amd/pmf/pmf.h | 14 ++++++++++++++
 drivers/platform/x86/amd/pmf/sps.c | 14 ++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 9f64ab833..31a24f138 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -1119,6 +1119,20 @@ static inline u32 fixp_q88_fromint(u32 val)
 	return val << 8;
 }
 
+/**
+ * fixp_q88_toint: Convert Q8.8 to integer
+ * @val: input value
+ *
+ * Converts a binary fixed point value where 8 bits are used for the
+ * integer part and 8 bits are used for the decimal back to an integer.
+ *
+ * Return: unsigned integer converted from Q8.8 format
+ */
+static inline u32 fixp_q88_toint(u32 val)
+{
+	return val >> 8;
+}
+
 /* Metrics layer */
 int amd_pmf_get_tbl_dram_addr(struct amd_pmf_dev *dev);
 
diff --git a/drivers/platform/x86/amd/pmf/sps.c b/drivers/platform/x86/amd/pmf/sps.c
index b0031afae..e11d23817 100644
--- a/drivers/platform/x86/amd/pmf/sps.c
+++ b/drivers/platform/x86/amd/pmf/sps.c
@@ -225,6 +225,8 @@ void amd_pmf_update_slider(struct amd_pmf_dev *dev, bool op, int idx,
 				 fixp_q88_fromint(config_store.prop[src][idx].stt_skin_temp[STT_TEMP_HS2]),
 				 NULL);
 	} else if (op == SLIDER_OP_GET) {
+		u32 val;
+
 		amd_pmf_send_cmd(dev, GET_SPL, GET_CMD, ARG_NONE, &table->prop[src][idx].spl);
 		amd_pmf_send_cmd(dev, GET_FPPT, GET_CMD, ARG_NONE, &table->prop[src][idx].fppt);
 		amd_pmf_send_cmd(dev, GET_SPPT, GET_CMD, ARG_NONE, &table->prop[src][idx].sppt);
@@ -232,10 +234,14 @@ void amd_pmf_update_slider(struct amd_pmf_dev *dev, bool op, int idx,
 				 &table->prop[src][idx].sppt_apu_only);
 		amd_pmf_send_cmd(dev, GET_STT_MIN_LIMIT, GET_CMD, ARG_NONE,
 				 &table->prop[src][idx].stt_min);
-		amd_pmf_send_cmd(dev, GET_STT_LIMIT_APU, GET_CMD, ARG_NONE,
-				 (u32 *)&table->prop[src][idx].stt_skin_temp[STT_TEMP_APU]);
-		amd_pmf_send_cmd(dev, GET_STT_LIMIT_HS2, GET_CMD, ARG_NONE,
-				 (u32 *)&table->prop[src][idx].stt_skin_temp[STT_TEMP_HS2]);
+		if (!amd_pmf_send_cmd(dev, GET_STT_LIMIT_APU, GET_CMD,
+				      ARG_NONE, &val))
+			table->prop[src][idx].stt_skin_temp[STT_TEMP_APU] =
+					fixp_q88_toint(val);
+		if (!amd_pmf_send_cmd(dev, GET_STT_LIMIT_HS2, GET_CMD,
+				      ARG_NONE, &val))
+			table->prop[src][idx].stt_skin_temp[STT_TEMP_HS2] =
+					fixp_q88_toint(val);
 	}
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-amd-pmf-fix-stt-oob-5ed4bbd17789

Best regards,
--  
Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>


