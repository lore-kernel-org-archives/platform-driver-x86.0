Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996781;
	b=pRjHjcb6SYVSElBiOUIdXETSaaeHAAxMPwoWzXZA9RRDluRlH2lLwkSZv+cX1zzIIKfW
	 9aBNO/v8ZwkqIJnJy3cl42fAFl+1cJ6XDjfAGIZBLxJhPtheEL+uTcltVqH8LDJ2bNNt3
	 YdZ0PYoRCsMPUWXkmbNpiL9qh0Ug2xL0q3oXoRqgssan9IMZ8F1bkYb3Kb3M0Oe7aGDQP
	 Heu4Y4H1hGHkwAfuSwL9IXhOmvIxH6Qs9JIIRHHsgPTsrnQX4uVfkoDC1OwrZv42BsVPA
	 WTdAPEB9WM8nN5ir/Maf3TQ6o1sWz76cG79cxVetH+0KS8gCnzLXvO8tYOEsDajjLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NLfL9mPVweriBZGmTpPLi2Ugl9hREn6vuA6BgSbHxkE=;
	b=i4zv0y5AsY5kayCPY1giYxR8ToeF/A+HjzFW3xDq2o6AqCl8w+41+wmLIP61tyiAR2ca
	 +9e2p2XaI1epiEr2vZe7AHX/gXUahfOqoJCHTMcIpCC2MGRC7+BH6zF95nSvRUZVAQwIK
	 NvlxpxUIUeHM2juq84NdzmmjkwLyCCNCzT8Czjw/+Y9Gbowb5b8fSxFf0N+KiDe9BVIMM
	 r5OOlruYBgpz/+UTlrdY2jJQ6gYBoNwesso9G5/Wk2IkvnzndkGfUMgkKIfKmCmDoeWr8
	 aWUftlSjNxUfq2s0ew95RIc3uz6uD3d93askccdnKhGDvN11uJ735/tTUkWgFkc0J8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctXzeENr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DCA606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 13:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctXzeENr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so565991f8f.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 05:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996780; x=1797601580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLfL9mPVweriBZGmTpPLi2Ugl9hREn6vuA6BgSbHxkE=;
        b=ctXzeENrfJ2dZzxdJAR2tCkakn9FGPsLECUwWi4lB6w+3TeniUnJ1dCI0CUyCemBNI
         eW9KeN4ewNQeM/HebVQV7HL8gTcqC/xWiycbpwuYzx528J5Mh8Wv3UKiVy6vVt49Ciw2
         dVkNqopWtLgghKDE3HGrllz3w8oQoqcqZDxv7grsNLTdyfoyEdP0irhlETee2/ucFd5V
         AxI2oSgm1glEV8pv/phcSqATK3hiFPiyJyGoMPsapORd/OTUwurx6+z4rcoukBvyAlSY
         jRUisj+uAli2gT+3tF5RwJzKTO0UIG6OoDhIDx6lIzo6CmbLI94Ch9dQNoKLhPjFGRrW
         GiUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996780; x=1797601580;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLfL9mPVweriBZGmTpPLi2Ugl9hREn6vuA6BgSbHxkE=;
        b=N0KDfGT4AfMipRGgNRrmurptD8Zxp1XWLvtAsi6LmthPOd2qFIlZH5CFg0GTVfc9/R
         XNBvJffGQ2m5vyvp97XhHnw8IdVu/NSegt71zGp961GDphEKHqa8ldvdgXZYIujq0F0F
         H9YOrcfVejcvwtQ0wJfEGzN6D9NGTGMjBTPdbI34uI4KTH3msw48NVsywhSl4jJWr+iU
         Uk1mEax/rgU6wXyP2ys6r9Z/nWZPnyrSJls2x4KmLUUFoNz2wL/ly2hclMkHd2K7gdfK
         nD69LsNK+kvDmBHCLMlEfApkV0KSQ1wb0dMotHr43WTZxNmjjYSjByR1S+yu87RMkDQU
         M1vA==
X-Gm-Message-State: APuU4Z+ABh2DAJXl7z4xWfOgVtHinhwI8i5lyN+DWyUArfYHEeW5L03A
	oCwJCZaqZbv6f31EthdKIOBKIiJlvHJS7rVrhJWFcKIM9/+gxKOXa1qdZgWwbO86qGo=
