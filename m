Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369726;
	b=gVhQp8biziv69DiSr3Kk/LfWmnaL1yT3H7mY3r0WAu/ys/uRtAgHOXAE46++rGSsnJEH
	 T8M1RiyIXRMLdH6G11cD/x3qs7kdRyMfSCpiNkfSoosjXhErqTxFLuoZ8LfhSGvFUkjem
	 KztksXrsu8xvckW/U+4mYgQSrpRN0dSvfXxeZet9Sai2kR+EXN0M4tCgh/k4jyPUj9Tq/
	 3pmCJFHY//zhIVRptj44t/of8uZQ8pK6wsmoff9UUFVV4gvKsFVbA+PdLe6ija93eETcp
	 OSoahT6PLPLo6gC20p7vuAIGbsKCwiNM2GsDiRHWuumdevpKXYfSoXkCCeXSOblZmuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95PM7k2wsz5TNgCjHN5llAArtwWRKO7zBVLlFAz6ZDU=;
	b=Uk7xBNGrDX3Vz3zBnRqA2XgUSgzbQJ9LY50CdWMBOwoDpskiq4/C1q0rh+g8G3nMmDYm
	 mZ0ysUqdW6bpRp45OGF96hAlQXlkJN7158hY+gVKf/hiw5JvJmeCn7TkiOP2L95AoA/iC
	 aSra6zO5vZm8+kd5A19h7MrJue50JO3+0mXd0H8pi1vH/nYJJ3yFFR8nsy5p3XwFEzu3y
	 k5OxhQe0gD2f1oWGE00pimWHFTPIIK2U2urt5GeR2dgN6kDA+pE+AcnjPuj/WePeZbug2
	 WkR9oyvHDzjwzL4fIMdV1TsubCHKcZuKMft5EeVNsWr++6VS7FjSLsloa6UldLEkQgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXyEYO5C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25025606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 21:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXyEYO5C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797369725;
	b=l5mbchOoSapFqbaavFcos4sUbZtODid3U/DFsBfyyv/o3Ij3EGvVi9PUn5dZPfQnrtBJ
	 mavpTSevMhniBHh/MUkmjBS1mCZcujDbk8bEc1LHnGpM+41xgo0sfaJ+btX1lbgJaF55L
	 PvEBnTFaQTYrWkssOAev9EJKv05y1iEOxqLsNHIvm/jngri+981YhqIDQcCD02gBDj73z
	 1dScO/8/mEM+mfB2QDI8JsSYNxX4mxxuaX1GdsQSEE8RmzoG+hnxHH5vJDNQzI/tXH+JT
	 9iGzWgvvtgDCibbUaRFXXcL+fAmSnQPKG6Y+zAnthlPGpCxB79zPDMNhTksO2KipWxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797369725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95PM7k2wsz5TNgCjHN5llAArtwWRKO7zBVLlFAz6ZDU=;
	b=FI6Ct/nfOFizDyin5PLBoDggBZ5I1wAmUV4Sh6+C8WyZUDedunbTHcI/pDgOJF0qy0DT
	 /hzd4ASyGKTOW0eFqoA0gL65AK3ddWYwaNolVYXdjuQCFsEYIzfckl3wNMd9eHJXcRFSr
	 5DT5rZYIT9XKvq5zDqVGz7z14+UjlJGm3U3riBJ7YocvY8KK3aChM3XsuVzs1N54qa0Ii
	 RxtO54a3NgVdBy3bd8lXA4oct007gXdj1/eA98VMvBjgfZucn+R+b22EuB1q12TUc0R0Y
	 VflsWhD7aYH9r2aUDXD1gI5XnsZ0hKHYFlnBkGmp+faw4Fx3Zd+iO27ulTqtTxN1Yrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E0ED1F00936;
	Tue, 15 Dec 2026 21:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369725;
	bh=95PM7k2wsz5TNgCjHN5llAArtwWRKO7zBVLlFAz6ZDU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aXyEYO5CEKDMtLlHrg/fu8RWuRaqJE+2PablwB97TuEJnmLHU8GeJDaS0A0xupAlf
	 8+y1pD22QZydlR1WSNcs2eer2qJXCbfAOUW2yMDywXodJyhalfi6Er2W/Mtjh0wQby
	 J5uI6Q1ytEGqSwUykQQr1UJJtZCIvOrtmW8eJz5baixLyhGIS3nzwnMqVTEZ6enp9v
	 gLJpNx27i4KkbZx+8yGjq6aVJJb2iK2ReQIDKyURvN7avr1/FMPnGN8J7+0f8JItoj
	 1J/Z1B65a9dQZ1Sg0O99vwKm91UXfLCreALsjj0LzXGkEJNMZvje7TozRhdV8ilXRA
	 UP7xpoBwuIX9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E68854360;
	Tue, 15 Dec 2026 21:22:04 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 15:22:05 -0600
