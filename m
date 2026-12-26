Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275086;
	b=XoX6aJkeql317kX84nir0yCro2LL/xxlED9DppWj2FlJjIDl/IU+TltGpYIyTBUOSLPr
	 +/OqfV/7ei5dEdu1NndKY5q4xLYMgIsO0liOsiHuiH7ICcQx5puQ2/LOjXKTEn2toKCkk
	 QyEpBAvx1cUhI67TlW5VtfuoLhXGAQY+PiMyPk+W/pmNVJibP2loWFJ23f9pUZ9OSDHRW
	 LHlWqhYVNqKCFapJi/McURwYCNLXhmkflWb4Oag19JC1ycVlMAQolDaVBg350bbMzDNqv
	 ZxaEgmNhxI4rP4hTHVyyQNAQrzrqYsvDJj9VA0geAdr+eLUWaf6SRRWIhSPU+MsipGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275086;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=S4h3aSOXjJ7bc7rGGXlKYRPbYZB09dvEYbWF4BDOlQ8=;
	b=xKDfspni0k0cWpF8t4OLRl82jJP4NskaSqJLQ5SfA246Me3+SG7sI42DPVJiUWuNUTO3
	 9WVqhWJ8RZ3CxcHahLf4wgJnxzY2kq3p1T5AZ/Xh5j4Cq1GfuyDXQiPHeQ1H7G3lfV3Zk
	 +SRw2Cl/t3uYgP6E+y4ZwsVM80rABQ8p69o8j8VxJr7VAG5SKO5mgIXFX7z5M5T8s41C5
	 F1f2omAqblEBOQgu0/zC2uC5OAK/dGd+vMsun+cy7eVFtsHLR2dyAkFZZYkyXokAbvSt9
	 4TLbyqOge4EyH2KsBjDyWOotCKl9L3N/9pMiPysdTwMkcs2u1I0On06HqEtHlKlGdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="F5kADEV/";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D26606A31A;
	Sat, 26 Dec 2026 08:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=F5kADEV/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=S4h3aSOXjJ7bc7rGGXlKYRPbYZB09dvEYbWF4BDOlQ8=; b=F5kADEV/MNglbNQVZOc6kdqaIk
	MsG1jybyCiIjOZdVgtNSrVy2tgnTiINa5XyBdfaRXKsVLcVWn6YqiWedSjG5HnFBXNql/arDZd945
	LI4RRh81kTWRkQ7RZ209lzdnKy92aHWgURNACQ7BIE9jxJIGLdL0hYQNTO7lQzEwLkLWqyI3X6KIT
	cD4RbMRHSNTlxQuH+sB4jGjEBaNAASVmFybpdr3HEDzSd1FJG7AxB6FNVuq2IYmvi0SfH27Qp/hJ7
	PxbsXYv41kDsLXUcJ/1xwSixkvTl1JUmTGiPBFrIXCtt3fshZ9bHJAFhVztUaEpw+1gWggOeerh9L
	QMIUSmmQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhNUd-004X9X-0O;
	Sat, 26 Dec 2026 08:51:11 +0000
From: Emfox Zhou <emfox@debian.org>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] platform/surface: aggregator_registry: Add has_fan_min property
Date: Sat, 26 Dec 2026 16:50:47 +0800
Message-ID: <20261226085047.4-1-emfox@debian.org>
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

Add a fan speed function node variant with a "has_fan_min" property so
that surface_fan can expose fan1_min only where the EC FAN 0x0b
(minimum fan speed) command is supported.

Set it for the Surface Pro 8 and Surface Pro 9/10/11/12.

The consumer side is already in mainline:

  3bf1e349340c ("hwmon: (surface_fan) Expose fan1_min when minimum-speed
                 command is supported")

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
Changes in v2:
 - Rebase to pdx86/for-next without depending on other patches.

 .../surface/surface_aggregator_registry.c      | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 9eac55c..8787886 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -101,6 +101,18 @@ static const struct software_node ssam_node_fan_speed = {
 	.parent = &ssam_node_root,
 };
 
+/* Fan speed function with the FAN 0x0b minimum-speed command. */
+static const struct property_entry ssam_node_fan_speed_has_min[] = {
+	PROPERTY_ENTRY_BOOL("has_fan_min"),
+	{ }
+};
+
+static const struct software_node ssam_node_fan_speed_with_min = {
+	.name = "ssam:01:05:01:01:01",
+	.parent = &ssam_node_root,
+	.properties = ssam_node_fan_speed_has_min,
+};
+
 /* Tablet-mode switch via KIP subsystem. */
 static const struct software_node ssam_node_kip_tablet_switch = {
 	.name = "ssam:01:0e:01:00:01",
@@ -360,7 +372,7 @@ static const struct software_node *ssam_node_group_sp8[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_kip_tablet_switch,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
@@ -379,7 +391,7 @@ static const struct software_node *ssam_node_group_sp9[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_pos_tablet_switch,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
@@ -414,7 +426,7 @@ static const struct software_node *ssam_node_group_sp11[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
 	&ssam_node_hid_kip_touchpad,

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
