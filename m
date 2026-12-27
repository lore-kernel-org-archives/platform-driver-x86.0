Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383377;
	b=REIS57gwXtVJ00Y4fRHpuUa/jHpqkmTxpg21CnunuPMuzLaKPGO9PDQ1H+wQyG5AeWMl
	 YyAoKSW7nq4M7WhKfpVaDCSEf7bByRSkoMYIPZH8SuZYhumUEdTLhopmYmhX1Q3VI1yCK
	 PzYA6ODTouDOVXM5cTCYSvL7E3aDi7EICMOzeTi86kK/PD+glc6UtviRPcjI5SZjKv24u
	 iKf8ZfqKw3uWUMkN1Ep0fiVVDgUM5isUZTZ7ZW/GJFHimLRsDynvay/y4BpkLhkLX2wPx
	 qg9VB9fYmVi2hUZoqLZa5oQZOQMB6N3gpfWftW/BMNX05jzRh6j7ljmqsySY2cEWFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383377;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=x8QQToWCVhLUT9LhJp3q0pugqeI9aGXY8GjQnAtgXm4=;
	b=wBmXmU0HHYQiDfVrhQcBB5tMPEzruAVX4u8jJR6m3OLfvMTwmn3WBzHvA2yfrCUyd0rk
	 T8zxtwzA/gkkAHNzUTQNjHau4KsPut+XAPu0kQnxyA8JUvBm/PMvqcL7WRDfW2wvItFVq
	 u/OXJC/CTo7FtKsD7Xfb5sBtUWRYnC7rwMEyCVc9kt0ZpBrf0r89up/vDkkbNzP00es8a
	 U617rwHZDc+Egv5hqnbH5vmaqcelnNHcpxkvtN46m5EXmjZWVUzAPWEnSs3sbhgdIe3e3
	 tQpAsD2yHULZE5/K7o9iJjweYpl/M1BOQTRw3O2ilooyrLL5BHNTPHG0gD5Y7UCCDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE45606A31A;
	Sun, 27 Dec 2026 14:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz9t1798383308te285cf5a
X-QQ-Originating-IP: gMzD9e5R0FvV03zsnPrfctBH3JEGxb7R5dTFQczkXJc=
Received: from yoga14s ( [113.246.118.164])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 27 Dec 2026 22:55:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3530981586397615993
From: Luo Qiu <luoqiu@kylinsec.com.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] platform/x86: ideapad-laptop: Fix rfkill use-after-free
Date: Sun, 27 Dec 2026 22:55:20 +0800
Message-ID: <9DB430A30105CB5F+20261227145520.10141-1-luoqiu@kylinsec.com.cn>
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
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NLgDfkjuozDNm1mRJJnTUIywyAvwj7sVItUNPLUASWvk5pWTExHZlgNN
	Aykz0OyDglFNwW2SHye4BGIPVyz2uB3SOTolLOFllheTWacw7+Ku4hez5MR31bWqPljpnwt
	AfcvGnfGeX2jTXgF0flkrx8SVwaOI3WqUMfXMW4lk3AOhkeMko8KValUJXF/ho4xNf4xNYf
	Hbh0DUNIJcO/DJ28DTplteQLKPHtIrd/etwdIkTOIaLlIVqK92oxv9XiVGe+/wzj3vEtFhe
	nkj8ZQhbe6B5OsWPiMcnMLrmeBaoJ6NyTkdePr+xzNxjnrzjLiCl6YDzIgb2Q6lztTMSOSq
	W5dDtqoNMxb1TDqYD1tAxaGbhZ4JYeXzH6cZrYpTa0wZyJEgv+/oekHwugsv1HaMi5YPb/x
	hzq1SVhlcEF454RXCq9Gi9OpqtTAPiYjpDkvKVHfcg556WLS1E+8O3sUSN3jMwd1xqKB3uf
	wd6UQKIeh12AfTsPZG+mbiUXpITdCDFHzwGUx+4Kr0xVD50NazBcmrWbWuSpXf6KH2g9ook
	/zrJgUA7qh3cy8z2HDiX/fheTX76sW4iqZA5C3zfYG+39pILBlpGKxBjcQ3PIj+qxyMGXOo
	cWIz2V7uAudE2hhDoEcis85wRlKNq2oDGKzJKhFhND5utQrtTbUMCQ8014bLWVG2p9fMjsF
	8F5zvL/w/JGtJdCghcq9VdyeJ0oWm03a7okRfKsA9kZaz7Xxf/pymJVzcTgKTj/vQPtMkZB
	f226+v9vwL7lyeuzv/mN8IHHSLWRpw75+RvCeBtNfecBVKnFuQrUyOrXrdroN/9qzPScEPr
	Ry0h8/DdoLI6EMNMPYeAi5yJgqrhWBSlp8CE2mw/NBksQY3okaPuE6f+wvmQsZWonXvnd46
	HgZCRhiMHSgq9vDKKtTdr+ezGZYLcX/iztt2XztmI+Pagq8UazPiyFRuQi2q7tiRPI0Ye1W
	ciFW/vHzS0PLQX8VaS90PTQeUTnfHb6ZpS7NEPir6i+mJ8B4vdqj9MMDUMbhsP5e34GeONM
	wNzTibDM/LmOQZ7BLl
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
---
Changes in v2:
- Add Cc: stable@vger.kernel.org.
- Add Reviewed-by from Rong Zhang.

v1: https://lore.kernel.org/all/C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn/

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

