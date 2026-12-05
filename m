Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434611;
	b=P5aTxLB7biC1l+hP9b8jTTSbLHmJ2Wki1YC3SiRKLzyuR2eDXLIXHtA3E3JDtXUhUs4R
	 nrMYdOa8A6oOJ8zbGA0e6DkEWD9XS63BRO7JghLxajJ9hcvUhT+wzpXF6UDN7sufTTjsg
	 yTQngmrAZJ+8pB3Qp3MZEx9/oW0CzbXNYkbPkEVGd9IlxNbhWTEOEW/bbp+180RbgaKFz
	 BQqU1OKis/uH9rEalER5W+0CXWSXWUGbAWL+FFO/DONiIANodRpp8vqWPTqKqlhe3SCTi
	 fKrTrtRcXtvuH7LadBZ0nuVWVdphHrBw8rmnRA0tWarWVzMaeNaFWZb0eesV70rZTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
	b=TDFdnZFwzfYT14+hwbWw1/iXZODLcJ/y77d63OUV2lMrJ9kWg/IoCSdnsGz+GU9jDPfz
	 61S323CHOhkpvltsCN5U5hBMoCrjqeRrC1IcQaev5t81yIJwhOQrKrl8ShXmm9F4QsbkS
	 nhIFcfyc+x0Nrw0qBDekwQ9/5CqEq6Joj1IgKkASiyLhVbsFnqyi3txURlg5B/UMvJ8mW
	 vMoHUCkpfbtv5NtdoSHibKuvgww/VhgDS29fK544fifqxhfa88jge+wUc7pFD0m3enEaJ
	 2Ex7JBmhw2bwxhv+HSuei+dK3HCxaaE5dp6/03NqfBDhvPBKY+RmRXeWbk/Tv5bx0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C1A606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05bc71e01so10710935ad.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 17:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434611; x=1797039411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=p9y3G+8vV2PG8ptnYROl+ynvt+JhZVblWEAJpCFAiY4yCBf7iyFN4ZN3yuki5tGDY7
         bzbpaWuUdCFMBWM+eLF+1UxP/b1uzEDdVIiUs+rcxaDg6E9Mbnv2d1xpHFNTaFTURXCA
         tiEZzhTU4J5vvtjkVS7w52ylvkSLBBEoNAMUTD6rDOD0rdbkqrCAnvb4Xbmxj82IBRCR
         if6wUTsggop48okXRaBF82LYolO3jWoPrFr6uXX/vHKh4xlLEWCSWD8XxhBppdZHEtQo
         1GvF6GkiqsYBAnPJmrSX13KbxFFVD2UNUdq+FYM4IBGp9f+ye55iBJ2DEj3DDZRch+/x
         Gn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434611; x=1797039411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=LYb7vA8sv+KyfXzDEheW/t3hNJ+wgEg1txc6ofSg18+xAFlgdBDsiGrTdfHIIbPLiZ
         yzljpOJMPiowFhcnmj+FAw0NlOoRIymTVYxxici4RDUYDSfKVWltbLus7XX8WgWDVpiE
         p8udeER55FaCG2VI5ZO5m/7fDGKdlhvquAPBPPkhXaggPfpFxF8sGwSKudLQY/1sdG3l
         EYS+WllVTzanUln+hvhgpEWO+H7JNyRghIZXZCGp77KhDClyDVJ+RhMufq0XEJ+I2JJi
         y+N8k38HBs9QF8zgwh7HlOYdsHjM4auXMV2d+UWfFmAeTtu6jZ+E/xEokHus269/Wmsy
         u3eA==
X-Forwarded-Encrypted: i=1; AL+hErE/zqssSqCk9rNDsR1UY5s9G+w1XhTiTpc1yUJsRCV4/kWgq8GeIia6FOIyJJPgiGxv2VUomwUsCi2dLTOyzwBOt6iZ@vger.kernel.org
X-Gm-Message-State: APuU4Z99U8b+/wCdKvqElcUucfUW/NBG/ijYIAvQy0k1uB+g5HM99Fxz
	904Xzi/pXRHMS69k9Cb4Ih7p4Qi1dTcQNdKlezod6/wnAXINUT0zmIfS7rvwd6g9yA0=
