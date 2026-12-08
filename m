Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773511;
	b=dL9TM1lkaYVKmwfa/KCeekNAhtMEaUTNTjlK3R2PSJ5qtQ66Vv6NOcYXo6/HhlgBnfLy
	 MuqtblbEWKV6SdCB2z+LfVVaRWczLsFMQBzbTJ4V87HxsZuDQlkzxTDdf6jqjrXhBwXam
	 qgseRMeVG1IY8AQIe1ujDn0w1qqEfN5Nqk9hgdXEYZd8UpzYZnmrAC8+grBsxAzwWkcZM
	 0TwAYN1IHw8FiosmfpJOPwzwT/49bRa9RCOzqSAV7PP4Y5BE6BiLDEvER+TJ8FoFWJa5k
	 3b4Z2EU5hWCCl5ed91PrBUfTC5FcCjQZdhBO/pwPPdz2uEStJAyldCc6nnxQotNyAEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
	b=SF9FPjHNyK0PqP89jYGE55plaKNrK5ckCWOYsP5MCYeIpMGy0pEtw5sG0uXbCKMEC8Cp
	 //rc6yFmBgpR6Fa4MVJ9i3efc5FxvAIvbUiFvC2t5SeGlp48GTRChNuWSMrJjwCdMGzXf
	 un5/gq5CubRLK/BYJ9kJsxvPcdgpJIgMTClP16SYvi8WjmxSCR6N8uXlf99tjpsnmje+U
	 q2eq3RT7C2BGUEB6EqqyuuxwS4JM9PX2yhwVfiZHl3FQTcnFA4JtrrK5ou5z2sfYu1NKI
	 3IkNtl9MHRrFuUZxdVIM20w1b9+9qLQn8H/zIiB5z4++tJhU4jQBoqgHBKpUwcSCwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xrua4Dsp;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA493606A336
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 23:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA493606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xrua4Dsp
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so522679eec.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 15:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773510; x=1797378310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
        b=Xrua4DspCwD7T2bwvmNw0e9vbuF28Tv1GlLYQJtTuMIEePQmgm5Y1o+5NTL5m6FRys
         7tILPhnlvsfyesvYHZsSdG08pgsaMpYomxgUr92YPK8CBfvBDRKBWGfePMYHKAguhVob
         U+cZRQsJoMf/3TPQvAdu35oQQKFdUwsQ2DFbq8cNmtmiSiHf75N8CbTFNjimpDMjkoYW
         Euw6VO5su4Ag9BTIEKQqb4Qy8rr+MTYwwb9gcI/MXV62elQbqgr7szy2xxzb7A5cJh1p
         LCnUBYL43hw+pLk8LBozR2ljlsqnXfFB+W6jXC/nD+PFVFDVgToiX5zpd6l1HSz0+SfQ
         EwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773510; x=1797378310;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
        b=PkmPbcs0FtTkLJCX6AMR24cM/1rB4fx8PNvGRTS3IPRAI94bRT/pq01CHruQxUZ2xo
         PmbN7Sg34M0/W5e12JIvS2fYrXaCDLYBghw7MYHxgU0P8IAfwdRtREWxtsHdUYkdl9dg
         VU1f0B7AGxy6V7tL5ADPRFQ4Hcq9vUEWp6ppJVO9ShjmQYqq3vex52ni7ydYzofVtenU
         9aKgGXaSk84tLrDYmwgkUYjbNiDyZiOcPxbEqTXd+NHUdwodabXPzlqoj4Wd+oYaFyQm
         H5zOK2OAj/9eKUVjXWtHCO8HArYKlJ0JCVTOOWVo8l6H+KUGQFpmn69YV5Aiosar4iO1
         ipOQ==
X-Gm-Message-State: AB4q+uFROGWfFoMjR58djnDIxpSoYLoh5T3n/AkOQS1c44CYmYqhVIoG
	mXRetBt73n7LyEl9VJxHPgMAzwPKZqLoxJUENkvOxheC77AVtH8QUYwqWhVb6NmenvQSKFb9Bdt
	cUw==
