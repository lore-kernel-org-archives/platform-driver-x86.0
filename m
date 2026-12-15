Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323623;
	b=Aky5C6DPcaBKhRjxEnZmoCUhmeBMRrOK9q/XE+3y/sT+V3q70GzSxq1LnZfc8hNk1Q05
	 cvk5nGGTwAjHgHmCK1G+Kp0daXpVJt2r0DcI4IQQStMUgetlPsY0/x30+NSxIoPXiPrIK
	 tF4gzrx7GZwnmso4V3Aa35QrEFJLTzJBQ8hDrRIaLGqxdf0rIWLdz4mfO+DvPXty6JhBS
	 7fVQo3H7qRd4QbWZPB362aewExtxuzHyG7LAC2k3Epjgkvaj57IKAm5XCphyQRfcTG0cz
	 Uj7OKaP9MRzvuAIhBcMRcBGoqfX4WbyxLqENxF9HhTfkRAb/tKV+wc6FTMhzrK+pKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0H7iICMdHFvHCjzjXF4LAcjMYkbcQ62pNFGtSliqDTE=;
	b=YFNBvW3Im/YwGhgKpktBmPxyIY+EoQa+5ZL9NyzGG3aZiSoNAVTC/IMTqlTqv+SqjSGC
	 bv102vACjgsI08EsYhnrL0lTtihEgZPF0aq6sTQrQkRzuI0bW5Kh8toG38IWe36ZkaCLp
	 GWXZAPy0xK2BFdRmv5iA9lflXDtehaBGdWF6ndB45XujYuHMUK9wBw0BIpxaeaen/h/OT
	 0dFQdYk/RiD/L0bca9lZzPX/kpej16Avb2A4kxaB6xp0v9lmdZBf7BbRlX50bKF+RmnRg
	 znyr+j4zspfkeyRHuLWlgSwFy1iaSAWP7rKWABJIaRbh4LED42YGwSbTSAolLPk0UXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkEhF37c;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BF5606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 08:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkEhF37c
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so218470a91.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 00:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323622; x=1797928422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0H7iICMdHFvHCjzjXF4LAcjMYkbcQ62pNFGtSliqDTE=;
        b=nkEhF37cahi2S4kWU/TeZvYzQ4qe9/Hh6yeLlRtR/PBYWWlD+W/h40ZW+XGTvBdW6i
         Y8//46as5z+ZMsV84QSPvQOuIHmuKVMT/V7uViKRt9Y7eh9vheeRojXpKDaKilC8gb6G
         mLLskqPp0Or1wWnJD92Rk3/hueyXWpNOXmJQTwo/UIv6bop3RjjfeaArVHxX01eQyt0q
         9I1Urx0sbotp9GKXiNSMr9/u4lNv8o0Y3Mdep9R0QBMpURPVv1dUqaBScjiT+oxDtWQq
         1B2k6R/MQ7tuTtTRio0r+UiBFal3gzy/PGL1Vn1r8AVYv5CjhlLJzIJgUUazAB35hSSD
         txzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323622; x=1797928422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0H7iICMdHFvHCjzjXF4LAcjMYkbcQ62pNFGtSliqDTE=;
        b=SRNbWzRYYixEFqjKeg92k5DGoBo5pAkdy2zOkVvjsboJTdjSVLH+M2fcVQrcNS+Z0X
         igqUpVzSLrn8GbUMptka9nAF2ctgcYDm5rCI/hqjIL6/TYNl65oNRc1KZjM1C2AuM5E/
         J5NSzsVrrZ2/ErpJnCHezN3fGF+5mLbr8u1JITn7Ml11T9DmkuV2M+t4eEJ7P1CfXn1D
         ayYTOO8W8nmFqkrstFO/UkNSy1JBuHfZuHvKJZuZMVVYhLwebTqbll+juCGyFMIjBGXy
         0p/G88hc1vNk6/n5cYDhM7bIM7AEbIg5IToQ5tDGnU6sdXbz59DDrqwJtm8N/KD+EZzn
         9FIg==
