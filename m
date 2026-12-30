Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595175;
	b=Y0b9Mfk1ZKKlubg4GfTcJRkI3SGdEmXHEUUp21atY8TwZ3oadxn7CG1AQtDaQHqdzHX8
	 Ay1vSQVBizPOe0HHoFtCHeI9zyL/w2Jgf5j0t/N91em6QewQWukZFatFrOIMolZxtSD0f
	 t4reopdTcHh5Lg1ir02DzlkTDhaijg8p469WDpWamDRRCFjnyDMQaLAmJQgnn+oj6D1Si
	 8OJCtUPSB5x1vaxm9/U2SnMYdmHJ9+KwXoGzE3kkyPhwdnmLcatwEL4PvzF9Ru0Gm0CNl
	 1MmOCIjfYrPTofN6gEaAil2+/G8toFmyHFefWgpVipcWSII12Dums7i6Mf42GLJgkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595175;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=DpTS+a2KvrCaWEjG2qbMKVmEwBNaXDCfr79iFWxX4ZA=;
	b=0IixNCYP2vq8i7eVF4uo65Xf/92sQQf2xxF8uPJFKbpueZDmazSkrRQBhgnjDESqRAu3
	 P6TmawOf0MPT3uPtx3cqx+q4dsunAo29G1QmQHNhbpzd5r8y9SAadqgfLE0wfMv0L7V4m
	 uMenQRiuE2aV//E3LfZkaC7xFJ6KvhVIxPUULAXNOLp/MwacYil66MUasg8ej0JTsJuuO
	 9FSt5wBLaDzwH51LI8+ETU/RLzcuT/DkN2d0Bkt8P74aiRYKiZ+KFNb0OyqTS9Dn7pLue
	 S5MVa9rawX1DiwFareTnV8p4Hs36gJBt3R4kt3JcOH2fCvhAnP7s/goHkggGyZS9dpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ExVBHGnU;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D11606A31F;
	Wed, 30 Dec 2026 01:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ExVBHGnU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=DpTS+a2KvrCaWEjG2qbMKVmEwBNaXDCfr79iFWxX4ZA=; b=E
	xVBHGnUqCxv8QOkBqSmk77+J7/BVy2L+w7ogeLN1fwusTG3yNps7XUijOp7R/ItT
	w/OG17+qa3Up19fU3VHps7okydtwkdQhLHCaRlb9reL9GKzGZ4nqt1wQO8y7Gptv
	l5DF2TVB0QMUURf0eWmn4I9rigIuAhkuSUkpcyi2CA=
Received: from slark_xiao$163.com ( [2408:8459:3870:2029:f1b8:8fa:b529:4c78]
 ) by ajax-webmail-wmsvr-40-144 (Coremail) ; Wed, 30 Dec 2026 09:45:34 +0800
 (CST)
Date: Wed, 30 Dec 2026 09:45:34 +0800 (CST)
From: "Slark Xiao" <slark_xiao@163.com>
To: "Rong Zhang" <i@rong.moe>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, "Claude Code" <noreply@anthropic.com>
Subject: Re:Re: [PATCH] platform/x86: lenovo-wmi-capdata: fix objtool
 fall-through in lwmi_cd_stub()
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <179854838319.638923.15778182688425929939.b4-review@b4>
References: <20261229102522.15160-1-slark_xiao@163.com>
 <179854838319.638923.15778182688425929939.b4-review@b4>
