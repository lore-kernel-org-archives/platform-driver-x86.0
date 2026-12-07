Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663053;
	b=3jlhtV70vaux+P7dTz4CQb1AbDxxcKDjMA2J/1TMwmsGp7Ez3Kri1IqaZcugbE1YVYDj
	 2cohIZjUiB5XYXUaaedLPbMTg5LIsgP42OT6UJcWCe0yHDtu5f9oTpZJxyLwAVu9yEnz6
	 VVV16mT3JDHElZeZfZkaGBrBPatV1JGkZClqQ+nyp4HxrdZdqQonbexdnOsKevwCw7g+j
	 FPWIzguBqJi6EaAmcSHw4N01l8/H3b7RUA3NZEsy4famqfg1sN0FGeQetyKPSPcxeXq0q
	 X5iS/WnJ7L0khJRdtw6m34NE7TMEIeeNtYyc6xgdHrNfg57pQCvWISd6wF9aPI4AU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663053;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Cv2dt0dul3ufR3+F5Z7jiD6Ec/fn2Bb8j/JdFuH/pf0=;
	b=qJpCevDeMJrLClX4GbvG3Y0vLzo0wGx+zEYT0Rn4tx9baFdFmIw7nNUgXFMfVUp6ItaB
	 5zdBuJotcAeIdlJY0z9KOJA3A781vizPiwxmvhdlSW9zme2PELSVlM5TJkzRpMDUTzy+d
	 wC/4qcshIVqEo7EpKXpot9YJo6Omoldp0hke8p96qujmCF91lJv+7ZVXPvmuhntEwUfML
	 iKRGGirCCqRED1shPMD3LrP5jwdtPu6+yodrhNuRxBjU6YHHJSOSqNCVfEJ3VRZkuQXrk
	 qtjDxn25sSN/k5X9wBfvVRafBYj2XZAVBFaRzwsEbV2q0Ik6G6u4xSGsB+ypXu1qr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=ET2L1heJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jRg0MJ1i;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC78606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 17:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=ET2L1heJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jRg0MJ1i
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8DE267A0296
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 12:04:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 12:04:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796663051; x=
	1796749451; bh=Cv2dt0dul3ufR3+F5Z7jiD6Ec/fn2Bb8j/JdFuH/pf0=; b=E
	T2L1heJBguFG4pYhQ9P5HFIMo//E0nusxCmPidFPQGufsG52ZTRidDMYjxEmCaPV
	8tTgc/JwUwxTFu/0YzRADPuesOVs57tCJrYpoTsnHBwHhiEia+/7oXpy7iggkhhk
	jXf90I2n45dOq/KII4jLLePZHyD6nTPzkkdsU1x6F5BApdEln19tl+KXt3O8rmhs
	fRv11063DugKleubYpAttBuGYOedz3iabsF2G7UobJH36M9lyAqMwFyr2LIsT69g
	jnyhhzsWlvdJimnQL1spHCyDJlOSH5d9bQKcBl+jRBPLRg9UUHb1drXLJ98TNgSc
	F++pfCw8z0IrCGVFMA20w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796663051; x=1796749451; bh=C
	v2dt0dul3ufR3+F5Z7jiD6Ec/fn2Bb8j/JdFuH/pf0=; b=jRg0MJ1i6QOwz3xaM
	/IGpq8FhLjVjzju+csJfGSvthSXkXpcI+DXHOfrhBj1PHy946rc+kevBpkvBCeT1
	TJVlgmbiGlpBwEloKHT0b+6rBpaTLnKZ0a9Eej2CDkvAX/Vi5Z+K22WR9Igk5pih
	gutpPFv7TrL0FvCcEmgq0AXg8gPaNrsd1DiMVCHEn16E2fcD5dYT2hREZWV72NfO
	Z5UN4R77AWHcgSAVCzsSvhivE6FZFnFARlJLDC0IWnRFR9wHLQee+aRGsilnTUw2
	3cBUBubzZQprwB8YuVv36YHNcMEIBdPNC+UDJYsQEl2AIHkvAgFfXVQ+Gsr3ceHt
	cl47Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796663051; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:P+ttrYjh5v3iOiGDmB0jq7EXww0vTzEVKm/37q2pbEk51Cc
	zIymWRZhXdIAtl5gSoD/KX3VwBvaAzGt+E8WWjqHhP+dURu8ry1K02yw+OmHqM3T
	+ozmN3zgXwiJiwHn1i8dreVHO7CYz0KHCe2zbJ2We0E0G5B7exJ39h8m8lmrM1Pl
	fe9AKvhyLuZEDEm615yYD515xp6f1dy/w+5miVWqege3TBoKYsDnfwv2XyHbg1d1
	2UyM7GrimrUSuJ5H9ADIV2ElsesOFJdpSFGT+PHmy83jmS+rR0NziYZgcNxT9MYf
	oE11lvdHPeKtHlL++qp/wwAv98zEDhVJ+4yN8Ug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m+qFSe6UQfoM2nujoCcsVJZ3tOX+miRu3cF4Dox+m2Q=:vFm0aEgwdsl7wrwLuZdZ2TA/qumsa8ctSIqI1Pdj8M0=;