X-Received: from dybmh6.prod.google.com ([2002:a05:7301:f06:b0:386:e30f:2e14])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:488a:b0:386:de41:be4e
 with SMTP id 5a478bee46e88-389bc61e879mr855484eec.27.1796773509647; Tue, 08
 Dec 2026 15:45:09 -0800 (PST)
Date: Tue,  8 Dec 2026 23:45:08 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234508.1912433-1-elkin@google.com>
Subject: [PATCH] platform/x86/amd/pmf: clear TEE pointers on init unwind and deinit
From: Elkin Cruz <elkin@google.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 93103d56650d ("platform/x86/amd: pmf: Prevent
amd_pmf_tee_deinit() from running twice") cleared dev->tee_ctx on
tee_client_open_context() failure and in amd_pmf_tee_deinit(), but left
the remaining unwind labels and shared-memory pointers uncleared:

1. In amd_pmf_tee_init(), if amd_pmf_ta_open_session(),
   tee_shm_alloc_kernel_buf(), or tee_shm_get_va() fails, the out_shm,
   out_sess, and out_ctx paths leave dev->tee_ctx, dev->fw_shm_pool,
   and dev->shbuf holding freed handles or ERR_PTR() values. During
   hibernation restore, amd_pmf_restore_handler() ignores the return
   value of amd_pmf_reinit_ta(), so a failed re-init leaves stale
   pointers in struct amd_pmf_dev that later callers (such as
   amd_pmf_tee_deinit() on freeze/remove or amd_pmf_invoke_cmd_enact())
   double-free or dereference.
2. In amd_pmf_tee_deinit(), freeing dev->fw_shm_pool without clearing
   dev->shbuf and dev->fw_shm_pool leaves a dangling virtual address in
   dev->shbuf; userspace IOCTL_AMD_PMF_POPULATE_DATA calls into
   amd_pmf_populate_data(), which only checks if (!pdev->shbuf) before
   dereferencing it.

Clear dev->fw_shm_pool, dev->shbuf, dev->session_id, and dev->tee_ctx
across all error paths in amd_pmf_tee_init(), and clear dev->shbuf
before tee_shm_free() along with dev->fw_shm_pool and dev->session_id
in amd_pmf_tee_deinit().

Fixes: ac052d8c08f9 ("platform/x86/amd/pmf: Add PMF TEE interface")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/platform/x86/amd/pmf/tee-if.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb6..d14215adcdf1 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -508,6 +508,7 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 	if (IS_ERR(dev->fw_shm_pool)) {
 		dev_err(dev->dev, "Failed to alloc TEE shared memory\n");
 		ret = PTR_ERR(dev->fw_shm_pool);
+		dev->fw_shm_pool = NULL;
 		goto out_sess;
 	}
 
@@ -515,6 +516,7 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 	if (IS_ERR(dev->shbuf)) {
 		dev_err(dev->dev, "Failed to get TEE virtual address\n");
 		ret = PTR_ERR(dev->shbuf);
+		dev->shbuf = NULL;
 		goto out_shm;
 	}
 	dev_dbg(dev->dev, "TEE init done\n");
@@ -523,10 +525,13 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 
 out_shm:
 	tee_shm_free(dev->fw_shm_pool);
+	dev->fw_shm_pool = NULL;
 out_sess:
 	tee_client_close_session(dev->tee_ctx, dev->session_id);
+	dev->session_id = 0;
 out_ctx:
 	tee_client_close_context(dev->tee_ctx);
+	dev->tee_ctx = NULL;
 
 	return ret;
 }
@@ -535,8 +540,11 @@ void amd_pmf_tee_deinit(struct amd_pmf_dev *dev)
 {
 	if (!dev->tee_ctx)
 		return;
+	dev->shbuf = NULL;
 	tee_shm_free(dev->fw_shm_pool);
+	dev->fw_shm_pool = NULL;
 	tee_client_close_session(dev->tee_ctx, dev->session_id);
+	dev->session_id = 0;
 	tee_client_close_context(dev->tee_ctx);
 	dev->tee_ctx = NULL;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

