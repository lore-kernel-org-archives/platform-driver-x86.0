Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180558;
	b=l+/3FvpilGMXAhRlPoA9eDf6abfrz2yMogSpYPFIi5QczTlMHb5OAv4O1C+0jPqbnOyH
	 k8n/rcrmU9FYzzOvgU1KLTgFvsNE2K0J/88diCN+93m8Ho6lnm0oyp2G693KbpcuC7v7S
	 gc3EBqjQAE+yCTH0ZSMU2o3Ar7Fxd2DhJ6f3WwNVogkGhcN/v1rsd+M5OmOkmlH5aAkDe
	 hTyNHE+slaChXqBr30VSOnBoNjI2VThM7oP+d2o1K0OPcItl5lCIRVe0kD1yRQuTFtT6e
	 PNeNXmTNxCH1s+3/CiaHCO3rRyRcSLg6x5owO3gkmcHKINmLlIn5FHnkdkRRpXQzMyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nj0zLZ7Gv0Q+9/TowlNY21ePBGyRybUhI70wZoQglRs=;
	b=oo+JY7mWdc+w5EtgsUt4ceO669Zr2MIdYVEMXkKOUEQXOLFH+SzeiFKIJFa80Fyyb4Vt
	 O9RYJUOELQgcRHfPmfw5vrzR3u4y4wFogv71ghVGIOOS4za4kflmbemJ6UflE9xVMPKwx
	 YGg+NSdAjmL2Byk5E3zOsQA/AG7HTJUfdverY4sS/zJAHe8kzajNTbJgb7jkXXJtTErOQ
	 b1lsEgEjtvMxxy4lA14UMCl0ANLk8wF3e1rxzfexjfkTBxSDemk3tBLV8WVuU6/Fdtldt
	 yXVw1AlHc4S6RSMnBxi4XOYhC4ueqUM4haqh3XHz4BWcS64rK8STIf1+izKAhXlFbNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YTX+E/it";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36250606A331;
	Sun, 13 Dec 2026 16:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTX+E/it
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180557;
	b=X0GPaofIkixIzS/lc++frzyhD5z5w+91wWcmYq1TXalJ4jusDPybN0cea0RG4N//YVCL
	 kGOIF0Ugto586lFBGovCaNYNbI9O7i3VoyE74AEaX5fxy74ZlJHl0+oELU9RDFTrX57mg
	 XZSRnHPsvENzAW++svuD4Pzdk5QtxJopMcnmkOBeBUrgypy2o+FswWTGSoLFn9V27qNYu
	 1q684COEtBhYsl/w44LYJx5InA1CZRf8/Nhcg1NyXy3r0FzbYbKJLGz0LdRbSvgWm9AKi
	 wa+3l+7IohSzUq0pYwEEEwyJ47HA97OkfF+NZaRSS1xDxSbD9zua15xcEWlsrZvpIsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nj0zLZ7Gv0Q+9/TowlNY21ePBGyRybUhI70wZoQglRs=;
	b=i9WCpQ6T8nzoDy1z+D+DMAHj3CmseteRvYGIlJTN6arJw9hykTPtQGsCVFV9azesPeaX
	 1vCrwOgZJdzen3e1shTVUYA4LRMMqn/epSFn45B4JDzK60p0q7c+fuqLdIWc4EIEvigmV
	 8LpHtaPrTIFTK7tbQ7JQ8unJIp+sw4KfiAiUU+isRixgXt99ixG2DrJIK3w5xI1GdPtuN
	 zlkkb8K3+n0C8Rjran04ywRn60rUp8SQz/+Xcf9R9TDEFjXrYoDYb2TFGiqqUULHPkw1f
	 nruvVN+FsVj/PcSOXNUm/e7SaPRalDf5ofuhLUYAQNsVudFctO2DbE0oRqYcA1C3MSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9DFE1F01562;
	Sun, 13 Dec 2026 16:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180557;
	bh=nj0zLZ7Gv0Q+9/TowlNY21ePBGyRybUhI70wZoQglRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YTX+E/itAHjkBuKWxLpVe342JqnQ4lp5GrOEyTSHKBoWs7YVZedbMaArWW5w/Pasv
	 aKz9u4T1j/C41vpZHNdKG2ejtcUmOaGvVpf594iS2+bF7kGRtW8G/2qicX8Fv/9Q9K
	 jB3lOdHiT/xJwFOJxMEIk8+uD6ZJObnA6OO+9uelekdLkFmK4MzBmxm8uMEGQKGsnT
	 SAQ8QZybB3aNl9nETRpSWZYvXAN1J4OK50/ZLxJ0kwUR0A1hDVk0mGc40/OWM/x5ht
	 NBhyqoaWSqrEoi5fG3kq2t/YlKXAreDj2dpLnmLv6h+8SQWNrgGAZ0iJY28IYsmYVc
	 2hLwYmeX1Eq5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 387CD5357E;
	Sun, 13 Dec 2026 16:49:16 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 17:49:16 +0100
