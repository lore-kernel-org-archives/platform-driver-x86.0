Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844788;
	b=tkV2JXg5PJ1z4eyqSWwb0wwtjrWsAeLw0d2lmwQNvrCxVogC3eHmakv0l+L7Qn5u5T9d
	 RO174ZK1Rva0uAy4/Rxbtrz5dlSFP2L9PBfTH04sAOL/yjqIlDVoxQWoVS+KhEhEp7Q2W
	 oxI+7MWaucT/SgMQM/lEEXTctTNKeJr+fnmwUsSEUJgJ7MOZEaOgp1btBNoFf07qIwxeH
	 FMuIzvYPalMe3qG3h+KBEKlEuM32DLBqdssUgnJaR42phU2YMsLzr//nxZMp+Ql6kXG5a
	 b0TjiaF2yUjILd6jIeAxl+yjgMF2m06WlzUlMYaj7buada0aEpjBl9ZoJ8Y3e6fNa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844788;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=1uYnn0fx35edE78Tl5xtnpg4HJZoWVQxoZtnV1gd/08=;
	b=ACgS0aymIb47eqFgsNLrz5u8xMgfXXKdHfAwan+PeBE9kVQk4on7Z/8hGwRlrlsU6n8s
	 waBxUPVYU5RCTi1upzGB+saTVOv2GoHvfoG6S3qaLXHKrBRl5gUUiaVjXgGDX/U+NMPNf
	 hfusm5GKKuONGhKu3KH4h7iNIJJrZcnRGmp7POiffnmPhibiJ/35++bqg04+/zKU6mBCb
	 Rku6fRjEZYxSBT+PC4bKtmJmiDzpxCWDnl6hm0RSNxZ5SMgjZDQ+curt2HkproYxhci4/
	 jLvN8GYjOdh7jUTLv6odUGXw7Mlsw4nvcHD0p7KtZUsjaqzlJ2WlMl6FA9yuHw5kgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JDYE5Ivh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3714606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 19:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JDYE5Ivh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844787;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1uYnn0fx35edE78Tl5xtnpg4HJZoWVQxoZtnV1gd/08=;
	b=JDYE5IvhUXS9AkA3ON6T2Y866bD+j/ruQhGlQcFLAU/vqL90vrTaqLy9FNu09n/f52KPn1
	Ih/8lVZ1eAeHQu8lGw0P5Ud5NCwmiVMrKV4rX9hhTXhcy8el08X9mQSJ8bVotxhtwNUF/g
	lB+j8I1mJ97FkW9dPh7VOC6htEMyJI8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-558-jca5AznrOlyCd4sNFMgbsw-1; Wed,
 9 Dec 2026 19:33:02 +0000
X-MC-Unique: jca5AznrOlyCd4sNFMgbsw-1
X-Mimecast-MFC-AGG-ID: jca5AznrOlyCd4sNFMgbsw_1796844781
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 44A30189F3B4;
	Wed,  9 Dec 2026 19:33:01 +0000 (UTC)
Received: from dechen-thinkpadp1gen8.rht.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 80AC3BB4;
	Wed,  9 Dec 2026 19:33:00 +0000 (UTC)
From: Dennis Chen <dechen@redhat.com>
To: "David E . Box" <david.e.box@linux.intel.com>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	Dennis Chen <dechen@redhat.com>
Subject: [PATCH] platform/x86/intel/pmt/telemetry: Mark endpoints absent on removal
Date: Wed,  9 Dec 2026 14:32:38 -0500
Message-ID: <20261209193238.480845-1-dechen@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

pmt_telem_read() and pmt_telem_read32() check ep->present before
accessing an endpoint, but the flag stays set even after device removal.
A consumer can read a stale mapping after removal since telem_endpoint
is managed by kref.

On Granite Rapids, a test module that held an endpoint reference across
unbind triggered a page fault in memcpy_fromio() via pmt_telem_read().

Clear ep->present in pmt_telem_remove() before dropping the endpoint
reference and destroying the entry.

However, since pmt_telem_read() is not serialized with device removal,
a read that has already passed the ep->present check can still fault if
device removal releases the MMIO mapping before the read completes.

Fixes: 416eeb2e1fc7 ("platform/x86/intel/pmt: telemetry: Export API to read telemetry")
Cc: stable@vger.kernel.org
Signed-off-by: Dennis Chen <dechen@redhat.com>
---
 drivers/platform/x86/intel/pmt/telemetry.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/pmt/telemetry.c b/drivers/platform/x86/intel/pmt/telemetry.c
index 5423a4dfce08..e13be8490619 100644
--- a/drivers/platform/x86/intel/pmt/telemetry.c
+++ b/drivers/platform/x86/intel/pmt/telemetry.c
@@ -378,6 +378,7 @@ static void pmt_telem_remove(struct auxiliary_device *auxdev)
 	for (i = 0; i < priv->num_entries; i++) {
 		struct intel_pmt_entry *entry = &priv->entry[i];
 
+		entry->ep->present = false;
 		kref_put(&entry->ep->kref, pmt_telem_ep_release);
 		intel_pmt_dev_destroy(entry, &pmt_telem_ns);
 	}
-- 
2.56.1