X-Forwarded-Encrypted: i=1; AL+hErEqaTnMMhrwB4E5/z1X3Mpdct0jGxmFBRHnGuCLGAZ8CTg3Yh9iyT3lxmRZRkUrhbx0DuBmo8idN04KAO72ZlaIjOzo@vger.kernel.org
X-Gm-Message-State: AB4q+uEoBqEdHiG+7L6En0k8WifBC75vqCGMGRNjohKl/7tE9h6u53TS
	+GbioMCPtUiTm2HP/1me8u0sH+oAy4PJl3M8RZFjr5rPbAFGtloP1NNuOWH2EkKlQww=
X-Gm-Gg: AZFdTZfFZZNjuXAT5xp8u2DNo/jpAPl5kaASeyOEgDM0vwbBuyf72o3BAWrYqaAhjVa
	kAr68IEaV373Do8FL+W5BawwtJA4W/T6sWCIbGuNV5K/9s52XWOmhLlG3fm9gJPYAjYklXO3nzK
	6PKoNmK6kUfnjmArU/lhbUT+dA1KD779mIor8lsDeukvOJUHnb8ecAnxH/7XD7HcRusGzvjQhXf
	qp6YfTg8eg38cf1ZKBEvfkWkyvioWvgs9CcUtxcuQS7WxLnMpygohrnxsKl2LwKsRinUBXtptwN
	nGx6mab8UVhXCqt6wgcp5z2YGiLNF7s1LpUct1hn6PNEzjhWsxGDc7BjdzlkVxWW8+zrfXRAsTr
	GzvtLLuZ78scuPJBqQ2JavOEiqeUpep5RSkWArtvtTF+vm04+ZIC5GaYYYTNZ3Wdh6t5lc+EcQf
	O4Kf4T6hBpXgW8H+VVG+wYNXIElVFnBRh/i1wK6JUlkleCt2+xoqhVNlIDTgKaoN+1K6pqthPpn
	xq/coHcLQyK6iwQwFtxbktjVOl7+M67FcTOC09PVyQ13m851WqoIFSqFsMECGWFzy+aBnv3Rj7N
	P/+f/Hs9lxfOhNzTVOlrM4wXD3XA/E4QF4UZ3Hu+I+EdYH3HPP2X9nyxF1PnpCjpA9ndzXgQo3z
	Cj+nqnT4gO6OatrgN0BkYJv3dgBbEJmO+KXyCGc1Pn/k21hY=
X-Received: by 2002:a17:90a:ec86:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b9314c60ccmr1297048a91.44.1797323621626;
        Tue, 15 Dec 2026 00:33:41 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:27:18b1:7d8d:e5b:5b1b:3d10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm2564977a91.16.2026.12.15.00.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:33:41 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: luzmaximilian@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: rostedt@goodmis.org,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: Guard error-injection trace events
