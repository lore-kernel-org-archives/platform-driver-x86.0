Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201432;
	b=NmO+XjRpHqztRhKVHvvMfmzlIMFAEvAU4jZZDewCAVrlBwLPYLJok3a1V8ZAlQKChcwU
	 wOb6njFqmg4yFYCZ1SJGNkIA8ydVZeN6fh8e2fV7GmXjjoeB5LN23ngAydhMjd5Xw0jIx
	 Zn1zKl8/Mvvv6lGW5b6L+1XGY3c5RFoUqb1ZNkJoLXiUWuPJYf6g+qMXF1zGjxZShw07p
	 xThsCIlHSPl7D6Ji4fPlh/oe0QbBfDRR4ky1NRMTbOosy+k6DA4TBaBO9fL9VAw3Q0Ibz
	 FpH5ianYMuJ+JKqHGvdz9N1YaoKQZ4Qt4frF4Vv+uKJSoeZQWo8Ki0RIeqU4Nd9j3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201432;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xqK3b/K0KhPNtLUEXtHogxYHe1FPnfT8G1D2X0iSjdQ=;
	b=1O7l89OUty5Yd8ZjKhqVuRtYYa79vSk0BY4bK264RR9kgdII4HG5sifFzrcKHTxUNFQL
	 jxJW5VEpxYlRn+0RtWTR1S1JpFLr7rDwZCqO/nmT3rG86NRqqRYC73cR10dajcMNMxzjm
	 w0Pt2H+G8R5AivJqD2/6VD6U6PyRKKVagr14tkROhIyLgR55XHlIy3oq5J+nMuMlTfK/M
	 NBUygw79HSpsgXiDFEthmfMpZZYNUs/IYHm3z75rs7iZstQP4Nj+d/rZMCmOLBT7uoJ90
	 cbSvNoke2NH5Jetc0VMwQNbJRxHX2wwmJX1/qoBBQXnbein/QmqLHb6+JV4TSc0OD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=U6msUMFD;
	arc=none smtp.remote-ip=220.197.32.19
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A8606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 12:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=U6msUMFD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=Date:From:To:Message-ID:Subject:MIME-Version:
	Content-Type; bh=xqK3b/K0KhPNtLUEXtHogxYHe1FPnfT8G1D2X0iSjdQ=;
	b=U6msUMFD9DmJbkc0bTvGHbrDZYO+4/eJzir2E7T0UMD5qjO5+7UJFIshVToxjY
	Ga/xumgaMy21duOAwGalPopYwG6wyMN/EhSTYxQZ1JoPiasN2IekqAqFr406hN7E
	W3VnrvYMGnC0s6EVyDR1v5RFzXHKaXonkGcckpSUeiXSk=
Received: from 210ac5881087 (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgA3l5JQYC5rLqrFBg--.12594S2;
	Fri, 25 Dec 2026 20:23:45 +0800 (CST)
Date: Fri, 25 Dec 2026 20:23:43 +0800 (CST)
From: lmybizexplore@yeah.net
To: platform-driver-x86@vger.kernel.org
Message-ID: <1174192390.21980.1798201423966@210ac5881087>
Subject: The in-depth adaptation of the Nawiew project on Acer Nitro 5 fan
 control is in place.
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
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:M88vCgA3l5JQYC5rLqrFBg--.12594S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZF4kCw1xXw17uw1UXw1DJrb_yoWkXFg_uF
	WktF9IkwnrZFsFqrWUtF4Syr4kXw4Igryqv34UXw1aya48tan3J3Wvyas3Zr4fGa18Jry3
	Jwnxuw1IqrW3ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: xop1uxh2h01zxruhq5hhdkh0dhw/1tbiOBGS2GsuYFEsaQAA3S

Nawiew has done a very solid job in this project. The three-level Auto/Max/Custom control of the Acer Nitro 5 laptop fan under Ubuntu, combined with GTK4 and DKMS modules, achieves stable operation, especially the in-depth adaptation of the hardware layer, which has indeed solved the actual pain points of many Linux users.

 Our team has been helping open source developers solve a common problem: The technology is good, but the project is easy to "hide". Many developers like you have made truly valuable products, but they are difficult to be discovered by target users. BizBot is an independently operating AI promotion system. It can automatically scan the entire network and identify technical groups who are looking for similar tools. After finding the right combination point, it initiates precise automated communication to help you push the project to the people who really need it.

 BizBot is free and can be used directly after installation. You can find it by searching xnx3/bizbot in GitHub. If you're interested, I can send you a quick deployment guide to get it installed and up and running.

