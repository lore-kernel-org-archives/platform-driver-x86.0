Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267073;
	b=VLwql/FHznuKIbsgDIAqbXw/mLwoEVIB4onoJ/OxPr8IL3k7arXrmlQJaDr1kfSsmKNy
	 9HTl6sESnrKPLghImQacoDNo2gE58EpG9lWCn0w5qCL2AEoEFPRamuY1OS+ThPhl7rq9a
	 MhMmNI+eVOmaKbLVVDulMVTnNr1+t71gxFo0EGoH74CEeZsnaXLJuz1CQC1JSyI3KNlES
	 MoAoq+Wfk+XKbVsyAssklFwrWYZHy/ctzUG5EuOJminEXYAuNzJ8xAjAHUvuSe1Ix+5qR
	 a3nwaKyy862uKK5x8JU4lL7697TWSmq1txpuQroM+lPPOg75ixD584ekf0+De9dcQYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
	b=lQBG6S1fwE5KF9Rr3bOG76xcTpEF63bqCSMVnpQWz6Zw3fdlHnKPs0zCDeTfET9zPl1i
	 JrZFIngUUNa9ehAvIYy9ldVtYqR2jbg7cnVpch7bMuAGmTy9ijus0EGIBCC46ojbQ0daj
	 Y1vdpCqjWVyV4rXjvwqLnC9gpc7sFQ3ZltpwqR9QzdqFzPH4RIIEK/VuXOj50ab1k6q+G
	 wP9Bbiy3rHTyumQAmT+Z6/uCZ/dGKYVKOZf3g0jOj6uKNTQxVug8p7pzpwb8hzjiNJU5m
	 A1elIuXscrGmfI6nl8xadEHb6dMJS2Lx9mix0wwidepfCYQYJsPxPSUhQ8P7Pz/yv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0reZ9z;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9DC606A689
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9DC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0reZ9z
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1613648a91.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267072; x=1797871872; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
        b=LI0reZ9z0DA84Dc0FJacs11I+8631RRTF6PPx8oJw7HD6xsweT4G3m2/swNxKP1xVO
         E/P8QLL/fRF5D0q3nfIbSikiFW9qGLspEmcOynDfX4/fSvUOTnBJLjOJtlmpcL/bcw4h
         +a80gn+BNay8l+rNJCC6D9tvilJdKDCLlnuEVn/GN1f7sTCAyxqVdn3kzFqkIUQa++Eg
         hbYl3jEG1jCiasJJJORRW7ED7pPF2HVtbjdRer6VXGisjse1HbXWI61j6oep7Fkje2k5
         xGnUht9O9agy2Np7193j++PBNSeOm/LC97K263TLilcrWEGrXlEOq3DvYAG/BGgmj6/k
         k49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267072; x=1797871872;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
        b=r0F2Mk1MCPahgv+VAoMJq9MxY0r1FHBTI9R5T17MiR/gK3zLnuYHU3jYckaKIXFTZ4
         EeJVhj/rTZbXi92XSaqVy76bnvN6UELaoRijsISCBOdnyg4DPHz60y0jMMCGcIeDwsfZ
         TjUJ3Af1fr7FOA/XhmP3OYFH2DBrEj9LOYbLzEpYZ4LSGzzw6Qe+5TzKJK7zbyi9GwhE
         XmjIF1hy9ByFneAvQexm34lao5IuAll11UEUkEciWqoFlvTeSPSPdJ12Umh4juC6RCzE
         VkDWtVBIRtixyxlA01SOPSVgaQq/dosYb2Hz3JiWML4wcEBPgE2VWMpo+Yte0ZeBI5Z7
         H8tg==
X-Forwarded-Encrypted: i=1; AL+hErHXjbk+hwjPGIgxQTx/bevPap97LKFYhryUZyHWuOtLbr+G7LOclaPwFkuZTl6FKRpkc0WpQzUpdL9llkvmV/o6b4Gi@vger.kernel.org
X-Gm-Message-State: AB4q+uG82Idf/0FQmvqmTg+vAWbsPVsZO7S2gaEq+K4RHh3/nTsJE0Qc
	eSFjuFN/1ezp6UnlhE6pCzSIm0oE2o2kod5IpT27cw44k5xBNmbGNbnV