X-Gm-Gg: AZFdTZfStJzPjyT2+GBbrQOqycfZ5HG2Dp++2lC38jsxQAE+VPzke7ggBGRSyTMng6I
	2waUB8qO6+7foLcTkRJDTbcocXJk0tHLWhPADc3kz95iRUzvFXPP11ojjo971V93PAXoUwPkIMl
	gl5SK1s//Rsuul9D52uWmkDJZD2OtuaAsoMChT80Movl5bYJnhUzo/kESNbd0qY3sOiE3dcLi8v
	99SPr2HCz96XrBxT/fJQ1SRduxx7ccyGRUhalHM+8bHsznY8PhZqsfsHo7bTtDi01KgXEaYmsCl
	KY7Skt8izvD/aQ9GHKm0eTUYtdOemDddGxsIipLYMmIHEtSov5vzi70isDj+G4esxy2nmGGjork
	3X4s6ldAbmSQngJPR+Pauq9NxNJ3rqDmYTg2WRSKzV+WURcmDII8NXsuMEC/BbyRWkm8dVnzLOR
	CcyjPJRY9Ayl6LLm8z91wGSYSUM4qVieLrzYZ2K0BrvHicMhDPKjqUn2qCMUZtESXN15kFeZTiV
	LbV59NG4VzH8zlhGgPmJEfdCJ5/wORbANE++ES6iT6Fngf/ehFJ4RfIXuUr1XL8eHzOJUivIb9y
	/2qITYGK+Ec0JLDe7xkJl/Ebfp8XpS1CrWCL1rm9JLxSXByRI5BQDBzgVqZnWQuKaekY4C9ylXC
	sKFmfEsOOfF1zSK+Qy8EeL+7sdvQRM3RGWdI=
