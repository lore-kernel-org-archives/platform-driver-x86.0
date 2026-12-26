Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293837;
	b=i4HvN0w5A/swyNvcaJJUzNFp13YvgU0un5JkLzKR27+nBVkrVgaCh9Y1W/hpwDRKroHb
	 9/mAiKQOC4jNm0hXfXB23un7vhMo8N0nKlHLOqgN7A8bjOQpaj3E64ul9X52ivpi9XFLZ
	 ELJ6WQZ349HfbdONWCjD8UsESv5fE1BVyaBRLz1jjYmsGHA5GkmV10MR1g8+j6icrPfPK
	 Sfk4H2tKbROGMVciZ+ARY/5EVLet7xJMyfyD1GyXl35r6E3JxRbutt3aXKKNel/5etaU4
	 TNTtaLtGR+/q/24AGO2zvh4NP6plWGb8BOYjrxEWGUBKa1+496oH2oOtP1l6mef7G0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293837;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=vOuRYC9PDYTd3s/9vpF1XVBqfcKH16iz6Wm+urDj1h8=;
	b=OJ8Taa+uLf3YP7fHCdjnA7LmweANMVqIarjoOqGYvkEzg/ca96useHghuEe5uJDAUg16
	 EVeKk+0H0qLt7wheXDyvP9S4+EnKDXMaHVkJqGwAhJh4IipzYcT1T1X3SA7tnLXMVJ323
	 HChjx98wkklviRSzhEOXAozsdfwy5tLtJVVaREsNZYtgS7Y/J8b4oqBNCFSVd8db2SMFB
	 yNb4s5/TpyS04LwVvl8ZuCWWX4uphTGd3RCAOgOVz2PnyzTzg4Pl6CITg4OtJf70xoaaL
	 TSWAoLo5VxSJkZfWEEc3pIk5aE7urQkkTrGAzGEUQKOAwNaDpvrxbsj4iwOevynfIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968AE606A31A;
	Sat, 26 Dec 2026 14:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpgz3t1798293776tac39d573
X-QQ-Originating-IP: xytzMaue8BURAId543frs57DG1NZD4RDELcF8+3S2zA=
Received: from yoga14s ( [113.246.118.164])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 26 Dec 2026 22:02:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2160354678738407295
From: Luo Qiu <luoqiu@kylinsec.com.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: ideapad-laptop: Fix rfkill use-after-free
Date: Sat, 26 Dec 2026 22:02:52 +0800
Message-ID: <C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn>
X-Mailer: git-send-email 2.98.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NNCgUTg3ctKT6XM2v/IXn0IbdwNPxSYIMUSIqA6/OD/DjOLK3A0FWxyM
	F2WkCxJic16OJZZck4rawdoN3UlbP5P7zX8Umy1XZFt8Ez1YtS2TXgV5aWgrG4mo9OwZaup
	DbtUQH5JfG69KlnZE798UxBhkQnKkL00kT+jS9a9RvJSq60g9gkQYq/5shtAzba7dsFFtw5
	iQPB3HI5s1a+2R7aNbQQuICyfGjJil6Pb9YGBR3IBpMsMUdhyPWlj0Thxqgyl3ASpuChnks
	g5e2/Qf9njuiguhb9evkmMdXBFWqrPV1etta9EsKNrCXLuRtAMujkiJEeE5g1ab0Ap8IFjX
	9hVs40SIWBgpuJV12L/NTEZ9o+iX2z5Ccwfhds1jGaZF2iLuHFPLKgJHin5n8fFK/zvpAaR
	hwQfYqFbYN3vjIX+K4a9ofmn/gMEFItLod/obJuAXOvV0LG1+GWktdoi9msC1Zf7jkGQqhh
	2t46ee5trmbmoleTqOsFwnuLSy1SKj8AX3n9D9dhd1yEs1IxTq6/tNd3GwRtz8Y10yu8KBG
	Ca9vL/s8GJ3g4v6/Rherhc2D8SeeoM6eJk0tCe1ESszDreYJ9p/M7VEHIW2mTRkdhtTnrz9
	xUmQ8PPHTBNE16waYZ8Gc+c6YhQEfm1dkBJpxNIbwI6fz2bexTJbidT48cyoZ9buK1I6Wz/
	skc9szR9sT/v22ZyXviS+/h778pP6RwJr8tAQvWD8A6mN8idPnlj+T0R0R/eNGte/o7Aeu6
	eB298iJsNDWov45R0/irqplNtfPrkpnzjDkEHRT6b/mxWKVGpS8algF8lYymNC8LvukTp/Y
	G4JkF9QWvNOQ4juNFM4tkBNf9IY0AWXtLBK7JzxUSetxvgv9SfoKTsj4K/ZL+HYC2UwOYPK
	cU90J7K+THY/DqnCh04M1Qs6q8KkQ3kvlJBF/eCC6kNMQbpb36jEM7saxKfJJGq65rp48es
	fc0IX2nP5IKrBHTwNc7y6sxwCsA9lzTKMpfKW8NHZdkBhDBhKJDa0QuSQTtojxdXor1Z8L4
	cCsFKcvwnmD9WZGNdY
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

ideapad_register_rfkill() destroys the rfkill object when
rfkill_register() fails, but leaves priv->rfk[dev] pointing to the freed
memory. The caller ignores the error and ideapad_sync_rfk_state() can
then pass the dangling pointer to rfkill_set_hw_state(). Probe cleanup
or driver removal can later pass the same pointer to rfkill_unregister()
and call rfkill_destroy() a second time.

Clear priv->rfk[dev] after rfkill_destroy() in the registration failure
path, and also clear it in ideapad_unregister_rfkill() so the unregister
helper is idempotent.

Fixes: 58ac7aa0c308 ("Add Lenovo ideapad driver")
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 882d0e83dd6c..391d282113f5 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1354,8 +1354,10 @@ static int ideapad_register_rfkill(struct ideapad_private *priv, int dev)
 	rfkill_init_sw_state(priv->rfk[dev], !rf_enabled);
 
 	err = rfkill_register(priv->rfk[dev]);
-	if (err)
+	if (err) {
 		rfkill_destroy(priv->rfk[dev]);
+		priv->rfk[dev] = NULL;
+	}
 
 	return err;
 }
@@ -1367,6 +1369,7 @@ static void ideapad_unregister_rfkill(struct ideapad_private *priv, int dev)
 
 	rfkill_unregister(priv->rfk[dev]);
 	rfkill_destroy(priv->rfk[dev]);
+	priv->rfk[dev] = NULL;
 }
 
 /*
-- 
2.98.0

