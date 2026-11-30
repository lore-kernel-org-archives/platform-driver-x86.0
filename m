Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044471;
	b=aS3hojl4Yy7ISUA/YUttH+56GYgfh+8pei366x9pThi+WyGBWnql+WVZManSBBJVyRoW
	 dpYn8SMuUuU2ZyA9m2bJGWMleGlFsm8Kh+v8qMLDSTYE8/kKJltDw8tQL0+AEJXPLD4cd
	 u4Mm/ZuNqYzrYo1o0P+Z9K/EbE8/wRdpkJNHGhX9cdMHoybs0OKTa32QRN28LZO5G9f7/
	 YEVoniuhFxtkw9SgTrVODHtj1+X0IKy5IODTrf2Tt2BN/xcdlvHzo4zWTfPabgFhtm7xX
	 7WKpDkmUaP1C4JUgzsofEwZPj1Ol3M9YGI2U5unoVLVt/zhsc/s/zGlYkYQAA8pNWYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
	b=kJkbJNeyY6DX9iqwYnwWaclfzwEdqb+pu1xxJz530LVI6PGDXgmVXUQzHlqs9p2G2n/z
	 zf4cr5L737dcp8suHH9axNRXDDN6wIy4i11bSJvUtJGDFIdkuFh8f+z6p8/L4vYP8NU2q
	 JeLYMPWYsF4q7kolAhbNTG8FbnOwv1yFBNQ/94o/xdVJ2OIpVflTTpZ0PySsHqkYKlxDx
	 1g/eDXcWka9ULgjBsuhdCFzzhPZdJF1ZC4CJFAtUdK1DZo70MvEO5BEsL25mIxXwGn8K7
	 J8papXq8pAH0GPo+j6pxSG/FdQ015oRMJNVZrEwlY9A6e83nd1vc/NzL1DKW+l7XylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE65MX9l;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29918606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29918606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE65MX9l
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-380c28f9e35so11359963eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044470; x=1796649270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
        b=QE65MX9lPWIctE8oGwWe2Q2USPPf+UW06EAwSKjglyu+J1DXPgQ60upl9HXyVEOYlC
         CvLlR9sVqv6cq5++XeqCBDU+7B+Vv/lPslj2f2siGLCKGKMBYZ8Bq8tTTiN1NJ3gGfIO
         2XMMu0J5njj7ilpMBZtBDYCEy2UoJ3khwxe9o+piiK+rLk9QH0zk6hTbdZ8SRW8oJYoc
         +pLcxTyS8/Sq3IQaI9Rx4h+U1nk+WIdQuGkoKXNQd8QSzsvIJbN6RmNkuYIHhtJym3Kx
         MS9+4NFGRrh3Uyy0L7YzlkuLRwXu4A3A/wmf67cINF3QTqGPQCN3efC+SQPlsqaFzAkk
         7jtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044470; x=1796649270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
        b=e47rmlXYH9lWMTFH8SEQLucXyhHmd3lBKCXb7ST0X0lFuhvbmWSkuq1AqNiuiiWnDl
         wcGsgpFPEhh+5iMWEJqKX3mk+ckvBvN2BdMmAoju50njLb04gMhkrNwvETeXqSdEHfqM
         qPmibX5p0fyKlbPDSvwKzGJ8R2eR/CQAQYdsNNe9fR94AVPHSa/TWylOE2+AIreF9FP0
         cvowzGXxxPvNl88nMMD+kxuxkt0mMuRncaFapEwBMgsbwTfBDcb92v23lsuPoDKEgHqY
         T64IRJo8Z8Ea5pIR9n/pnTdcwyszUZEkN/R4rA+PvbfdG87B148aHDeYlpnD/ZRwy5al
         vo6A==
X-Gm-Message-State: APuU4Z/onS7wwRIZgh1eETr1dVNM+5KK9g56KDfzMTg1I3AFdLHtGwwi
	zMumVKTyAkYfRcM8ovzV0DqDRJspLgfWrNiSixYMws8TciwC05gvIVSb