X-Gm-Gg: AZFdTZdTXF4OruyDSO7jdYoHeKZJRikJJKO7xBU1qmVt9ttwbfS2DOmFcTs4FYpwZWM
	u2+021waFnAqGvbFvndIB8gSGCd2yzTmZl/fTArAVCewIGC75TOsTVi7RXJqnfL/M2KnEHD0+2K
	cJ3yE23VMWh/mbFy8gVL1AVbu2FznOKI8ntZ8IfgfqtNsQfOnmMnocVPNVZz4tUkWUUfMOTxFgP
	8Ga+v46PD7eHHi8tMoJkVMjPGISQSDRLn5YY8KWJSLK7x+BFV7cxK3GWr47AcltSSzDOJ5M27tZ
	ATywXNsOgwowat7qZ/bFxovwuE+ad24saxTwijkN0b3wd12+btA3ZVzdPQGY+TLSrWy15BHiC/j
	HC1sAamByrPmaZxPiExTOJV2zi+UXezR3n0WyZsEoZR77qtSMncu05a99OcJ0jEq9JUCUHUxGd2
	3oMq2Sd9po8m/YZP8oIFprkIIArTlk1NrHVAvdom5AXTUiXwSM8EjjNSIZNb7cgEG4MjCRj6SP0
	oSwHSCGXjyXnM3gFmblSCcP28/U76siPchuBZvX299hWjS660v2G0t1kNg/+8zm6SQaZiWP2lK5
	QObmbyzRebgYI/EqPz/djVmtgw5LzGCIAYSyVvfxVV2R/q3zQO/MzZ1fb5QK5IrdMVfRUKN0Oz1
	hudP3OBEuiamxtQK/W4NNR2lT4DD7ibkywHQ=
X-Received: by 2002:a17:90a:dfcf:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b8e0713933mr5746515a91.49.1797267071871;
        Mon, 14 Dec 2026 08:51:11 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5760d7sm780216a91.8.2026.12.14.08.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:11 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3] platform: arm64: huawei-gaokun-ec: Reject short I2C transfers