X-Received: by 2002:a17:902:d504:b0:2df:4dc5:e12e with SMTP id d9443c01a7336-2f1ba173275mr32966085ad.27.1796434610555;
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ccd3sm20347595ad.36.2026.12.04.17.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	platform-driver-x86@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/3] usb: typec: ucsi: gaokun: Validate and defer port updates
Date: Sat,  5 Dec 2026 09:29:20 +0900
Message-ID: <20261205002923.1370-1-getfeus@gmail.com>
X-Mailer: git-send-email 2.49.1.windows.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGksCgpPbiB0aGUgSHVhd2VpIE1hdGVCb29rIEUgR28sIHRoZSBFQyBkZWxpdmVycyBjb25uZWN0
b3IgY2hhbmdlcyAoMHgyMSkKYW5kIFVTQiBwb3J0IHVwZGF0ZXMgKDB4MjIpIG9uIHRoZSBzYW1l
IHRocmVhZGVkIElSUS4gV2FpdGluZyBmb3IgdGhlClVTQiBldmVudCBpbnNpZGUgdGhlIGNvbm5l
Y3RvciBjYWxsYmFjayBob2xkcyB1cCBpdHMgZGVsaXZlcnkuIEEgZmFpbGVkCnJlYWQgb2YgdGhl
IEVDIHBvcnQgc3RhdHVzIChVQ1NJX1JFR19SRUFELCAweGQzKSBjYW4gYWxzbyB0cmlnZ2VyIGEg
UEFOCmFja25vd2xlZGdtZW50IGZvciBhbiB1cGRhdGUgdGhlIGRyaXZlciBuZXZlciByZWFkLgoK
VGhlIGZpcnN0IHBhdGNoIGdpdmVzIGdhb2t1bl91Y3NpX3JlZnJlc2goKSBkaXN0aW5jdCByZXN1
bHRzIGZvciBhbgp1cGRhdGVkIGNvbm5lY3RvciwgYW4gZW1wdHkgbWFzayBhbmQgYSByZWFkIGVy
cm9yLiBUaGUgc2Vjb25kIGNoZWNrcwp0aGUgcG9ydCBhZ2FpbnN0IHRoZSBhbGxvY2F0ZWQgYXJy
YXkgYW5kIHBhc3NlcyBhbiBleHBsaWNpdCBtYXNrIHRvCnRoZSBFQyBmb3IgYWNrbm93bGVkZ21l
bnQuIFRoZSB0aGlyZCBtb3ZlcyB0aGUgdHdvLXNlY29uZCBmYWxsYmFjayB0bwpwZXItY29ubmVj
dG9yIGRlbGF5ZWQgd29yayBzbyB0aGUgSVJRIHRocmVhZCBjYW4gaGFuZGxlIHRoZSBVU0IgZXZl
bnQuCgpDaGFuZ2VzIHNpbmNlIHY0IFsxXToKLSBTcGxpdCB0aGUgcmVmcmVzaCByZXR1cm4tdmFs
dWUgY29udmVyc2lvbiBhbmQgaXRzIGNhbGxlciBpbnRvIHBhdGNoIDEuCi0gSW5jbHVkZSA8bGlu
dXgvY29tcGlsZXIuaD4gZGlyZWN0bHkgZm9yIFJFQURfT05DRSgpIGluIHBhdGNoIDMuCi0gUmVn
ZW5lcmF0ZSB0aGUgc2VyaWVzIHdpdGggZ2l0IGZvcm1hdC1wYXRjaCBhbmQgcHJlcGFyZSB0aGUg
bWVzc2FnZXMKICB3aXRoIGdpdCBzZW5kLWVtYWlsLiBUaGUgdjQgbWVzc2FnZXMgb24gbGludXgt
dXNiIGhhZCBsaW5lIGJyZWFrcyBpbgogIHRoZWlyIGRpZmYgaGVhZGVycy4KClBhdGNoIDIgc3Vw
ZXJzZWRlcyB0aGUgUEFOIEFDSyBwYXRjaCAoMi8yKSBpbiB0aGUgZWFybGllciBwbGF0Zm9ybQpz
ZXJpZXMgWzJdLiBUaGUgc2hvcnQgSTJDIHRyYW5zZmVyIGZpeCAoMS8yKSBhcHBsaWVzIGluZGVw
ZW5kZW50bHkuCgpFYWNoIGNvbW1pdCBjcm9zcy1idWlsdCBhcyBhbiBhcm02NCBJbWFnZSBhbmQg
bW9kdWxlcy4gSG9zdCB0ZXN0cyB3aXRoCm1vY2sgSTJDIGV4ZXJjaXNlZCBFQyByZWFkIGVycm9y
cywgZW1wdHkgYW5kIG1hdGNoaW5nIHVwZGF0ZXMsIFBBTiBBQ0sKYnl0ZXMgYW5kIHBlci1jb25u
ZWN0b3IgZmFsbGJhY2tzLiBUaGUgZmluYWwgc2VyaWVzIGFsc28gcGFzc2VkIHdpdGgKdGhlIHNo
b3J0IEkyQyB0cmFuc2ZlciBmaXggYXBwbGllZC4gSGFyZHdhcmUgdGVzdGluZyBpcyBwZW5kaW5n
IGZvciB2NS4KCk9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBjaGFuZ2VzLCB0ZXN0aW5n
IGFuZCBkcmFmdGluZy4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL0NBK200S3JEPT1G
aHJtdFp0dStVOWJqUlgyeVN4Q1Z1M0M0M2VSYkhRMmE9NVJDMHZUZ0BtYWlsLmdtYWlsLmNvbS8K
WzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErbTRLckM0LW9Fa2cyXytfQj1rbjVPYnFB
ZDFaQitmK2hwZTUzQ21xeDQ3TEhuR0RRQG1haWwuZ21haWwuY29tLwoKVGhhbmtzLApMZWUgWW91
bmdqb29uCgpMZWUgWW91bmdqb29uICgzKToKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IFJl
dHVybiBjb25uZWN0b3IgbnVtYmVycyBmcm9tIHJlZnJlc2gKICB1c2I6IHR5cGVjOiB1Y3NpOiBn
YW9rdW46IFZhbGlkYXRlIHBvcnQgdXBkYXRlcyBiZWZvcmUgYWNrbm93bGVkZ2luZwogICAgdGhl
bQogIHVzYjogdHlwZWM6IHVjc2k6IGdhb2t1bjogRGVmZXIgbWlzc2luZyBVU0IgZXZlbnRzIHBl
ciBjb25uZWN0b3IKCiBkcml2ZXJzL3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYyAg
ICAgfCAgMTYgKy0tCiBkcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5j
ICAgfCAxMzYgKysrKysrKysrKystLS0tLS0tCiAuLi4vbGludXgvcGxhdGZvcm1fZGF0YS9odWF3
ZWktZ2Fva3VuLWVjLmggICAgfCAgIDQgKy0KIDMgZmlsZXMgY2hhbmdlZCwgOTAgaW5zZXJ0aW9u
cygrKSwgNjYgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDkzNTc4MjlhYzYwNGMyODUxMGI3
MWIxNTRjYjY2MzBhZjgxMjI2ZmYKLS0gCjIuNTMuMAoK
