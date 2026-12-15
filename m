Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297486;
	b=4qFvx7FDdYDaHvL8JZM+TBUJgOmqQPh+wdNYw9vaOXEImxhXUVw4tjX+jCfdn+zGVM5b
	 +GblsZcFMvD7ZhwkZePa/gU3kVEoiV1omQeqxqVVBh/lQ4N6ZUHTX2jTDK0uosSFLVTzR
	 sprj2ee5jmtKbKz06bK93J8I+/NgyugkxKrIyKD3jPLI9yew42bigs04YrVABwvvzfdBv
	 CdMZm8r6R7GvhZOxJDyVEAlh/W2a/lsxjsSq1iWkelL9KrTOSbVwLKkUnnGc2yAEKx+ne
	 4F98PgXW9GBEFwJyudGj+F9/azlucftVsCSevsJXcBBCYCCun0IDXabUgfKacUBgZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297486;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=96VOoSXia1JtgL0FCG/cqSEfolrIS8abF1D4I3oFgjY=;
	b=0y0pQAi6yJ98sTT5W5teXNA9n5rq8vmmqS9WGC2WPYWI7V76plcfLZvf68EzFJTOVWzA
	 K7Qa1yUT9lFTkxyxPV9qbzGmXEfNBGisqmALTAZtN7Odl/4edQcPJoFK2gFOjwcFmbpv9
	 ZvOKBfKrOvzf1FQuECCya8/wi3P1JuJ+DVP3TnDwbtZ4hRgtJmEgyIHrWNnjGSsJ8BZnu
	 FQ+/Wi7jCsDnHkyuSarU9d5sqdVS6Rdx7OSMXT9rOI7Mk/TRRy6N6+hBe6Gl8gpVRIv9L
	 vSYN1VlKnLJKkVCRscCEG/qKVOSPCEd8EtYZeB2UGjs2vzamS6E34i/N1/At9j6kTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F95606A31F;
	Tue, 15 Dec 2026 01:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5c998aa0f82511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:aa30b0e8-58db-4c3d-9455-b52085f3ddf1,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:c254d5c0cad364626a436fda822cc51a,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-
	100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5c998aa0f82511f19a56ed5b684f684d-20261215
X-User: huxiaoying@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huxiaoying@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 341972685; Tue, 15 Dec 2026 09:17:57 +0800
From: Tom Hu <huxiaoying@kylinos.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] platform/x86: thinkpad_acpi: Fix charge threshold handling
Date: Tue, 15 Dec 2026 09:17:52 +0800
Message-Id: <20261215011754.1036533-1-huxiaoying@kylinos.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series fixes two issues in the thinkpad_acpi battery charge
threshold handling.

Patch 1 moves the cached charge_stop update after the EC has accepted
the new value, so a failed ACPI call no longer leaves the cache and the
hardware out of sync.

Patch 2 defaults the cached charge_stop to 100 when the EC does not
provide GET_STOP, so charge_start values above 0 are no longer rejected
on systems without a stop threshold.

Changes in v6:
- Use "Tom Hu" in From: and Signed-off-by: to match the sender name
  (Ilpo Järvinen).
- Post as a new thread instead of replying to the v5 thread.
- No code changes.

Tom Hu (2):
  platform/x86: thinkpad_acpi: Update charge_stop only after it was
    applied
  platform/x86: thinkpad_acpi: Default charge_stop to 100 when
    unsupported

 drivers/platform/x86/lenovo/thinkpad_acpi.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

-- 
2.34.1

