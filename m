Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.16.114.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052731;
	b=ie68VzND5rTrys+shdeE/leH/mpGPFSzjOIjBAGwcEcm7CMGGh8FSpOFMr+egt4p9AEC
	 0AkcMzmshE9cIReSgme+r5APz+XQByasWEiMjr3a+vtg7pjm5NEtjFh7lJnqOBNBk2PUj
	 LTyxh+thhob2dGPEPMN+8kGlaRtueykj+8LhYm8Eo8g+PEfCpo2QRD8DT7VeDqWNyMTJL
	 DggdarPz0pYPx38B+ExvJzQVn+BCBRUBIVzr3CoFQFRuPdnU3SZ2FBs7iYWPxA/nyAEu5
	 CnLZvXClUC9fyYXY65lep32Vm8aS6h3+lf86P8hMxQXL6iptEE9wp3seGLHngIGmxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052731;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=9pDp3R2ffW/WomMmPV80WR8oj32YIzoa2PMpAJMCDjc=;
	b=A0WDrDn9ZD1IaheQocVV2RQKLz9y7yodyarsEzXooLp4gkCJgkejhAU+fsmQaT21s4Co
	 vPW/3hQu3mhM8o/2p3KXOSYB3F13AHHZEyrV7gJPu0RR1h4m/L8Q11eRuXP482TXhn/3F
	 0w2RCmLPAX01lX7d4Qcg6jdDGGxhuTHA3l4ubY8b0BdlRK2lFQhuA0pw0u+DJPF58TL67
	 IlZvNZjO9r/WENAnTy0O5mWfld21yCSzBBZtHW9MNGrO1CsOwbgD9/abtRTGCVZPsXQh4
	 d+083ihC/2gtcLxz+EQShvRHS4WJjLUO1fHJMpye9ntI0IBrm2KkpQ+nbJBjaK/27sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sedf.de;
	spf=pass smtp.mailfrom=sedf.de;
	dkim=pass header.d=sedf.de header.i=@sedf.de header.a=rsa-sha256 header.s=20180621 header.b=ggc6xdM+;
	arc=none smtp.remote-ip=94.16.114.15
Received: from host.sedf.de (host.sedf.de [94.16.114.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5895A606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 19:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5895A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sedf.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sedf.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sedf.de header.i=@sedf.de header.a=rsa-sha256 header.s=20180621 header.b=ggc6xdM+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sedf.de;
	s=20180621; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=9pDp3R2ffW/WomMmPV80WR8oj32YIzoa2PMpAJMCDjc=; b=ggc6xdM+JCHe24hHJHF5zPZi7Z
	NYDvXW+FayfNrC8DgyOuNfnL3IDMRUsMo2fG75PxoX/+jmbNHTWdA6ZaeCkzYbjAYiycBMv/nw+qS
	9byqmX3NpJoDoHteXWDGtp8elQ9dfIfJAeoLKKv19k80BPeaqI2f/Qwg95JdTAMsOq4g=;
Received: from dynamic-002-241-178-116.2.241.pool.telefonica.de ([2.241.178.116] helo=tf.local)
	by host.sedf.de with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <sd@sedf.de>)
	id 1xgRba-000000004iV-1xgL;
	Wed, 23 Dec 2026 20:02:30 +0100
Date: Wed, 23 Dec 2026 20:05:26 +0100
From: Sebastian =?utf-8?Q?Dalfu=C3=9F?= <sd@sedf.de>
To: Armin Wolf <W_Armin@gmx.de>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: uniwill-laptop: Add support for the TongFang
 GX4HRXL
Message-ID: <aywbdkr2QOS2jKrw@sedf.de>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The TongFang GX4HRXL is a Uniwill GX4HRXL laptop using the same
feature set as the TUXEDO InfinityBook Pro 14/15 Gen9 AMD family.

Add a DMI entry using the existing shared descriptor so the driver
binds automatically on this machine.

Tested on a TongFang GX4HRXL: the driver binds via the new DMI entry,
CPU temperature reads correctly, both fan tachometers and PWM controls
respond under load, the keyboard backlight and its hotkey work, fn_lock
switches the top row between F-key and media-key behavior,
super_key_enable disables and re-enables the Super key, and the
remaining platform sysfs controls and writable battery charge-mode
interface are exposed.

Signed-off-by: Sebastian Dalfuß <sd@sedf.de>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index a72155ff0f48..ba6e20b9e9a1 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3336,6 +3336,14 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
                },
                .driver_data = &phxtqxx_phxagxx_phxaqxx_phxpgxx_descriptor,
        },
+       {
+               .ident = "TongFang GX4HRXL",
+               .matches = {
+                       DMI_MATCH(DMI_SYS_VENDOR, "TongFang"),
+                       DMI_EXACT_MATCH(DMI_BOARD_NAME, "GX4HRXL"),
+               },
+               .driver_data = &gxxhrxx_gxxmrxx_xxxx4nxx_descriptor,
+       },
        {
                .ident = "TUXEDO InfinityBook Pro 14/15 Gen9 AMD",
                .matches = {
-- 
2.53.0
