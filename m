Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290246;
	b=AmoNjpwZe0tGfVb8FNT2nefxbSXd6pkf7W+zVNbDqvDuXs9sg+jPEtpbmJtTQEGBSP0r
	 4Ni6+I1x20QEA6Hk6lclqOte8kMPcJV3dMmk7TfOnBuYCeVLYfchSIz/1Jf0UQBWRCtjF
	 SstNrfUTJi351udOAsF5bo7p5G/B0GtgtiofzDBxY/a3Rn2T6pOTC6kzchK1OZeZMg44/
	 ZhVc/JM66LvNUJ3jBU40zGVDk2UX/w5dD+9n4e3zNs5x8QaYxaB//CsnXPos0QGXZKJDx
	 T5Zcmo7IXlAj6Gn8pQe2Dww9kGqWhW6e0/akTUUchMcpFLRV97SJt1AFFoVxHyFgg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290246;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=Xjvm/jMZLUnqyLmxqfq1A+GKFaJjyYEeZ5wDFhyijuY=;
	b=dZB9OiOEuFt8Jz2Q6Bt3DEnrX9aYOXuQVFjbe1XpyTwJ8DV+wSOigUWeZnWNzw54H8DE
	 i7HP3Q6RTZ4QgeKUefsR37vf3mqQhdfgeXzCaiWObJpjHnZDatR2IaFGNwEAYJUfljVV6
	 oWJXhF5rEk62JHR4r/zsBiPu7mKeZs4Lq9nk03Z58YqlSzaUOgxR/6v/7XeUmqgByyk5J
	 edA3cL/L+ld2eRGm1910SSu824VHU10ap+MXnr2W/iJII8Yc6Ih55T9mvCFJQ1t1L+ydz
	 POXpvi1Pmh+X1EDUFHXapJ3DbL58IzWsDzHqxbbHUD0ZcAUqQKf9kc2qnWso8gDx3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=K4Gs2stc;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9117606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 23:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9117606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=K4Gs2stc
DKIM2-Signature:  i=1; m=1; t=1797290242;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:Gpl//jlfJDasioiASFTO3v+hzEzO
   MdGUEkNFFe1WXGlP9w9JvTA/E0vFzw5mKh/ntjxfgGdQnmDt21FjlFe2CYg0XviOj/HIyZqVPIo
   51/YkPIvFx8ZAXAIUik7RTjDx49kt0grHk84KUV121e1WlnLmqqsifB8ujHmkvw2g5ogzHMrh/T
   0tdJcyh+45bgzsPWZl4kjFSWtmK8NJfMpI8n93h+iOaTOb4safBBJg5WIP7UDSdqdpDIBrXOP7+
   blFvgoL6170n1UWAe+M5+y36oY6RUOZDDeMO9N/+A1G98VfAWcKRLr+Y2GFS8/LsmELORv9FLxx
   8lbuRrewYUXZtg==;
Message-Instance:  m=1;
 h=sha256:
   j6Jk9EfQQNdf1APlFo0WuJT76FklQoewwpm665Ax4G0=:
   H6lTi7k9XDFSUPB2kNwIO6yqE8hXiJFiPOdkXXI1PPI=,
  sha512:
   oTDui9RlSBOov4ug4HOEmB84dakAOXwYb5kL8Qlfu0LjvdxwuiRDrVyCBG/sxSmuT/M2lPI3y2QawwM2CNshXQ==:
   fqNAIWEI0l/CwuuHXeKlsP1w5LEeJQRtSZDSxO5bzaAETrAb7EA/T+bLWyCp6weSh2WtoMzHCRQ5DRNZBg4PKA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797290232; x=1797895032; i=w_armin@gmx.de;
	bh=Xjvm/jMZLUnqyLmxqfq1A+GKFaJjyYEeZ5wDFhyijuY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=K4Gs2stcbAA+u1oC2V77cbL3p7acw8jHhKYXO2PkpvSe73OFL8goq+Bg7ROZqwcW
	 1DSpFFo6I3fkPOMIz/4oBBuUbV7QZ8JLsjRyrzNrbiBmIki96mw2A7O8NsDH82YfZ
	 vPETYFAh8yNwDvdyYCPCRzMdzRMBjH4xtA4hsyREm9kNsw8mjqmd7LN/y8dk7NQgZ
	 Asa+Oyd2rDCDGBJX0mGL9EjxrFxM6MdxIoZknpt1ILbDi1mg24eLQQN0jhNJ6J/GT
	 S/cCpgI3/PyqYLN0Aesa0EYGVcs9Ok6p2F+aaMZBKIgukVGWw7zw0FW37MlTJMmHb
	 bTRFvagAri/2C4rERg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MqaxO-1y883E02yW-00mbO9; Tue, 15
 Dec 2026 00:17:12 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2] platform/x86: dell-privacy: Fix Kconfig dependencies
Date: Tue, 15 Dec 2026 00:16:20 +0100
Message-ID: <20261214231706.7504-1-W_Armin@gmx.de>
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:80ZcUyeVwb9KYAmU7tP8zKZH79xKv9rPCnUgcgl+wBfgO5lmlon
 FPOvf198J4sjcX6AcwzOXRvvpujLnK/D/U3ZnyYN1q7nnnlE25X9+Swebdh8iqNfyYlg/V6
 vceivwwcVAo5qYFTLSBn5cTqVSJuZGnM4qo+phpyJ5hn5aHMwLJuOhoxf/y7i7zYucnjCuZ
 2KIDXnsBwZXQ6IxBFk63w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:YbW85FlZ2H4=;OtLgoNPtT4DGHvXuE6XNxCc+9S+
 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

The dell-wmi-privacy driver registers a LED class device, so
CONFIG_LEDS_CLASS needs to be reachable. Also select
CONFIG_LEDS_TRIGGERS to ensure that the trigger interface for
the audio-micmute trigger exists.

Fixes: 2cee4d0c82c0 ("platform/x86: remove obsolete calls to ledtrig_audio=
_get")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140907.TmmboDVr-lkp@=
intel.com/
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
Changes since v1:
- address review by sashiko
=2D--
 drivers/platform/x86/dell/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell=
/Kconfig
index 9f0016056d7e..fd1371bc2fd6 100644
=2D-- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/x86/dell/Kconfig
@@ -218,6 +218,8 @@ config DELL_WMI_PRIVACY
 	bool "Dell WMI Hardware Privacy Support"
 	depends on DELL_WMI
 	depends on ACPI_EC
+	depends on LEDS_CLASS =3D y || DELL_WMI =3D LED_CLASS
+	select LEDS_TRIGGERS
 	help
 	  This option adds integration with the "Dell Hardware Privacy"
 	  feature of Dell laptops to the dell-wmi driver.
=2D-=20
2.56.1

