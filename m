Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.201.17.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974162;
	b=DyTnUOhLA76xKjAZIdn1YWl/KMSjdfEVNI3YqaNh2Eyx+L25tBUd4PCXFn9/x7S6Ep++
	 vFoqe6paXoiDVhTH+5drhb0dJjcIG69RQJwjUekeFiom4+2dRU0yK6Mak2uqOSQJgcfkK
	 scrhhSd55HHOZp3ntn5LItWvvAbipycr62XUKHHAdI6mvNCuLIfzUWeVM26qEGrWyh5h3
	 7Nl17QCKocI5CkY2njTLvJlj54gYYHdX/ZFfUAcNdIV8gYub0eKoyH29b6DqBlBbjpwrU
	 D2TDoBOTaAF08lDar0LTNCoFG0ZU5oevtccgpbeZiylzUYzXhWO0mIJ4HkhWNFAYiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Originating-IP:
	 X-Spampanel-Domain:X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=iO10p9xhmZSTl612WAlV/0xCaa3/GHdnUhvYWZONmlA=;
	b=MBTpEolVVoBqgq3+srqCve/z5rfop7eKy3KVAwKBfhxTozzkKtnoTvwlExT4P3lli/uj
	 Qr2ZUr9waEu1r3fDZDo0lvBr1q3ywvCGnC94szYS1RThJ8ZjjUcLQznTHT6YjIchUa1jp
	 dDCWwU8G7tAugRDVXeu5krnlBHMBlAPmWy2nJZJKiya7Sa1yfwOqkk9DSuZKlwEvJGWeo
	 BPNw/QfH3rW7Jgc8q5FtYkKYX7IVjFghZ8CHBi+loYG4k3yKuRX2S2Ng+IYKSLhaJTmZm
	 u/5VTJy5WLhhRv77pOn6tGUghk+ctAMVU4kNxJ2SY4rbDK+IAcF31F6GF/iT4E6kHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=leekindness.com;
	spf=pass smtp.mailfrom=leekindness.com;
	dkim=pass header.d=leekindness.com header.i=@leekindness.com header.a=rsa-sha256 header.s=default header.b=Hz3oAsUO;
	arc=none smtp.remote-ip=185.201.17.174
Received: from out13-174.antispamcloud.com (out13-174.antispamcloud.com [185.201.17.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EEC606A329;
	Sun, 29 Nov 2026 17:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EEC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=leekindness.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leekindness.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leekindness.com header.i=@leekindness.com header.a=rsa-sha256 header.s=default header.b=Hz3oAsUO
Received: from s11995.lon1.stableserver.net ([198.38.92.234])
	by mx321.antispamcloud.com with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <lee@leekindness.com>)
	id 1xXiv1-009LnX-2s; Sun, 29 Nov 2026 18:42:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=leekindness.com; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=iO10p9xhmZSTl612WAlV/0xCaa3/GHdnUhvYWZONmlA=; b=Hz3oAsUOVsBUFEjJdIs7abgGEv
	0XM6k8+8fTh70saEcg+HTzgikBzMpPSp+G1K9+lLyPk28MiZmfDlCciUXLDFFlm+nNlSyP2awvofl
	sHPuD4ZUFQiGY3HOqsFklgcCxR2KZ+CfAhLRXMCwKIXlJkaXnS7f1ERNLD/cJW75PegrqDPdaAAOi
	KjXo9Un9o1cGd6rQ7WFT3JYAGRO+wHnTM71p0IJxMOEM8+kHgkFFwHyKc4DrjTLLYy3BLAFCDClRg
	pqgsimHIZfUIHkIWYHXoDahkxGzhPXl9lJeec3fGw+t/uRTLR31n/CdcBnY7Vo3H3i+kse/K4zWuh
	HZrtLE1g==;
Received: from [46.102.203.23] (port=38456 helo=deerhope)
	by s11995.lon1.stableserver.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <lee@leekindness.com>)
	id 1xXiuz-0000000BJZv-2pYv;
	Sun, 29 Nov 2026 17:42:29 +0000
