Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347781;
	b=U3xUdHkXI5OZ/A0jHYMPWbhppVJFysEJ1ScZccGw305TIaPr96gdiKPJfLth85HT/DTK
	 nZCAYAZI34itwykLcwWSkYd2TPyo48alKG7RSUIjt6eHlVFZm99SJZYr1Nw6SZxFHJQi7
	 cZPwOhaWWd6f4p6SkW+fmZzm6fPgT2OOPkjg7xNKLQdpzb7LJABo6WdNCZJxkALMAUS4P
	 K6/tR1N7kVqVDh1nOOne0kG0I9r+b6OpUc7CntBOW1RvfZKHXzLYynEblh1C0a3nvcT6R
	 sTEQi+zD/FTHSpdtKymw0CZl607q47KaoCUxtGFeWdVoi0WwcqCbXrBm9SsjSRLjtvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347781;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=e8XeXWwkGsuI/tZ5Vyzkv0NVxc7jiKsUFzVrDVxCeXw=;
	b=p/KEgHv413IkVyQOHeEV0Q/slpmLEwhb7SXP8/j4hUqtQFhEQPSsBSsg4YpXJj2XFeyL
	 d7Jv1FDfmY1GgC8Y3l3gl3NICWR/3JV5aUZQSz24eiO0LWgLrpK7THNMaqoH2EMH4ZcjS
	 QGiSHiTatOgjFNNCO6clJ37vglMSRp18tC3GJlTH76DN4vBZ4tsQiWIRAPXT+0nHieZbA
	 JCx8CQOpXQ3gB+jWohO2IHNGkXABwRqbE+5ccTInhCjFU+aj6CXdE67Xw5lzRgvRdxrt6
	 O7OFyTPNvSpFqcFmrcRsGFj4R5w0smI5YDdxzPiKG5E3Tx096JL6Mq3EfMu4PvU+PIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=yeofqGfj;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C30C606A337
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C30C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=yeofqGfj
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E20A6A7CF9;
	Tue, 15 Dec 2026 15:16:13 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 224F332;
	Tue, 15 Dec 2026 15:16:12 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:16:10 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: luzmaximilian@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/surface: aggregator: Guard error-injection
 trace events
Message-ID: <20261215101610.314c84b7@gandalf.local.home>
In-Reply-To: <20261215083304.4438-1-sowmyatorra@gmail.com>
References: <20261215083304.4438-1-sowmyatorra@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 224F332
X-Stat-Signature: g5hcckrpr3czkzafr7ehckr6e31sqzhi
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1919oUBKBQ+sHH+dctnJoTC97163uDGGUA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=e8XeXWwkGsuI/tZ5Vyzkv0NVxc7jiKsUFzVrDVxCeXw=; b=yeofqGfjayFjOdObIq+m3m2v3UMYxRsmRJNM5OTh7UNQNyA++c+4Ryzr/2UU7AU4zMuVvzSGWXpiWdxBGrzXRvmSZIyuU/CnQIg4uIJGWSat1N/6i4eOKuWwQChURLxBHeTIv7xsZtLuui7kplx+LF9fSXwM0eKV0gbQxuwc2M8=
X-HE-Tag: 1797347772-77705
X-HE-Meta: U2FsdGVkX1+mKBB1ZXzLevdUO5vNahXAq1yYA0fmjwi08nF9cI32kbN0Pjj82YKLnR8zvMRdYl+/4FqcC80rGI03i3/qQTXvxlDfZ2kjl3OXFdhIZlxXUeq4HXS38tZaCIjf4kcwZOYg5bXyMtum6ctry11gXT7jhzGiJkh1qKENuva/fMy2I79L4JZ37QU9DNQZpxJur9Lezq2saNwT+PJ1qmFKPGxyAordr8CdCdSwVA2q+R/iV5SBCnlgpk63q6UHqCsLdHVG3qauYarCjY1qGGweQEtNpuTyKbwwQ4BnyOPGfd7KzpGovlFC3w84pFRtBvgTUrFIYgD0xHDmtCICbG/+JJfXa8045Bif0/7DXy7yl3j3oEc0HI9+z9QF4ADAhusbcO5v1uQ6004G2A==

On Tue, 15 Dec 2026 14:03:04 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit 02be44f6b5a9 ("platform/surface: aggregator: Add error injection
> capabilities") added seven packet-layer error-injection trace events
> without configuration guards, while their callers depend on
> CONFIG_SURFACE_AGGREGATOR_ERROR_INJECTION.
> 
> Move the dedicated data event class and its helper macro alongside
> these events and guard the group with the same configuration option
> to avoid generating unused code and data when error injection is
> disabled.
> 
> With the tested x86-64 configuration and error injection disabled,
> size reports a reduction of 4192 bytes in core.o: 1832 bytes in text
> and 2360 bytes in data.
> 
> Fixes: 02be44f6b5a9 ("platform/surface: aggregator: Add error injection capabilities")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

Note, in v7.6 I will make unused tracepoints start to warn during the build.

-- Steve
