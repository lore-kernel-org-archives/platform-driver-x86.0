Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481155;
	b=z38uFF5oCLEmqX7h92AVqb6gokKwwJwYtlvQCFeUxVYeDSSAF66nHRlvDYIDSGei0D6b
	 ClSE9OvsLKppEBxZjSHoBTpESjH8yZIPE3L6d/sTJn2iu/jVrvhpNPDa+8g+LKIkZZL7w
	 yevgmJd4XN/kKcWkeMnoklt3crsMOl8B0dHCoDU1f30bfo6ZSNf89QFHmId7Myd77nMlU
	 Gsi7hcQGvZTGqLSomKbKmkcy3LWw9qYROY5jgFs92FYbLVqXcyAvpRIOZkN0XCIpgygi6
	 L9n8elJysz9l3FOpinPkZoQPM83lZjoBVpiH58KL2nFuEMe/2Zn5l7CFAWeoPL6Rxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481155;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z9/+ak8UFfzz1sdRqfJzHrp3RJMZ4BanxmbgUIXqJvo=;
	b=GBmL3tW+RU/TYvsAXVGjkTTNPzGwNnaYnhscE08plobnl3C4TL2IO+ougGoemBbriTNy
	 TEPodP8G0GskftwIcZi7J54uLgf/Gj32UoI1ldBLnYASt8RGNE643W/bEDpY6eV8wG6b8
	 evZLnidljLlNixM72AEjZPIPCd9zs2zm7G0YYDNIhqsrhsuP0ZtNft2TTXxIqYA+SPmE1
	 MWsEHFTLSDDLzigRSPz5uqlCWVlVjaZYd8aQ1f8CAMw4dtgv/+qclS+a5g4/MjoDfwJTF
	 GKwYrrbVBRS/n38thM4QWh1MLkhMEWvKa5AHh4KWlSwmU3ssH6QBSmw01Dn6aRdFh+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=oT4PU1bu;
	arc=none smtp.remote-ip=51.250.60.165
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net [51.250.60.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB50C606A31D;
	Thu, 17 Dec 2026 04:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB50C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=oT4PU1bu
Received: from mail-nwsmtp-smtp-production-main-65 (mail-nwsmtp-smtp-production-main-65.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id CEBC1100040;
	Thu, 17 Dec 2026 07:19:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-65 with ESMTPSA id wIRkJPdafGk0-EEr3sJR6;
	Thu, 17 Dec 2026 07:19:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797481143; bh=Z9/+ak8UFfzz1sdRqfJzHrp3RJMZ4BanxmbgUIXqJvo=;
	h=Cc:Message-ID:References:Date:In-Reply-To:Subject:To:From;
	b=oT4PU1buL79MFWHF+3owoM2hbBK5/nKnkC4nthZ9mIXEv4db5Bzk16U1glWoGHY2N
	 CtVAMDD7/AkeK8/4DjRXCAT07na3a6nOFKx4FFWlQxtTu5NyG+4LMqdL16EQWnKspH
	 o5KGfh5vji9ht3/ywil3IKF6Mx8CXn4Of8N4poSk=
Authentication-Results: mail-nwsmtp-smtp-production-main-65; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <denis@mfthesun.ru>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Date: Thu, 17 Dec 2026 07:18:58 +0300
Message-ID: <20261217041858.150099-1-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
References: <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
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

Hi Christoph,

On Thu, Dec 17, 2026 at 12:52 AM Christoph Müllner <christophm30@gmail.com> wrote:
> \GFNS on the CREF-XX takes a 16 bit field at offset 16, so it needs a
> 4 byte buffer, and honor-fmi passes 3 bytes. With { 0, 0, channel, 0 }
> both fans are read correctly. I can't tell if the FMI-XX and DRA-XX
> accept 4 bytes. If they do, I can send that change together with the
> CREF-XX entry.

Tested on HONOR MagicBook Pro 16 (DRA-XX) with honor-fmi modified to pass
a 4-byte buffer { 0, 0, channel, 0 } to \GFNS:

  fan1_input: 1560
  fan2_input: 1380

Both fans read cleanly with no ACPI errors in dmesg, so DRA-XX accepts the
4-byte buffer.

Thanks,
Denis
