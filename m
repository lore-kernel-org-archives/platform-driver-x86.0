Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130746;
	b=4gbQRsFjBcMs5F4PV8faLPZXTR0+ivohI80btp7HQhhac3qyRjcxlo4fMKrJaK8FI1b4
	 0ynw5AvHH62He+QYK0tI5nGJHDQMd20pFm6qYXUQ86zA/NeJ3Q/SXjp+Vw1tAf/We4ZCI
	 wvlVnLs6qbNs1hOeJiQDHUN1HiyNruPc/cg3OcGmXVLoDe+O5a3J6UIGXghiEAq7ShGiF
	 ogp6GZO42zZvWlZjfybRGEWA4UFewz4Y+9xISI7U6tnufpTfO3LPy/0qWCEYAmhkRgmSZ
	 rY/X5/KBOI0k67F6QIepNU31Zu7NuvcP9+1x0gcT607zBIPHCn0CuUoOtb+DJvJNOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130746;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=GcTvFYWSUYHdYT7QHQUwaijKh5PnoW7F8auzRTrR6+8=;
	b=h5A72oYHg6XFMNAGwscP7DKvqm0eHk8GNsxaOEAp/cUWoHyFTa2o5uWzP6VJRdq9OvDR
	 Gz6/bCbqYB6TjuqZcqydE8HN7Cor5SwdNHNIUVT5Ll4VoU+JXIh+q9NBZYEIZYVxZMosB
	 4KQfbxzweRIdZb8+ifI6wmI30aNcVLizAqRrY++YyH8ZOrgej+QcK7QXnwTJ9JaO2OFYz
	 lyPkUFdxZ80ClpIfi4dVUNr26n6nAVsjfm24HTaXLcOSnr7ptc1LNsnT3FXXlAF6JSBrj
	 5alwCL0nx8eP0CTP1zbw+iYCkXCeih484dyXdg3u//mp6k/BfzwFcua+cEbo2JWE+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=mRBNzmIV;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07816606A327;
	Sun, 13 Dec 2026 02:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07816606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=mRBNzmIV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=GcTvFYWSUYHdYT7QHQUwaijKh5PnoW7F8auzRTrR6+8=; b=mRBNzmIVJ43MU14m5/v/BxoJWF
	QE1inlyCOoRu2gg/m6FvSoHdhotaXdg02jQeRFTT92uOhqhZfVAYDODtYG2j9vuAWiFZv/C4dyWGz
	qsgeIRMUurabwqgIh5It09RZSaAy0SQuzpgLJcKyCvj3uIH93rkPi2X3G5GqUrduRQ8uWvDJasCB5
	DKFeWBf8fEnOa2A/PJpPsgPkrcfL5S3z9WtSzSZFlU9s9hVlMgto+e6JDiiZps0WW+QyOyMKA9rOq
	MuG/NzfR0Q6ko8pYFzyItMIsbk+nNWVgvHVD6i7YyQdflJMWMqwrDWfKWWJ6ncemi+tGgFSV/P8CP
	e5Dpksaw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcZnW-002ZVJ-1f;
	Sun, 13 Dec 2026 02:58:51 +0000
From: Emfox Zhou <emfox@debian.org>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator_registry: Enable fan profile on Surface Pro 8
Date: Sun, 13 Dec 2026 10:58:40 +0800
Message-ID: <20261213025840.2041964-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

The Surface Pro 8 performance-profile target has a fan subfunction, but
ssam_node_group_sp8 references ssam_node_tmp_perf_profile, which does not
set the "has_fan" property.  surface_platform_profile therefore does not
forward the selected platform profile to the EC fan profile.

Use ssam_node_tmp_perf_profile_with_fan so that switching
platform_profile also updates the EC fan profile.  The fan itself
remains controlled by the EC; this only selects its policy.

Tested on a Surface Pro 8 (SKU Surface_Pro_8_1983): has_fan=1 and the
platform-profile choices are low-power/balanced/balanced-performance/
performance.

This applies on top of 3c2ca14d ("platform/surface: aggregator_registry:
Add thermal sensors and fan to Surface Pro 8"), already in pdx86/for-next.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/platform/surface/surface_aggregator_registry.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 1bab30c5b..b3bbf0ca9 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -358,7 +358,7 @@ static const struct software_node *ssam_node_group_sp8[] = {
 	&ssam_node_hub_kip,
 	&ssam_node_bat_ac,
 	&ssam_node_bat_main,
-	&ssam_node_tmp_perf_profile,
+	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
 	&ssam_node_fan_speed,
 	&ssam_node_kip_tablet_switch,