X-Gm-Gg: AZFdTZfUZk/quEgWtkK7hG+gb4tlLp1dGfBa7RbXOV115MV2ZfewxefZ3wN1fvdJugF
	j2rxzwbQeRJpd9rpDMT4xFBxUQF7txnfhpd/kzFSAJPy3ALzKBZr39TMqVxNkrzdEpJUmUXl29J
	X8U+fqWw07gBz8FecIVgW4OSKQS2yY4eGUIEEd8ZUFIV6mpxwa0H11t+gL2BXXActdb163Sq6dd
	7o8UWuCs1U4OL7un5DI36rMmEl6K8NZNq+gidfc/eroLJ5uQviJPZeks3AOGnDZiwUWyp7mgoxh
	QCxRgfqBwj/wOt6w18uA/ybfCdN2L6pVoyUDzdCq1FKm8I3REbpiV3w/ecUY482FxfGNXFuN66o
	STu3RUSYy95a+pSScOH7uFI0oE4VTKp7EKiVmuFsSfFzdOvt8vP9FyXgs/RMBG2O4u13WO4keGs
	qVSfr+UdHqUb7TAam+KNS7RAfIkcj0G52MyNkco1+eXJS3IcX+WcEqUzV3sAy7ybMcD7IGiIp5I
	DvfNw3JCGotgvSEulIf26g2HzeY7Pe7W8xfq/IaIsu/TRbuju+LxUc5wmhtE4rNUpuH7zUXd1fV
	a7IvVW01hFpsNdXq0jwuANZi2ULS
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr24061757eec.26.1796044470174;
        Mon, 30 Nov 2026 05:14:30 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:14:29 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Mon, 30 Nov 2026 21:12:46 +0800
Message-ID: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi all,

On supported ThinkPads, Fn+Space can select automatic keyboard
backlight control.  This series exposes that mode through the private
LED trigger "tpacpi-kbd-auto".  The first patch fixes an out-of-range
brightness value that was reported to make UPower stop tracking hotkey
changes on a ThinkPad X9-14 Gen 1.

This is v5 of the series.  Thank you, Rong and Mark, for reviewing v4.
The changes are small: the code at the end of the series is the same as
in v4 apart from one comment dropped in 5/6, and what moved is in the
patch boundaries and the commit messages.  For reference, v4 is here:

  https://lore.kernel.org/r/20261125084644.137506-1-kmatzkaczor244@gmail.com/

Changes since v4:

- 2/6 now contains the two changes that 4/6 used to make to the notify
  helpers, which let them work in EC levels, as Rong suggested while
  reviewing 4/6.  The commit message describes how this differs from
  the original inline code: a change between off and the auto mode is
  reported through brightness_hw_changed when the cached value holds
  the EC level, and a failed read of the level sends no notification.

- 4/6 is smaller accordingly and no longer touches the helpers; its
  commit message is adjusted to match.

- 5/6 drops the comment that repeated the one above
  TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT, as Rong suggested.

- 1/6, 3/6 and 6/6 are unchanged in code.

On the Reviewed-by tags: I have added the tags that Rong and Mark gave
on v4 and on earlier versions to the patches they reviewed, and kept
them where a patch changed a little afterwards.  My understanding is
that small changes do not invalidate a tag.  If a tag does not fit the
patch it is on now, please tell me and I will remove it.

As the end result is unchanged, I have not repeated the hardware tests
from v4: they cover s2idle and S4 on a ThinkPad X1 Carbon Gen 14, from
manual levels and from auto mode.  S3-capable models and other models
are still untested, and testing there would be very welcome.  Each
commit of this version builds without warnings.

The checkpatch.pl --strict warnings I see are for three commit IDs that
are missing from my shallow clone.

This series was developed with LLM assistance; I reviewed every design
decision against the framework sources and validated the behavior on
real hardware myself.

Regards,
Qiling Zhu