From: Lee Kindness <lee@leekindness.com>
To: platform-driver-x86@vger.kernel.org
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Lee Kindness <lee@leekindness.com>
Subject: [PATCH] platform/x86: asus-wmi: Accept buffer result from DSTS
Date: Sun, 29 Nov 2026 17:42:13 +0000
Message-ID: <20261129174213.26021-1-lee@leekindness.com>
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
X-Get-Message-Sender-Via: s11995.lon1.stableserver.net: authenticated_id: lee@leekindness.com
X-Authenticated-Sender: s11995.lon1.stableserver.net: lee@leekindness.com
X-Spampanel-Domain: s11995.lon1.stableserver.net
X-Spampanel-Username: 198.38.92.234
Authentication-Results: antispamcloud.com; auth=pass smtp.auth=198.38.92.234@s11995.lon1.stableserver.net
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: Combined (0.02)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuXO50VuLtAE2aWd/K5vYNhmovMqDqCO+h6k
 d0q9XNj0Ziu2SmbhJN1U9FKs8X3+Nt3wjdeFDoGeTcmuhB4NNwdqp1+P6iAEXSIG1XFU1l4udIJL
 M0i5ZAms0EHrvcCaVINDKVJdQ44otFmDQvSFlTqnGnT3EFAinyrilm9zau/FuzkQt9Nb4Ml7QXdk
 EetczWAJwUJOzAi4an8zlrhEjaV4vxD1uZV44e9SpOl2blCBA7ubyJcscJCC/8jhyq4eIIJWBb39
 uS1TjWG2Inx+Ts2QrtVmombMJ4e2pn5C0yBMHZ0fE47nEjvubMSTLAkKCKclZzoe+TZdeH39wA4E
 grA4pE2PuLHIFQdBY9qb1rRWgyz0f29FZkQs6Ir87R/YNAvTQtqlOgXLnoUohbsHYT5JkF7HUT5d
 ZrRIIx2PaoSYM8j5QdeoJuaqY0KQ3jEvDt25uyv1s3UyKrPauaViz5Zaml1Rgy60HHpi6hFshtRi
 boHdseHFpMNHysGUenUjbRuslZR5ze6F1rMH13JWV81tIalq2non5U47bQG+nRhWTWtCvm6hl5Vx
 iL475B7YrnsOLgrvtr44m7rblUZvt4tlFcyMbq87awI3mjutbUFVog2FxVgE7SkvtWKxkgySOE2m
 jhaG/t7hemlhJ+woX3OFaJ17mLigUJ/SqHZlD6O8vmKG5zKMP+7RLwGBuarvMqH22W/xZHnWJ+K2
 swzb3+t/9dk4kgKrQX9S0SvTFF0gaSCIcleQOIflBS+ZFCqASiIpsduWQ6jdWGTRb1GKwC/Xf/wA
 NAVUBNRypNx4j4mlGnMcN6qoXPjenLhIOF1oeRbx7PHN9yRzRTEnnCN5ac9luMdcQ1Ku3+XR0m20
 eeSB6cXqEJKYFyV4mqwvFml7qO89X8HF2AGrCXi2zSvaspra1bmsbCgEbyjco/aaSNecqgNQirsh
 PtbPMmGWEnPH+fsRFZ4oobg8BBg3Jq+ntzj0PoZzfeiGON2oRCP4UNtdxe6hQGFHIY8zTfeb6fPH
 I6PYbunlpmFqidK9KA1zyv4cLNUlrvsk3bZQQq7SLkOUR4xpXoIlKaBTyl+1suTEKEyG8KKje/Ys
 KdMK8otoiABu2VE1kco3W4IDRR8XBQeVsCQ5wbs6/Gy5vZhTDEfFJ8uoN+OB0tpKDiMBS6ON3Am7
 Dk8m3hwW3egnsZtS33XCuua64ES/1JPlsdu+J2Iiht5rwytzyq4nhu0+m3/YUu4UGU0drkgaD1VY
 P9E1xwlpw6FSEucXvae2Wx6VfP4I94J5IUE1kUpYlEALtrPTSJnE53bmOrYMXsZ3jUFHXe1Fvg==
X-Report-Abuse-To: spam@quarantine15.antispamcloud.com
X-Complaints-To: abuse@antispamcloud.com

On the ASUS Zenbook S14 UX5406AA (BIOS UX5406AA.310) the WMNB method
returns an 8-byte buffer instead of an integer when DSTS is called for
ASUS_WMI_DEVID_RSOC (0x00120057). The first dword holds the usual status
bits, including ASUS_WMI_DSTS_PRESENCE_BIT, and the second dword holds
the current charge limit:

    If ((IIA0 == 0x00120057))
    {
        Name (BCMV, Buffer (0x08) { ... })
        CreateDWordField (BCMV, Zero, BCML)
        CreateDWordField (BCMV, 0x04, BCMH)
        ...
        Local0 = 0x00010000
        ...
        BCML = Local0
        Return (BCMV)
    }

asus_wmi_evaluate_method3() only handles ACPI_TYPE_INTEGER results and
treats anything else as 0. asus_wmi_dev_is_present() therefore reports
RSOC as absent, the battery hook is never registered and
charge_control_end_threshold is not exposed, even though setting the
limit through DEVS works on this machine.

Accept a buffer of at least four bytes and use its first dword as the
result. Integer results are handled as before.

Tested on a UX5406AA: charge_control_end_threshold is now present and
upower/GNOME can set an 80% charge limit.

The firmware analysis and this patch were prepared with the help of an
AI coding assistant (Claude Opus 5.5, Anthropic); see the notes below.

Signed-off-by: Lee Kindness <lee@leekindness.com>
---
 drivers/platform/asus/asus-wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 1b75a2cbc372..257776373e83 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -41,6 +41,7 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 #include <linux/units.h>
 
 #include <acpi/battery.h>
@@ -395,6 +396,14 @@ static int asus_wmi_evaluate_method3(u32 method_id,
 	obj = (union acpi_object *)output.pointer;
 	if (obj && obj->type == ACPI_TYPE_INTEGER)
 		tmp = (u32) obj->integer.value;
+	/*
+	 * Some firmware returns a buffer from DSTS instead of an integer, with
+	 * the status bits in the first dword, e.g. for ASUS_WMI_DEVID_RSOC on
+	 * the Zenbook S14 UX5406AA.
+	 */
+	else if (obj && obj->type == ACPI_TYPE_BUFFER &&
+		 obj->buffer.length >= sizeof(u32))
+		tmp = get_unaligned_le32(obj->buffer.pointer);
 
 	pr_debug("Result: 0x%08x\n", tmp);
 	if (retval)

base-commit: 61c0dac952b9308884936d05cce97565a5c89af4
-- 
2.55.0