X-ME-Sender: <xms:C-cWa2RbI5NqParc2nx69Ihb99txds9IsN6URMz4FJTkKHOj5_hgmA>
    <xme:C-cWa-WhDZWCrV2SCitAQMkyGjHanrxqlvY6UomBxYUA-4tHNsNpwFhzYV8Vp21Ud
    aILyEp4i19KEWB2CFgeN47AeFuKD1ZtD0k1i-5b49uORNHt8wZ81Lf_>
X-ME-Received: <xmr:C-cWa3eBexJGyiJF2y52zGwnQnYIqUAjgeSV10fOioT9ZU5c-uMA_Pd9YWbNYRvXjnTR1Gnkickx74WJ-sNVxl5ia8RDuuGV>
X-ME-Proxy-Cause: dmFkZTENotiBJGZL6Q2futZvg8Rz7P0rRyidA39Diya5WUn9w0Y3j6fMWOKzxMOYt2/5ez
    yYwzVGw5AHkcQmMEqfkz7EClzgPTI6h9jPv/bFsOp9xkgF4stC76ORF04XX2ZzYSc9bdGQ
    GMvFwWaGYQNuXC3ezmmSMo20bDX11MYz7Wgc60ICBOSM6N5M3xSSn4AVMsBP5CWiEKzRmn
    2ZLIBVwEegtxihbMEO3bchDE4ImYWOR03YHgZKD/pO0MfQ9nyxGuD0nSAiv5KsL56RtZ1n
    uIcNDAaL0+jjqU9kelHXhym1b4i+KB8FB/8Md2EiL/Li/oQNppywWJV1tBiSteekzhnXi+
    IozNLJt4X7xzZzgi36dcUKsIrb/sxvfhJzilKIA6qGQrGQTtJJ+CiwiAL6Nt7yThc68Pvs
    V6tNUiUCxRoRfV/k6oYDU6NBUuvaQ+1vUEbjNuhHdtFJ2uE8+tYK4GpDJr24LMvMuxkxFN
    MHM9I2O20Lo23Zbt4zk4TsBslEairEvCGZR7+wEWvHHhmOnP5DdHRAgE+tBrH/cUsTKqeG
    uACmQ4wTTdlP8qXFc0xk4soCyzdIHzH9znCSefNzYxr2ARyxINYLf8vfDPQGdtlQBDgQCE
    UD+eGYSCrsVCO0UNgWbJ9LvC9HjkNVeGZcg+j0SKwdy7vwYKRHyZT5M1Tn1Q
X-ME-Proxy: <xmx:C-cWayK_J25eAI0qY9_72kJMeFjcrVhexjOteLC1VgzNMD7F7QrNLw>
    <xmx:C-cWa0wdfc0iTvtMn7eBpW_G04gGG5HE-Bt_FjlLfQLXs61yz2doYg>
    <xmx:C-cWa4t3SeLX88TDEJYakHXVvfl6ubcc2WA6R2Iw1CEmrfEoM7CZDQ>
    <xmx:C-cWa3DE2eFElkdQwNfZuDn-cKVAhxzpzpxEStYMMWwuS-LhWzfktg>
    <xmx:C-cWa6IDjV0S8P0ao3ll46363UmyJZE2rHPeGeUcdshFfMgLZkgt8WqS>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:04:10 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	hmh@hmh.eng.br,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/2] Documentation: thinkpad-acpi - update bluetooth rfkill details
Date: Mon,  7 Dec 2026 12:03:49 -0500
Message-ID: <20261207170402.1110871-2-mpearson-lenovo@squebb.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207170402.1110871-1-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
 <20261207170402.1110871-1-mpearson-lenovo@squebb.ca>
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

Update documentation as thinkpad_acpi is removing the bluetooth rfkill
support by default.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 Documentation/admin-guide/laptops/thinkpad-acpi.rst | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/admin-guide/laptops/thinkpad-acpi.rst b/Documentation/admin-guide/laptops/thinkpad-acpi.rst
index db4588af0278..11464224fbee 100644
--- a/Documentation/admin-guide/laptops/thinkpad-acpi.rst
+++ b/Documentation/admin-guide/laptops/thinkpad-acpi.rst
@@ -660,6 +660,10 @@ Sysfs notes
 	rfkill controller switch "tpacpi_bluetooth_sw": refer to
 	Documentation/driver-api/rfkill.rst for details.
 
+        Note2: The thinkpad_acpi rfkill implementation was found to cause
+        issues on multiple platforms and has been disabled by default.
+        To enable the legacy behaviour use the bluetooth_rfkill module
+        parameter and report the platform details to Lenovo.
 
 Video output control -- /proc/acpi/ibm/video
 --------------------------------------------
-- 
2.43.0

