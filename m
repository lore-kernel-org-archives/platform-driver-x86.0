Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024189;
	b=bqOhVXouiZf86GDPjQqAg6bMV+ttLtHVe0vtCsnL4CFx4Q4x+nkXrb3cBW5Ga789OTie
	 ZCqbdrh8oNnAkoNqeQgKqbWNZ4Nz7dEtHDT+1BakRMrGQHzPwjd4GLANMpzpK78HOJKLn
	 SUq5Kp08ArcwLE6fKXFZr4mkiSAxJ8gHxFFxMZVIEYCRVxqaLSKE4UIm5MbEduFZbghMi
	 u0krSy18NBuRDJQOweGQ8fuepEY1OTL2J3Ka+lctOPK/1S3b1EUkIuZa+Q1bscU1T9viG
	 q1kz5mW7pQWKwlEHtQaveaFE/HTyurvpd2i18sTJCP+sPHvONoHpGKoAGiP7sY0kGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024189;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=CHK01OJuDBx9r7UGicdsSrm18PuKQZoyOQKD1HAdEaU=;
	b=4xXVbO5cxwyGmU7aa61UM4UmsJoZgkFKDnKvrisN61ttOte+3RemK+7BEPZjkt8sSX0Z
	 /uWfDaauE8BXiAMNbwSQHMu5jy5lMqLgga8peEe1+iKOjebsyf/xtLz7tmB5ZvPIXfvIH
	 HY/fG3mXY1XqSBQvIXMKW4GbFVNMOIlaUtYqJegg5iHZpPH1qOJd75sfXb0KJFhZtHN3v
	 e7sEuukIH4P++pS9btNDAxQComTak44g8ShzP0wz9u2gWg4n+oDcgYZMB4yGDdT8s361a
	 hggcjDdYvz0IS1P41PqltnNJxOrNEkf9m1l+p02hjg7RhjlMv7JA8oFHH0Kw/f5fXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=O3EYFMfz;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89058606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 21:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=O3EYFMfz
DKIM2-Signature:  i=1; m=1; t=1797024186;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:ADpVbcLKt2oduj6W2AvRuaKoKy+n
   BjdzkPrSoPKE/YytsFv4/LIbVjeVie1lrwJ8oWaCizUyHNae7mU92oaNZz/vK+8j0e7AignhlNK
   AxEvteQOPRr9jIWQk7GJjOWHJJo34jfEcsKnkeFCf9JFO9TioQPTMSp8zfKdZLFB28ZSKZE3EJl
   9EPYiXCJ+m2oShkjdXNOHADX+CsRLarKGNyKSgoIXFSfpsxh6MohXUO2qtYudw2WfuzgTg+eVWu
   cuN3a1LzNl6au6R4tkQTBwfX95KQycR/iGdoXMvuphlr70v4GdBFhQjsxbWI1qSEW+haV7XHW9s
   XcuUc9F7iLoM8Q==;
Message-Instance:  m=1;
 h=sha256:
   emNStToU0MOIp1che/37Nuxs/BsffMX2k1iAdO3eHbo=:
   OgYMX2mFXeyajnJhcD3HE4Axw+MR8ZwNJ49RnNMgLeY=,
  sha512:
   71Y/fJCILO7BAaZM2Lj7JnJP7wMp/TDNdAm7lBZLNGjZc04kfKFmjbwPO9IrdVqF2hvOs9QIpZ8YgN8K/Cm8uQ==:
   mQlpd+XXVYx1oI8Jgq9lVaQHhSLUOas6neiCIPYpbhRGzqbwQ3No1juP09O38qD9O+M/M7+STBKKtkeDzMrqOQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797024173; x=1797628973; i=w_armin@gmx.de;
	bh=CHK01OJuDBx9r7UGicdsSrm18PuKQZoyOQKD1HAdEaU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=O3EYFMfzJJeaGTj7dV9MDqYujt5mVzO0zLVV0Ukamd7pZb1UnO4aGupD69+WbqzZ
	 yEH7nQUG4NztlbF7gdeZZd8qw5j5zcpVI1LlobMoTyiZLHhgwGlIU4PbZxvHyycS4
	 w1ijCaKR6xhFdWJ+Nlc1h73P15FMb3w1ARZIfnUiKsQvfXkVgk7eZX3cai+8CNkRT
	 HuPm1FOlY+Tvh6Z8sFjlDN0pACda1r5TjRbTPivHtuJy/kr01mFp2LvJH4CKJH8m/
	 Z7P9XbptKSkwBupxb4VTbmSy/4tv1gOSPQxDCEwaCsFVQbcebcmKovJ6cIXOIZZK1
	 klwVrZXWsgJOQxoVqw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mwwdl-1yNEHu0JZL-00yRtN; Fri, 11
 Dec 2026 22:22:53 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: dell-privacy: Fix Kconfig dependencies
Date: Fri, 11 Dec 2026 22:22:19 +0100
Message-ID: <20261211212241.294067-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:GvXl9yfnem5L80uMV/1SBKeris2YSmLNv0bLrNbyKPOMyeRoZcn
 GWqQAZDr7P4jSqHj5at5viMcNvXiNA6nHis3a9/baY1BWYMsNmmccOnSKrZVUdlpdSpxt5F
 EDNkafycTuIdMSKRQAsF/DBA1OXJrsPqzUVr1AS7TGAqf1r5R4poGRP9C8hGaKpANNkMmSe
 vqoFn0Ll3iuOn//D0RDiQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+YX21kJBwiw=;HHR7D/NbdiqBSgCm48LY0P2D08g
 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
 PTE=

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
 drivers/platform/x86/dell/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell=
/Kconfig
index 9f0016056d7e..d135ad2830e2 100644
=2D-- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/x86/dell/Kconfig
@@ -218,6 +218,8 @@ config DELL_WMI_PRIVACY
 	bool "Dell WMI Hardware Privacy Support"
 	depends on DELL_WMI
 	depends on ACPI_EC
+	depends on LEDS_CLASS
+	select LEDS_TRIGGERS
 	help
 	  This option adds integration with the "Dell Hardware Privacy"
 	  feature of Dell laptops to the dell-wmi driver.
=2D-=20
2.56.1