Subject: [PATCH] platform/mellanox: nvsw-sn2201: Fix double put of static
 device adapters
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
Message-Id: <20261215-kbug-l2887-v1-1-d3f43dfeec57@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHyvIWsC/yXMTQ5AMBBA4avIrDXR1v9VxKLVwSBIi0jE3RXLb
 /HeBQ4toYMyuMDiQY6W2YOHATS9mjtkZLxBRCLlgids1HvHJpHnGZOZkgUqHStjwAerxZbOb1b
 Vv92uB2y29wD3/QAOVJhrbgAAAA==
X-Change-ID: 20261215-kbug-l2887-37a39eab4add
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Vadim Pasternak <vadimp@nvidia.com>
Cc: Michael Shych <michaelsh@nvidia.com>, 
 platform-driver-x86@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797369724; l=3484;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=wWivU/YSwQXuFqf+E3CdXzXkhUSuMousstezGuS1uF8=;
 b=EmYGs5qk8WzNaSuN2yCmyXHgr9SPAVFsD26RysnGqQofgpW5CPL165sk0n2q0LPlMab+kw6LD
 eyJ4ERQObEhBsqf1kPkPSl7P7RAJAKQzHWjndrolmLfL5YOjY4VEE9R
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

nvsw_sn2201_config_post_init() drops the adapter reference of each
static device right after looking it up, but keeps the pointer, so
nvsw_sn2201_destroy_static_devices() puts the adapter again on board
removal. The static clients drop references they do not own, which can
warn or hang during adapter teardown.

Put the adapter in nvsw_sn2201_destroy_static_devices() only for the
main mux, whose reference is held.

Found by a static analysis tool.

Fixes: 662f24826f95 ("platform/mellanox: Add support for new SN2201 system")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/platform/mellanox/nvsw-sn2201.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/platform/mellanox/nvsw-sn2201.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/mellanox/nvsw-sn2201.c b/drivers/platform/mellanox/nvsw-sn2201.c
index d4d1970c47e4..f5f2bd8711e1 100644
--- a/drivers/platform/mellanox/nvsw-sn2201.c
+++ b/drivers/platform/mellanox/nvsw-sn2201.c
@@ -1013,7 +1013,8 @@ nvsw_sn2201_create_static_devices(struct nvsw_sn2201 *nvsw_sn2201,
 }
 
 static void nvsw_sn2201_destroy_static_devices(struct nvsw_sn2201 *nvsw_sn2201,
-					       struct mlxreg_hotplug_device *devs, int size)
+					       struct mlxreg_hotplug_device *devs, int size,
+					       bool put_adapter)
 {
 	struct mlxreg_hotplug_device *dev = devs;
 	int i;
@@ -1023,7 +1024,8 @@ static void nvsw_sn2201_destroy_static_devices(struct nvsw_sn2201 *nvsw_sn2201,
 		if (dev->client) {
 			i2c_unregister_device(dev->client);
 			dev->client = NULL;
-			i2c_put_adapter(dev->adapter);
+			if (put_adapter)
+				i2c_put_adapter(dev->adapter);
 			dev->adapter = NULL;
 		}
 	}
@@ -1258,10 +1260,10 @@ static int nvsw_sn2201_i2c_completion_notify(void *handle, int id)
 i2c_get_adapter_fail:
 	/* Destroy SN2201 static I2C devices. */
 	nvsw_sn2201_destroy_static_devices(nvsw_sn2201, nvsw_sn2201->sn2201_devs,
-					   nvsw_sn2201->sn2201_devs_num);
+					   nvsw_sn2201->sn2201_devs_num, false);
 	/* Destroy main mux device. */
 	nvsw_sn2201_destroy_static_devices(nvsw_sn2201, nvsw_sn2201->main_mux_devs,
-					   nvsw_sn2201->main_mux_devs_num);
+					   nvsw_sn2201->main_mux_devs_num, true);
 nvsw_sn2201_create_static_devices_fail:
 	i2c_put_adapter(nvsw_sn2201->main_mux_devs->adapter);
 i2c_get_adapter_main_fail:
@@ -1333,14 +1335,14 @@ static void nvsw_sn2201_remove(struct platform_device *pdev)
 	/* Destroy SN2201 static I2C devices. */
 	nvsw_sn2201_destroy_static_devices(nvsw_sn2201,
 					   nvsw_sn2201->sn2201_devs,
-					   nvsw_sn2201->sn2201_devs_num);
+					   nvsw_sn2201->sn2201_devs_num, false);
 
 	i2c_put_adapter(nvsw_sn2201->cpld_devs->adapter);
 	nvsw_sn2201->cpld_devs->adapter = NULL;
 	/* Destroy main mux device. */
 	nvsw_sn2201_destroy_static_devices(nvsw_sn2201,
 					   nvsw_sn2201->main_mux_devs,
-					   nvsw_sn2201->main_mux_devs_num);
+					   nvsw_sn2201->main_mux_devs_num, true);
 
 	/* Unregister I2C controller. */
 	if (nvsw_sn2201->pdev_i2c)

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-kbug-l2887-37a39eab4add

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


