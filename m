Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786034;
	b=Pz/lA7Z+fq+lxK/tcJrdKnyJUDaqIFLf22gKgH33KPqJ3jMx0bvfBNUk4OO2PIS/8opR
	 adPMW4A5pEP6bDhHA2Q9VVhM39xKxv9tMae8UhSU5nEcs4tqprRhf9cxNSNj67KuWAw7z
	 DDWJrgo+ELn/ayzpNvrLc+CmF7ZahkRtJCavXsp8JfAucbuPuA39qEevEXMDjqWiy9Ma/
	 bqKIArjFgQLTiYVc+IaKgMUWaPmWpAsZpmexgGvgL+d5KVO2CDSA4fwOlmtglCKU+9kLu
	 8aKs7Wv276pmGWZuBVr+83zbQYkXgitqQRXnzAISQWyDlIyE0rP/eoBfTPsXouu5Flg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786034;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2uNcR7HTTx/v1ngvv2KaCxXOhBN0DtENZQfiB6d5ams=;
	b=k0BGBFB5X+z041EqIW/bBYXJ9t/Hl+Qyb7WLHFTioWGzAOC5hBuwqPiujDlMzFEqiYx5
	 VajdTfYgW1tt5bMHvWN9O/XxneUhsmjo+tNZGBfjzdzhWFr+L/oR40CPPRKpLNRrW0KC6
	 FrYHTm8pUCfFwYF/jE/DcDis9TZrGzlaHIAn4QzZYP4L+MRBD4o7mqg7/F1XLwfgfY/Cg
	 Xk4Uu1TV51xlAapMwKvA3qdQzXHdnMhNI6aB8bVcE0aRiu62GoKZ1ZY54a1HvbCh0+utR
	 72NZNtE5yZ8zNnXmXcSQv3pxoz8hGIA4kW8dIdckChARUOuiTcejMhGk2jHqsPNRKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ICea3e9M;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF93606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 06:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ICea3e9M
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TimAc1ZTeGwKQUvjIDjqhx4dkkCNoudxy4xhXARR/IM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786028; v=1; x=1799390828;
 b=ICea3e9MiytFsG5EBSTHZB0YWoehp5LdbwaruX6FC4ldcM2ywNX8pfoWMeg7NpOtaIMlFzpP
 zBwLiLWpdlRATFNBfynvq+4ZP8op1iEieLoTCS7ylXqJjTGQU/p90CP7tYLr0StvDSp5tE3nybS
 ED0FU8umKQ3xeh4vRtAdojTo=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 618b88e552b3e860;
	Fri, 01 Jan 2027 06:47:08 +0000
X-Mizu-Trace-ID: 618b88e552b3e860
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>
Subject: [PATCH 0/2] platform/x86: dell-wmi-sysman: fix unload deadlock and heap overflow
Date: Fri,  1 Jan 2027 11:46:56 +0500
Message-ID: <20270101064658.62772-1-muhammad.bilal@linux.dev>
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

Two wmi_priv.mutex fixes. Patch 1 goes first since patch 2 adds another
store that takes the mutex.

Tested in QEMU with KASAN and lockdep, not on real hardware.

Muhammad Bilal (2):
  platform/x86: dell-wmi-sysman: fix deadlock on module unload
  platform/x86: dell-wmi-sysman: fix heap overflow in
    populate_security_buffer()

 .../platform/x86/dell/dell-wmi-sysman/passobj-attributes.c    | 4 ++++
 drivers/platform/x86/dell/dell-wmi-sysman/sysman.c            | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.98.0