Date: Tue, 15 Dec 2026 14:03:04 +0530
Message-ID: <20261215083304.4438-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit 02be44f6b5a9 ("platform/surface: aggregator: Add error injection
capabilities") added seven packet-layer error-injection trace events
without configuration guards, while their callers depend on
CONFIG_SURFACE_AGGREGATOR_ERROR_INJECTION.

Move the dedicated data event class and its helper macro alongside
these events and guard the group with the same configuration option
to avoid generating unused code and data when error injection is
disabled.

With the tested x86-64 configuration and error injection disabled,
size reports a reduction of 4192 bytes in core.o: 1832 bytes in text
and 2360 bytes in data.

Fixes: 02be44f6b5a9 ("platform/surface: aggregator: Add error injection capabilities")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/platform/surface/aggregator/trace.h | 39 +++++++++++----------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/drivers/platform/surface/aggregator/trace.h b/drivers/platform/surface/aggregator/trace.h
index caf7d3cb5d8b..d0d296d3d7a0 100644
--- a/drivers/platform/surface/aggregator/trace.h
+++ b/drivers/platform/surface/aggregator/trace.h
@@ -636,6 +636,25 @@ DECLARE_EVENT_CLASS(ssam_pending_class,
 		TP_ARGS(pending)					\
 	)
 
+DEFINE_SSAM_FRAME_EVENT(rx_frame_received);
+DEFINE_SSAM_COMMAND_EVENT(rx_response_received);
+DEFINE_SSAM_COMMAND_EVENT(rx_event_received);
+
+DEFINE_SSAM_PACKET_EVENT(packet_release);
+DEFINE_SSAM_PACKET_EVENT(packet_submit);
+DEFINE_SSAM_PACKET_EVENT(packet_resubmit);
+DEFINE_SSAM_PACKET_EVENT(packet_timeout);
+DEFINE_SSAM_PACKET_EVENT(packet_cancel);
+DEFINE_SSAM_PACKET_STATUS_EVENT(packet_complete);
+DEFINE_SSAM_PENDING_EVENT(ptl_timeout_reap);
+
+DEFINE_SSAM_REQUEST_EVENT(request_submit);
+DEFINE_SSAM_REQUEST_EVENT(request_timeout);
+DEFINE_SSAM_REQUEST_EVENT(request_cancel);
+DEFINE_SSAM_REQUEST_STATUS_EVENT(request_complete);
+DEFINE_SSAM_PENDING_EVENT(rtl_timeout_reap);
+
+#ifdef CONFIG_SURFACE_AGGREGATOR_ERROR_INJECTION
 DECLARE_EVENT_CLASS(ssam_data_class,
 	TP_PROTO(size_t length),
 
@@ -658,24 +677,6 @@ DECLARE_EVENT_CLASS(ssam_data_class,
 		TP_ARGS(length)						\
 	)
 
-DEFINE_SSAM_FRAME_EVENT(rx_frame_received);
-DEFINE_SSAM_COMMAND_EVENT(rx_response_received);
-DEFINE_SSAM_COMMAND_EVENT(rx_event_received);
-
-DEFINE_SSAM_PACKET_EVENT(packet_release);
-DEFINE_SSAM_PACKET_EVENT(packet_submit);
-DEFINE_SSAM_PACKET_EVENT(packet_resubmit);
-DEFINE_SSAM_PACKET_EVENT(packet_timeout);
-DEFINE_SSAM_PACKET_EVENT(packet_cancel);
-DEFINE_SSAM_PACKET_STATUS_EVENT(packet_complete);
-DEFINE_SSAM_PENDING_EVENT(ptl_timeout_reap);
-
-DEFINE_SSAM_REQUEST_EVENT(request_submit);
-DEFINE_SSAM_REQUEST_EVENT(request_timeout);
-DEFINE_SSAM_REQUEST_EVENT(request_cancel);
-DEFINE_SSAM_REQUEST_STATUS_EVENT(request_complete);
-DEFINE_SSAM_PENDING_EVENT(rtl_timeout_reap);
-
 DEFINE_SSAM_PACKET_EVENT(ei_tx_drop_ack_packet);
 DEFINE_SSAM_PACKET_EVENT(ei_tx_drop_nak_packet);
 DEFINE_SSAM_PACKET_EVENT(ei_tx_drop_dsq_packet);
@@ -683,6 +684,8 @@ DEFINE_SSAM_PACKET_STATUS_EVENT(ei_tx_fail_write);
 DEFINE_SSAM_PACKET_EVENT(ei_tx_corrupt_data);
 DEFINE_SSAM_DATA_EVENT(ei_rx_corrupt_syn);
 DEFINE_SSAM_FRAME_EVENT(ei_rx_corrupt_data);
+#endif /* CONFIG_SURFACE_AGGREGATOR_ERROR_INJECTION */
+
 DEFINE_SSAM_REQUEST_EVENT(ei_rx_drop_response);
 
 DEFINE_SSAM_ALLOC_EVENT(ctrl_packet_alloc);
-- 
2.47.3