Subject: [PATCH v2 1/2] platform/asus: asus-wmi: Rename asus_hotk_* PM
 callbacks to asus_wmi_*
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
Message-Id: <20261213-asus-wmi-restore-charge-threshold-v2-1-0d87da032862@yandex.ru>
References: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180555; l=2599;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=0/GpA9Nxpq2Ejac8J7kjBOk+FbRFnRIDkMfwrgtf0kM=;
 b=sphERhAlUWPG9+gI2KbQQ4tAcpx6+MQDLQ4LO/Cuu9rQSeXoCNFsHQOUbQSq+ENtGZCFFEydA
 2VbpyJmb+w7DlNZLzL7nIpkJ0/cXJ4fEgorLNntcz6tToO/YlyDcHnL
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

The dev_pm_ops callbacks in asus-wmi (asus_hotk_thaw(), asus_hotk_resume(),
asus_hotk_restore(), and asus_hotk_prepare()) still carry the legacy
"hotk" prefix, even though they manage power management for the entire
asus-wmi platform driver (rfkill devices, keyboard backlight, OOBE state,
tablet mode, Ally MCU hack, etc.) and have little to do with hotkeys.

Rename them to asus_wmi_{thaw,resume,restore,prepare}() to match the rest
of the driver. No functional change intended.

Suggested-by: Denis Benato <denis.benato@linux.dev>
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/platform/asus/asus-wmi.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index c57908e6c..f5b6d4927 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -5405,7 +5405,7 @@ static void asus_wmi_remove(struct platform_device *device)
 
 /* Platform driver - hibernate/resume callbacks *******************************/
 
-static int asus_hotk_thaw(struct device *device)
+static int asus_wmi_thaw(struct device *device)
 {
 	struct asus_wmi *asus = dev_get_drvdata(device);
 
@@ -5424,7 +5424,7 @@ static int asus_hotk_thaw(struct device *device)
 	return 0;
 }
 
-static int asus_hotk_resume(struct device *device)
+static int asus_wmi_resume(struct device *device)
 {
 	struct asus_wmi *asus = dev_get_drvdata(device);
 
@@ -5439,7 +5439,7 @@ static int asus_hotk_resume(struct device *device)
 	return 0;
 }
 
-static int asus_hotk_restore(struct device *device)
+static int asus_wmi_restore(struct device *device)
 {
 	struct asus_wmi *asus = dev_get_drvdata(device);
 	int bl;
@@ -5486,7 +5486,7 @@ static int asus_hotk_restore(struct device *device)
 	return 0;
 }
 
-static int asus_hotk_prepare(struct device *device)
+static int asus_wmi_prepare(struct device *device)
 {
 	if (use_ally_mcu_hack == ASUS_WMI_ALLY_MCU_HACK_ENABLED) {
 		acpi_execute_simple_method(NULL, ASUS_USB0_PWR_EC0_CSEE,
@@ -5530,10 +5530,10 @@ static void asus_s2idle_check_unregister(void) {}
 #endif /* CONFIG_SUSPEND */
 
 static const struct dev_pm_ops asus_pm_ops = {
-	.thaw = asus_hotk_thaw,
-	.restore = asus_hotk_restore,
-	.resume = asus_hotk_resume,
-	.prepare = asus_hotk_prepare,
+	.thaw = asus_wmi_thaw,
+	.restore = asus_wmi_restore,
+	.resume = asus_wmi_resume,
+	.prepare = asus_wmi_prepare,
 };
 
 /* Registration ***************************************************************/

-- 
2.56.1


