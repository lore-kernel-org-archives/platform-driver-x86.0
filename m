Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979580;
	b=lCfyz51LMApvAhrqQ/BMu+JpwDq/q8ueQTjH6NhZo7yRdH8+Sdp0/3aOJLvO3InZcFWn
	 f/MucSVOgFs9tFjWCF8Hn0L4CjAb+Fz0b7YMBVDBdpTxpQ//t6/fB6oIeyn4n3D/sL7sP
	 PYZWo3zrUX/dt/hs1omWPjHvGOVqIjr5kO8QnjijUsmhmPkyPCTP1msn8UFTaFTOIyO0f
	 XoOxPosmoBI6JxrTPNcev4S6JMhVwcE0HHuubl2cBmfjpETySKOdwaAqk9FNOGnHv4B6b
	 w0w6FRPl8UERajlf3WtXdxCNvofgNOp7CMaiALfzUNURKGI1OrcvHtuQgqcKt3Nhm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
	b=4OkmZ7qIKpS5a3zfiIQCt1OL0UmACuxOiQ3xIzCJiJyRNvx4rKm8XbxE/ZsGFf/LjtG4
	 JgLdrIwuzuFyY9oFwiR2gsKaqSyNvIc+kqzeZnzto9W8MKmNpIteKHjQXV32/q+fXIcv8
	 aJjOitCvdmbe+QiFrsh836TxhzWcZ9naVifLW15qQh4wW6537CHyLthN1Km6Ys4xsH3Nm
	 r4Ei5nnSu1CdK7FFU1Tv94egnCKEgCVReluGr9BehrWmsWdb+acwfEs7IH2zqtNHyYAzs
	 danEAh95+9ummGujuQEm2JVruAs2/zMI4COGdyuXEFbN6eqZjndY7u0/21d7DV8G+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsdDBMjC;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC16606A680
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 08:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC16606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsdDBMjC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so294913b3a.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 00:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979579; x=1797584379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
        b=AsdDBMjC8kJPg6LNF0ahz7lTJbddhFAOFAkzjNJEUOkuiPs6d0k2tzRKv9Mc1kIPZz
         NsAGgpfINPHOjVUi/EmNkXNbUQ4FkqegpdzlyLwRRyjrXpFy38qs1ldgQG2HJRFlgj6N
         3K0wuOaYUv5/4DZm0rFvvCjIZCACy/3BxTESf4V4YYCRxa9l9vo/iHAC84MHk/8gHqeU
         F6FHy2PD86KgVcPpWTJsiFui9wE7AhRYshaWdVxW3tVVS6DO45oYYt03cODpAAifOLxj
         uCRdUX1cQiy0bYL3lRfFRK6dMfLQKClF3fO+Y2ZLMms2GahoTj6qKE+8iWpapFoRtcsv
         ZQ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979579; x=1797584379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
        b=Twr0Xqb+PpPmFbqdEd3/k4LmrZsIFp2ZCUX+p7rb7gRpDApWDRD5X20LEMrmHDYMVN
         Tcx0u7U8i4S7bVe4+Lw9s6WlPNZ54xvN2RRaZN7V50vu4YqWFlXGsZUDVCjU/bAWg9R3
         iF5oyylugnPJeUFIi8BLG4iSRrnXjGMF2O0ULShWgv4/iFxzZVhIhBm5muBEsxaQCKNE
         cRo6ObNnMoZzfQUXerMnf6Spf3XHTHSEorGV/Fl5kZVL7VXNTEUDD5oOTuZEZOWnds2A
         fqZEqJJbFKYllGJvTHBglmTvd4CgVNS7XEnLrwf/KiIuOqhGm5NrY4wTwSXhffmak8Uv
         hNpQ==
X-Gm-Message-State: AB4q+uFx6oWnh7XszaTynTVCCR03FggUtFuIOgJ+GI6Jqvkf95E3zdwS
	3U5Dk4X9MtCYbAAoVnvE9NIRsrLlIPtCn2GMifEwzmR0743ZP7X1FgLz