X-Gm-Gg: AZFdTZcIv+5r2g0hoIj4sM3/KARQhr1wCzX1KeZbTwP4rw8apfRApDztP7ann+kGMid
	amn7hJja7oswFtWwEYSbW5gTXIlGtpaOoFiI0PvV4I8T9R+z+jZIP/v7lwlFnG/8Fazgp7YX87h
	NTLFxSHlNJzogRGoJWDvHA4k061K9SNP3zUjE7kd6W6nKN5QNLQzTO8LHH0SzolC/M/ByuoP5KV
	tHf0+ILXUHL+jmTXt2XPdWWxDLNcJMsmgZanKkYQ2d7iBQ+FvmdI2Bm7t5vR3IOwfbomf0VSmwp
	aT8FxoHA5lfhGnT2de7PbkGGeSIJSktLv5YwksEopbisnk8qr+qPJxi59MoP654r1IPvgNEScmn
	8/ORXUYWFTUZ/mxvgGS8DchBojpsuJBlgRfYmvWQpsFEaoG3FNyD4ZuxC/h0kJOrb0SuUeBzzow
	N6uEpp6mcG8hTABVUkBIFxfuAq2nlSrnyxZLHmzMrR5KnrdTNQ2ZswXJM3s4s6iPUeuKemRsWht
	vGK1mGe3oqqBnfUbpAQxHCNebhWP+PuZ8onf0z/I68kUpoAhx+zfz1qbLTpqJb7eWu/+cKM2ief
	UDRNuGv4zx8CujajTy1kZJ4RXxUIa0XFSrI5A4RlYL0x7dibOcUmwQgqYOujGrbt2XUMcOU1zUJ
	o6+Ndano=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc27a25a1emr47388055e9.22.1796996779489;
        Fri, 11 Dec 2026 05:46:19 -0800 (PST)
Received: from Zbook.tail8cb26f.ts.net (195-192-77-110.dyn.cablelink.at. [195.192.77.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm5047775f8f.26.2026.12.11.05.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:46:19 -0800 (PST)
From: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
Subject: [PATCH v2 0/2] platform/x86: hp-wmi: Fan speed readout for HP ZBook Studio G8
Date: Fri, 11 Dec 2026 14:44:49 +0100
Message-ID: <20261211134554.12411-1-kayiscihasan@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the HP ZBook Studio G8 (board 8873), hp-wmi registers a hwmon device
with no fan attributes, because the board lacks the gaming notebook fan
WMI commands. This series adds fan RPM readout through the thermal
status WMI query (0x28), which this firmware implements in its GTMS
method.

Changes in v2:
- Split the refactoring into its own patch (1/2), with no parallel
  wrapper (Ilpo)
- Changelog states that existing boards keep their behavior (Ilpo)
- Unsigned offset, add <linux/math.h> (Ilpo)
- Moved the AI assistance notes below the --- line (Ilpo)
- Dropped v1 patch 2/2 ("Support max fan mode on ZBook Studio G8").
  Further testing showed that EC fan mode 1 is a more aggressive fan
  curve that still follows temperature (its target rose from about 3100
  to 3800 RPM under load), not a fixed full speed, so mapping it to
  pwm1_enable 0 would be wrong. pwm1_enable is now hidden on this board
  instead of rejecting every write.

Testing: each patch builds with W=1, and the series was tested on the
ZBook Studio G8 (BIOS T92 01.25.00, kernel 7.3.6). The out-of-tree build
used hp-wmi.c from for-next with devm_kzalloc_obj() replaced by
devm_kzalloc(), which 7.3 lacks. It hasn't been built inside a full
for-next tree.

Tool use: an AI coding assistant (Claude Opus 5.5, via Claude Code)
disassembled the DSDT, probed the EC and WMI interfaces, wrote the code
and drafted the changelogs. I reviewed the result, tested it on my
machine and take responsibility for it.

Hasan-Hüseyin Kayisci (2):
  platform/x86: hp-wmi: Move legacy fan speed fallback into helper
  platform/x86: hp-wmi: Add fan speed readout for ZBook Studio G8

 drivers/platform/x86/hp/hp-wmi.c | 109 ++++++++++++++++++++++++++-----
 1 file changed, 91 insertions(+), 18 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