X-NTES-SC: AL_Qu2SCvmSukko4imcZekckk4WhuY7WcOyuPkg2YZSc+wGqQP/2yYQcENiNFzx2+e9KjKevyCZexFzzdVib4B5pEiyntwtby3FTXcMtK0ykw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <57788edc.13a9.1a2c49fc5e3.Coremail.slark_xiao@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:kCgvCgD3n7Q_YjRr5FaNAA--.22763W
X-CM-SenderInfo: xvod2y5b0lt0i6rwjhhfrp/xtbC5x+P82s0Yj8aVQAA3J
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkF0IDIwMjYtMTItMjkgMjA6NDY6MjMsICJSb25nIFpoYW5nIiA8aUByb25nLm1vZT4gd3JvdGU6
Cj5IaSBTbGFyaywKPgo+VGhhbmtzIGZvciB3b3JraW5nIG9uIHRoaXMuCj4KPk9uIFR1ZSwgMjkg
RGVjIDIwMjYgMTg6MjU6MjIgKzA4MDAsIFNsYXJrIFhpYW8gd3JvdGU6Cj4+IEluIG15IGxvY2Fs
IGVudmlyb25tZW50LCBVYnVudHUgMjQuMDQuNCwgR0NDIDEzLjMuMCwgSSBnb3QgYSBidWlsZAo+
PiBlcnJvciB3aXRoIGRlZmF1bHQgY29uZmlndXJhdGlvbiBieSBjb21tYW5kICJtYWtlIG1lbnVj
b25maWciOgo+PiAKPj4gLi4uLi4uCj4+IGRyaXZlcnMvcGxhdGZvcm0veDg2L2xlbm92by9sZW5v
dm8td21pLWNhcGRhdGEuMDogZXJyb3I6IG9ianRvb2w6Cj4+ICAgbHdtaV9jZF9zdHViKCkgZmFs
bHMgdGhyb3VnaCB0byBuZXh0IGZ1bmN0aW9uIF9fbHdtaV9jZF9jYWNoZSgpCj4+IC4uLi4uLgo+
Cj5XZWlyZCBmb3JtYXR0aW5nLiBFbGxpcHNlcyBhcmUgbmVlZGxlc3MgaW4gdGhlIGNvbnRleHQu
Cj4KPlJlbW92ZSB0aGUgZWxsaXBzZXMgYW5kIGluZGVudCB0aGUgYmxvY2sgbGlrZSB5b3UgZGlk
IGluIHRoZSBsYXRlcgo+cGFyYWdyYXBoLgo+ClN1cmUuIFdpbGwgZG8gaXQgaW4gdjIgdmVyc2lv
bi4KCj4+IAo+PiBsd21pX2NkX3N0dWIoKSB0ZXJtaW5hdGVzIGl0cyBMRU5PVk9fQ0FQQUJJTElU
WV9EQVRBXzAxIGJyYW5jaCB3aXRoIGEKPj4gZGVmYXVsdDogdW5yZWFjaGFibGUoKS4gVGhhdCBw
YXRoIGlzIG5vdCBwcm92YWJseSBkZWFkIHRvIHRoZSBjb21waWxlcjoKPj4gcHJpdi0+aW5mby0+
dHlwZSBpcyBhIHJ1bnRpbWUgdmFsdWUgYW5kIHRoZSBmdW5jdGlvbiBhY2NlcHRzIGFueQo+PiBj
YXBkYXRhIHR5cGUuIE9uIEdDQywgdW5yZWFjaGFibGUoKSBvbmx5IGVtaXRzIGFuIGVtcHR5IGFz
bSB2b2xhdGlsZSwKPj4gc2luY2UgQ09ORklHX1VCU0FOX1VOUkVBQ0hBQkxFIGlzIGRpc2FibGVk
IHdoZW4gb2JqdG9vbCBpcyBlbmFibGVkLCBzbwo+PiBubyB0ZXJtaW5hbCBpbnN0cnVjdGlvbiBp
cyBnZW5lcmF0ZWQgYW5kIGNvbnRyb2wgZmFsbHMgdGhyb3VnaCBpbnRvIHRoZQo+PiBuZXh0IGZ1
bmN0aW9uOgo+PiAKPj4gICBsd21pX2NkX3N0dWIoKSBmYWxscyB0aHJvdWdoIHRvIG5leHQgZnVu
Y3Rpb24gX19sd21pX2NkX2NhY2hlKCkKPj4gCj4+IFRoZSBidWlsZCB0aGVuIGZhaWxzIHdpdGgg
Q09ORklHX09CSlRPT0wuCj4+IAo+PiBSZXBsYWNlIHVucmVhY2hhYmxlKCkgd2l0aCBXQVJOX09O
X09OQ0UoKSBhbmQgcHJvcGFnYXRlIEBlcnIgYXMgYmVmb3JlLAo+Cj5JcyBpdCBtZWFuaW5nZnVs
IHRvIHVzZSB0aGUgX09OQ0UgdmFyaWFudD8gVXN1YWxseSBpdCdzIG5lZWRsZXNzIHRvIHVzZQo+
aXQgdW5sZXNzIHRoZSBmdW5jdGlvbiBpcyBwcm92ZW4gaG90LgoKVGhpcyBmaXggc29sdXRpb24g
aXMgcmVjb21tZW5kZWQgYnkgbXVsdGlwbGUgQUkgbW9kZWwuIEFuZCBpdCBjYW4gaW5kZWVkCnJl
c29sdmUgbXkgY3VycmVudCBjb21waWxhdGlvbiBpc3N1ZS4gSWYgeW91IGhhdmUgYW55IGJldHRl
ciBmaXggc29sdXRpb24sCkkgYW0gYWxzbyBoYXBweSB0byBiZSBhIHJlcG9ydGVyLgo+Cj4+IGtl
ZXBpbmcgdGhlIHN0dWJiaW5nIHBhdGggbm9uLWZhdGFsLiBJZiBhIHJ1bnRpbWUgY2FjaGUgcmVm
cmVzaCBpcyBldmVyCj4+IGFkZGVkIGZvciBhbm90aGVyIGNhcGRhdGEgdHlwZSwgdGhpcyBkZWdy
YWRlcyB0byBhIHdhcm5pbmcgYW5kIHRoZQo+PiBvcmlnaW5hbCBlcnJvciBpbnN0ZWFkIG9mIGV4
ZWN1dGluZyB1bmRlZmluZWQgY29udHJvbCBmbG93Lgo+PiAKPj4gRml4ZXM6IDk1MmY3ZmNiMTYx
YSAoInBsYXRmb3JtL3g4NjogbGVub3ZvLXdtaS1jYXBkYXRhOiBSZWdpc3RlciBjb21wb25lbnQg
ZXZlbiBvbiBXTUkgZXJyb3IiKQo+PiBTaWduZWQtb2ZmLWJ5OiBTbGFyayBYaWFvIDxzbGFya194
aWFvQDE2My5jb20+Cj4+IEFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZSA8bm9yZXBseUBhbnRocm9w
aWMuY29tPgo+Cj5Db3VsZCB5b3UgKG9yIHlvdXIgYWdlbnQpIHJlYWQgdGhlIGRvY3VtZW50YXRp
b24gY2FyZWZ1bGx5PyBJbiB0aGUgcGFzdCwKPndoZW4gd2Ugc3RpbGwgcmVxdWlyZWQgaXQsIGl0
cyBmb3JtYXQgd2FzIG5vdCBsaWtlIHRoaXMuIE5vdyB3ZSBkb24ndAo+cmVxdWlyZSBpdCBhbnlt
b3JlLiBEaWQgeW91IGV2ZXIgcnVuIHNjcmlwdHMvY2hlY2twYXRjaC5wbD8KPgo+UGxlYXNlIGRy
b3AgaXQuCj4KClllYWgsIEkgZGlkIGEgY2hlY2sgc2NyaXB0IGJlZm9yZSBsYXVuY2ggdGhpcyBj
b21taXQuIEl0IGRpZCByZXBvcnQgYSAKd2FybmluZy4gU29tZSBjb250ZW50cyB3ZXJlIGVkaXRl
ZCBieSB0aGUgQUkgYWdlbnQuIApJIHNlYXJjaGVkIHRocm91Z2ggdGhlIGtlcm5lbCdzIGNvbW1p
dCBoaXN0b3J5IGFuZCBmb3VuZCB0aGF0IEknbQpub3QgdGhlIG9ubHkgb25lIHVzaW5nIHRoaXMg
IkFzc2lzdGVkLWJ5IiB0YWcuIEF0IHRoYXQgdGltZSwgSSBiZWxpZXZlZAppdCB3YXMgYXBwcm9w
cmlhdGUgZm9yIHRoZSBjdXJyZW50IGNvbnRleHQoSSBkb24ndCBkZW55IHRoYXQgc29tZQpvZiB0
aGUgd29yayBpcyBkb25lIGJ5IEFJKS4gSG93ZXZlciwgSSB3aWxsIHJlbW92ZSBpdCBsYXRlci4K
Cj5XaXRoIHRoZW0gZml4ZWQ6Cj4KPlJldmlld2VkLWJ5OiBSb25nIFpoYW5nIDxpQHJvbmcubW9l
Pgo+Cj4tLSAKPlRoYW5rcywKPlJvbmcK