X-Gm-Gg: AZFdTZcE2c2HQffBDWo7pmMKMi/3cBiaveRiYzch1SHi04dXiAbxIuJQ/NfzN4+/JpJ
	3mO3bW+CXgOOYtRf6Uf+UP/fqthyrBZ/vdMU8/I2Rk+BYznagaVPPPodKdDxdDuZi0OA+Mzq9tc
	7XUl3hqb4n9cxTiBaMSkn/ZmGz3RcMdzUAJyw6VRqxGggN7veUc9fIUIY/qWjaKl0b0Wm2XEGKI
	lQo9BJ1lEI99K+AHjYZB67mZnjqH9MZR9nSaeXsDEaeypdrPFEneiU2+QlTwrjl4KQ5z9Osnc9W
	zGM1s8VyZau4yWkC6auM8krE+CFklrwV3P0cBMJNmlq/5TCrGHZIdn2gZRPLXn5KYcMrS8E5uCU
	aO6j5hq3zYNDnoTiH6dPxkMsPvqTkwtyAROkGW8xfJlfiFN4go2/nSq5yQk6NLSUdHIIME1gK/l
	TVd4F7QM3u/0pVIO/yStD/3lTBUzM2KL9K38HtpXaFvqU6O4EwQb28mp63oFhsKI3hlat5y0VnQ
	XyKwLZM5RSZZcxXpDA5juUFbJ0vlwVq0u99FO/KW8VmXh9cjE9c/9Xl2p+rIloot9ktynlkUA6Z
	exXQOAFeFz9pCT6fipcGvJiYS6AawknWnuz70Aot+yQP
X-Received: by 2002:a17:90b:2f8c:b0:3b8:9cbd:355c with SMTP id 98e67ed59e1d1-3b8ba7fed66mr1475719a91.52.1796979579112;
        Fri, 11 Dec 2026 00:59:39 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm2481963a91.16.2026.12.11.00.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:38 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: irenic.rajneesh@gmail.com,
	xi.pardee@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86/intel/pmc: Fix empty substate_requirements on TGL and ADL-L
Date: Fri, 11 Dec 2026 17:59:22 +0900
Message-ID: <20261211085922.12014-1-26rote@gmail.com>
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

Since commit a22bc8643889 ("platform/x86:intel/pmc: Show substate
requirement for S0ix blockers"), the file operations of the
substate_requirements debugfs file come from the sub_req_show member of
struct pmc_dev_info. That commit set it for the platforms that read the
requirements through PMT, but not for tgl_l_pmc_dev and tgl_pmc_dev,
which read them through the ACPI _DSM. On those platforms the file is
created without file operations and always reads back empty.

Point sub_req_show at pmc_core_substate_req_regs_fops, which the file
used on these platforms before.

Fixes: a22bc8643889 ("platform/x86:intel/pmc: Show substate requirement for S0ix blockers")
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 (Core i5-1235U) with next-20261210: the file is
empty without the patch and lists the requirements with it. Not tested on
Tiger Lake.

Claude Code helped find the problem and write the patch
and the changelog.

 drivers/platform/x86/intel/pmc/tgl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/intel/pmc/tgl.c b/drivers/platform/x86/intel/pmc/tgl.c
index c657ed20e..82dc6f1aa 100644
--- a/drivers/platform/x86/intel/pmc/tgl.c
+++ b/drivers/platform/x86/intel/pmc/tgl.c
@@ -298,6 +298,7 @@ static int tgl_core_init(struct pmc_dev *pmcdev, struct pmc_dev_info *pmc_dev_in
 
 struct pmc_dev_info tgl_l_pmc_dev = {
 	.map = &tgl_reg_map,
+	.sub_req_show = &pmc_core_substate_req_regs_fops,
 	.suspend = cnl_suspend,
 	.resume = cnl_resume,
 	.init = tgl_core_init,
@@ -305,6 +306,7 @@ struct pmc_dev_info tgl_l_pmc_dev = {
 
 struct pmc_dev_info tgl_pmc_dev = {
 	.map = &tgl_h_reg_map,
+	.sub_req_show = &pmc_core_substate_req_regs_fops,
 	.suspend = cnl_suspend,
 	.resume = cnl_resume,
 	.init = tgl_core_init,

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

