Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679819;
	b=38gkTRx7OCHIFaZxZyy5bdwVqaoV+Dw7RL6kzc5lygDp3jNr4/aDX6gKGikgBiS4MXSY
	 nm1RR1EZ+vUeHNkj5sNR1ovi0l2neWanEG+c8jkkXebcfVWJr+0x5pwQqTgc3CjSKPK3A
	 l5ilR5QRzypv8aK1TV7wSdcFJ9LeSaEaF0+CiVyc0c7855Ugy24yatxGYdhH94T/knYWX
	 3ryIefn3Nl1lZaX632TOb90aa7uWC0LxctmogBnVKtWZ+M9ggE3ZcRpDaMo2DEXYuOasT
	 UUj0Fv1vAv6uAygVNj2RtedUPHJPy0PSPFaOwChojquiZQpVs8lILtLI8IQJRvB19SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679819;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G+X6w2ql7fH+wuckaarb+KIolsYlCtveVw7FC7baYJs=;
	b=obMJTKhKSEG314YBod8rsjYHwWZ3wIgz3KPnC2YUFWkEAucORKa/s30OLpr6xiY64Fm6
	 Xh/R/h7SDV5I+tIo08TT2YskaQkdLkEKZfXQN626PLo2mEjrPITUvL0K+C3OPk6K6jZNX
	 Y6KHvDnjD8ixw2Z6GGA19lOnDo5pF+pALZif3Frn4QRFMAt8/qPQyt3Z+rUXZKDxtZ8w/
	 5JrNhk+U3wMTPCfYlg62IuXG4ROAHBplwXwG1OcE4iWmdCDu1KMzKmk38Xb/RfIa24xd8
	 Ke+p1uCga4j8RJjwxkdEY+UA0mLXXPGLxBxm1n55h0eLIV4yV9rAdovlXV2fZlQZB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082FF606A31F;
	Thu, 31 Dec 2026 01:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: db83b41e04b711f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:27294e10-ba33-4ef1-8d53-1f185a2303c8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:bb7ccf2425a0317aa00b9dde41dcd7b5,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: db83b41e04b711f29a56ed5b684f684d-20261231
X-User: huxiaoying@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huxiaoying@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 746895290; Thu, 31 Dec 2026 09:16:51 +0800
From: Tom Hu <huxiaoying@kylinos.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Preserve sensor presence on transient errors
Date: Thu, 31 Dec 2026 09:16:46 +0800
Message-Id: <20261231011647.3290940-1-huxiaoying@kylinos.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179864963270.1183290.815984509013227095.b4-review@b4>
References: <20261230131424.3285025-1-huxiaoying@kylinos.cn> <179864963270.1183290.815984509013227095.b4-review@b4>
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

Thanks for the feedback. Okay, I’ll try to handle it as follows.
