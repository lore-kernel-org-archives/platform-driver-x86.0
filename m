Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532498;
	b=mGl/vwNjKOhSkP1x2TkVpR6MR0JkCcwg1HZCh2TEYT7in0XabexVy+A3/ovyQrt5F4su
	 pxxo9nAThIK6Br7AFs9OkUy+DEa/7QdpzrJ8QuAbg6680bBV2easfSLRRTuiFJNhlib4w
	 iDgDjHT3N78hD85sTNcgyCx8QhLI7cQ/fNLZ4NGAU2h1sEAsZnRvu2rQwn7l7MS2iBohV
	 P0ddpeYGgyOEZlv1IbzzOE+k2M1/cRJfyEZWaxwl5qJdYCXoF3TBFyvmnRu+157jm/QZ9
	 Ht0uCkJuIt6lTb5YDNwAvkYjXLkSYQ7EyMsNzCyBwBtTn98s9oP66Kqm3rrbYodpkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:Organization:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-PPP-Message-ID:X-NC-CID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id;
	bh=sFPkqxpXgZfHIzz/o/EOjoyvIS1kB1Rs8L+IkW/lVZk=;
	b=T+35tibLxprhotYYygd2JAoZX9IxE6EqKwBO7IxFdQid7vO3IL1bBlEXgnAAyrlicQQL
	 g143VYw4GeShGn5VtGWI3TJTjUZ2ejoQ4CxYmvFzomB4/Dlh2YzUSRji+UEmVQP4KYhKr
	 Nrz9sWgYJYE8tT07cLe0+61WBObmYAEWTu8IFeziDa9goHq9kQ9TXIAxiOBnUdfQP27WE
	 3y+v19DzFpLaoxOI48Hf413abItiDNAfYipFKPHX8EanTgUgdpI69YrXBu57V+rG4JjC8
	 KcbCCyniUCXECFIL/xXhXyYXS2XabmJ3cp2CrGTg5pIVSB27hxwH3vHpRhg1GqQD3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=colorcube.de;
	spf=pass smtp.mailfrom=colorcube.de;
	dkim=pass header.d=colorcube.de header.i=@colorcube.de header.a=rsa-sha256 header.s=key2 header.b=jjCBkqdR;
	arc=none smtp.remote-ip=188.68.63.98
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FE0606A31D;
	Thu, 17 Dec 2026 18:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=colorcube.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=colorcube.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=colorcube.de header.i=@colorcube.de header.a=rsa-sha256 header.s=key2 header.b=jjCBkqdR
Received: from mors-relay-2501.netcup.net (localhost [127.0.0.1])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jqzvg6VWSz6QWP;
	Thu, 17 Dec 2026 19:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=colorcube.de; s=key2;
	t=1797532447; bh=Ceb4IHfXop51m4b9dcShriTH9hadomjssar+Ry6JS68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jjCBkqdRAAhQgdLF0nQk4aYxzOmTEu13PlHJlz1t2VycM/CHWtOX4d9SCnu54nfBP
	 OzUY5tX4GkLapxLClCrp1BD3KAXSN/ExYMY0w4QNq0BjxIP8kUNWSnss4GA1RTSjLc
	 lDiU/oubgkDKQ9ws9RIt6pQpccN2933CasnllbRyhIo7pTKTThvG+r9TLS54MNTAEQ
	 ZcOge3++Nvhv8wB6S4v2XsQCHwUbCn+jpGJROr5qve1qzLnljrzX7LqORosIm4iPOY
	 RvCeq265Q4duZaC2QTIWG5pqiMy+r3xTZOBFmPOyfA4dRrr6Z+NMJQ8d0VJ+nt2RN9
	 f9nA632LZRI8A==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jqzvf6qRwz4yRc;
	Thu, 17 Dec 2026 19:34:06 +0100 (CET)
Received: from mxe8c3.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jqzvX5KdMz8sZd;
	Thu, 17 Dec 2026 19:34:00 +0100 (CET)
Received: from eiron.localnet (unknown [IPv6:2001:9e8:6c69:3200:93d8:b8d9:876b:2da0])
	by mxe8c3.netcup.net (Postfix) with ESMTPSA id 010091C4CAF;
	Thu, 17 Dec 2026 19:33:55 +0100 (CET)
Authentication-Results: mxe8c3;
        spf=pass (sender IP is 2001:9e8:6c69:3200:93d8:b8d9:876b:2da0) smtp.mailfrom=rf@colorcube.de smtp.helo=eiron.localnet
Received-SPF: pass (mxe8c3: connection is authenticated)
From: =?UTF-8?B?UmVuw6k=?= Fritz <rf@colorcube.de>
To: Ilpo =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, Fuwei Xie <12313607@mail.sustech.edu.cn>
Cc: Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Eren =?UTF-8?B?w5Z6ZW4=?= <erenozen@protonmail.com>,
 Zheng Shuyang <yhshzh0@gmail.com>,
 Christoph =?UTF-8?B?TcO8bGxuZXI=?= <christophm30@gmail.com>,
 Denis Yakovlev <mfthesun@vivaldi.net>, Cian Ruane <cian.ruane1@gmail.com>
Subject: 
 Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power
 profiles
Date: Thu, 17 Dec 2026 19:33:55 +0100
Message-ID: <G01kECeiQLChnOp7LBAwtQ@colorcube.de>
Organization: Colorcube
In-Reply-To: 
 <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: 
 <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-PPP-Message-ID: <179753243632.15280.12349535495092178462@mxe8c3.netcup.net>
X-NC-CID: sE2Qn8kduVQdIOpBC6ZZH1tVuCpNa0BQ4laqkVPGkQ==
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 010091C4CAF

Hi Fuwei,

I retested v6 on the same FMB-P (global unit, Core Ultra 9 285H,
BIOS 1.13), Fedora 45, kernel 7.3.8. huawei-wmi.c from
pdx86/review-ilpo-next at bc1e05a16227 with v6 1-6 applied, built out
of tree with W=3D1 (no warnings). No extra keymap this time.

=2D platform_profile_choices is "balanced performance" (handler
  huawei-wmi)
=2D direct writes of balanced and performance, also repeated ones,
  return 0 and switch the EC (\GTUB 0x00/0x01, PL1 65/75 W)
=2D with tuned-ppd and honor-fmbp-perf 0.1.4, the KDE power applet,
  tuned-ppd, Fn+P and \GTUB stay in sync, with one desktop notification
  per change
=2D s2idle on AC in performance: still performance after resume
  (\GTUB 0x01)
=2D on battery (89%): writing performance returns 0, the EC stays in
  Smart Mode and platform_profile reads balanced, as Zheng saw. Fn+P
  is refused and nothing changes
=2D debugfs: call returns the flat list, e.g. GTUB
  {0x00,0x00,0x00,0x00,0x00,0x01,...} and GBCM
  {0x00,0x00,0x00,0x00,0x00,0x02,0x00,0x46,0x5a,...}. honor-fmbp-perf
  0.1.4 and the install script of our FMB-P fix collection read it
  without errors
=2D charge_control_thresholds and the BAT0 thresholds read 70 90,
  fn_lock_state reads 1
=2D no unknown keys, no warnings in dmesg

Tested-by: Ren=C3=A9 Fritz <rf@colorcube.de>

Thanks,
Ren=C3=A9