Date: Tue, 15 Dec 2026 01:44:06 +0900
Message-ID: <179726664516.526.4039515463281815110.gaokun-ec-v3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Z2Fva3VuX2VjX3JlcXVlc3QoKSBpc3N1ZXMgYSB3cml0ZSBmb2xsb3dlZCBieSBhIHJlYWQuIElm
CmkyY190cmFuc2ZlcigpIGNvbXBsZXRlcyB6ZXJvIG1lc3NhZ2VzLCB0aGUgaGVscGVyIGxvZ3Mg
YSB0cmFuc2ZlcgplcnJvciBidXQgcmV0dXJucyB6ZXJvIHRvIGl0cyBjYWxsZXIuIElmIGl0IGNv
bXBsZXRlcyBqdXN0IHRoZSB3cml0ZSwKdGhlIGhlbHBlciByZXR1cm5zIG9uZSB3aXRob3V0IGhh
dmluZyByZWNlaXZlZCBhIGZpcm13YXJlIHN0YXR1cyBieXRlLgoKUmV0dXJuIC1FSU8gZm9yIGEg
bm9uLW5lZ2F0aXZlIHNob3J0IGNvdW50LiBQcmVzZXJ2ZSB0aGUgYWRhcHRlcidzCm5lZ2F0aXZl
IGVycm5vLCB0aGUgRUMgc3RhdHVzIG9uIGEgY29tcGxldGUgdHJhbnNmZXIsIGFuZCB0aGUgZGVs
YXkKYmVmb3JlIHJlbGVhc2luZyB0aGUgdHJhbnNhY3Rpb24gbG9jay4KCkZpeGVzOiA3NjM2ZjA5
MGQwMmUgKCJwbGF0Zm9ybTogYXJtNjQ6IGFkZCBIdWF3ZWkgTWF0ZWJvb2sgRSBHbyBFQyBkcml2
ZXIiKQpSZXZpZXdlZC1ieTogUGVuZ3l1IEx1byA8bWl0bHRsYXRsdGxAZ21haWwuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tCkNoYW5nZXMg
aW4gdjMKLSBSZXNlbmQgdGhlIHNob3J0IHRyYW5zZmVyIGZpeCBvbiBpdHMgb3duLiBUaGUgY29k
ZSBpcyB1bmNoYW5nZWQKICBmcm9tIHYxIGFuZCB2Mi4gVGhlIGFyY2hpdmVkIHYyIHBhdGNoZXMg
aGFkIHdyYXBwZWQgZGlmZiBoZWFkZXJzLgotIENhcnJ5IFBlbmd5dSBMdW8ncyBSZXZpZXdlZC1i
eSBmcm9tIHYxLgotIERyb3AgdGhlIFBBTiBBQ0sgcGF0Y2guIENvbW1pdCBhMDU0NDkzZGViYjYg
KCJ1c2I6IHR5cGVjOiB1Y3NpOgogIGdhb2t1bjogVmFsaWRhdGUgcG9ydCB1cGRhdGVzIGJlZm9y
ZSBhY2tub3dsZWRnaW5nIHRoZW0iKSBpbgogIHVzYi1uZXh0IGFscmVhZHkgaGFuZGxlcyB0aGUg
ZW1wdHkgQUNLIHdpdGhvdXQgYSBuZWdhdGl2ZSBzaGlmdC4KCkNoYW5nZXMgaW4gdjIKLSBObyBj
aGFuZ2UgdG8gdGhpcyBwYXRjaC4KCnYyOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL0NBK200
S3JEdjAtNjlrWHlNLXEza0sxTzNkbmJhZFd3REg9cyt5SF83dUV2VkpzajJvd0BtYWlsLmdtYWls
LmNvbS8KdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErbTRLckM1PVF6WXRoZFdPeWVK
eTY4T3JnVENyS2RZRlJvdkQzdlJDK1YyNk5rcUd3QG1haWwuZ21haWwuY29tLwoKT3BlbkFJIENv
ZGV4IGFzc2lzdGVkIHdpdGggdGhlIGZpeCwgdGVzdGluZyBhbmQgZHJhZnRpbmcuCgogZHJpdmVy
cy9wbGF0Zm9ybS9hcm02NC9odWF3ZWktZ2Fva3VuLWVjLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9wbGF0Zm9ybS9hcm02NC9o
dWF3ZWktZ2Fva3VuLWVjLmMgYi9kcml2ZXJzL3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4t
ZWMuYwppbmRleCBhYzIxZjczMmQwNDFiYzE2YzA4MjQyZDViODJjMGNjZjYxZmJlNmUwLi5hYmYw
NWU3ZWM5N2YyOTcyODQ3MjdiYWI3YTI3YzcyNzY1MjRkNjgxIDEwMDY0NAotLS0gYS9kcml2ZXJz
L3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYworKysgYi9kcml2ZXJzL3BsYXRmb3Jt
L2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYwpAQCAtMTQ1LDYgKzE0NSw4IEBAIHN0YXRpYyBpbnQg
Z2Fva3VuX2VjX3JlcXVlc3Qoc3RydWN0IGdhb2t1bl9lYyAqZWMsIGNvbnN0IHU4ICpyZXEsCiAJ
cmV0ID0gaTJjX3RyYW5zZmVyKGNsaWVudC0+YWRhcHRlciwgbXNncywgQVJSQVlfU0laRShtc2dz
KSk7CiAJaWYgKHJldCAhPSBBUlJBWV9TSVpFKG1zZ3MpKSB7CiAJCWRldl9lcnIoJmNsaWVudC0+
ZGV2LCAiSTJDIHRyYW5zZmVyIGVycm9yICVkXG4iLCByZXQpOworCQlpZiAocmV0ID49IDApCisJ
CQlyZXQgPSAtRUlPOwogCQlnb3RvIG91dF9hZnRlcl9icmVhazsKIAl9CiAKCmJhc2UtY29tbWl0
OiA1NjE2NjFlYWRmY2E2ODNjMWQzMjc0NmRiY2E5NTFjNjA3MDhjZjc1Cg==
