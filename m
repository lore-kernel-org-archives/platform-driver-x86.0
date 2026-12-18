Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.25.134.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586414;
	b=xNFiwHvguiEtu1wHCNp+7O+3J/or3fAY8i3I5YvR6OnNZ/eAaIN56UzKF1lxS+4uQFZt
	 Q2ttj1dR3JBslTpWi8rgst8YPwB8m9xa1lim56CVSfnWddfX+eNa5An2eFoKOOeF9Pwl3
	 G11DfmYrIkgobVpy/qGxZo9r/Exqq2r3rXWder90Twza1ZxXl6xWf8IAC6DB3vLRda/9B
	 jTl/DEKyYh8uidaG06JCREHktkN6yUtmuMRNq/eoWyT3JldB7zyZ4AJU2lel/wRhxiGTk
	 Mcm8IEdbh4nC39HBo9M0vDZJwW2c4F5vVs/z4Wxj4pvNIJpUaA5WR2aWVDdIqelHb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586414;
	h=DMARC-Filter:Received:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 X-TOI-EXPURGATEID:X-TOI-MSGID:DKIM-Signature;
	bh=ZEHtg1ot3bkcgHbAaH/qPCES2zChdACzw9dpVHHSV0k=;
	b=Fk5yMoOFNSizdB6X65hmfbbmd8HKxPo4BX/JCGaNbH3HRpbZ7dWv3qHX0lJCGvrzlkVo
	 ZCVuooErkUQQawPfwozP38SdLLGAqMoLOGzS8H4zVbjE1RYaqUdW6xbDJl/0KmVTeBVr7
	 SReuaTQidtMfB9PEm+h80NqJyn0fDhMvgSaX12kjnC7sWqT8a0u0W5q8fJRSHFMGOdMVm
	 eT0qGZXNk57rvOTHdRtvmDX/ABtgyIySXR1CTCZFDGrB+ri+Ri6rm3qnpYcOG7p7WrXXY
	 2idNK7hbdxEb8WxbmVT73WdINmtU/1Di4jYmbcvGgrCVZW3ngpCg3OsrXznXfyqv4SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t-online.de;
	spf=pass smtp.mailfrom=t-online.de;
	dkim=pass header.d=t-online.de header.i=holger.magnussen@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=M1GKRnR1;
	arc=none smtp.remote-ip=194.25.134.18
Received: from mailout04.t-online.de (mailout04.t-online.de [194.25.134.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1307D606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 09:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1307D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=t-online.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t-online.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t-online.de header.i=holger.magnussen@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=M1GKRnR1
Received: from fwd71.aul.t-online.de (fwd71.aul.t-online.de [10.223.144.97])
	by mailout04.t-online.de (Postfix) with SMTP id D34D688D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 10:33:24 +0100 (CET)
Received: from [192.168.1.88] ([91.5.111.41]) by fwd71.t-online.de
	with (TLSv1.3:TLS_AES_256_GCM_SHA384 encrypted)
	esmtp id 1xeUL6-3zxzMW0; Fri, 18 Dec 2026 10:33:24 +0100
Content-Type: multipart/mixed; boundary="------------35sJFTnrTZNhTzu1vRnxWoey"
Message-ID: <4d568bb4-3529-4f49-9523-f47d8cc6f1fb@t-online.de>
Date: Fri, 18 Dec 2026 10:33:24 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: de-DE
To: platform-driver-x86@vger.kernel.org
From: Holger Magnussen <holger.magnussen@t-online.de>
Subject: [PATCH] Add capability to set SW_TABLET_MODE on HP OmniBook Flip X 14
X-TOI-EXPURGATEID: 150726::1797586404-F4FF2967-82FA46F0/0/0 CLEAN NORMAL
X-TOI-MSGID: 22a4b046-9176-42e2-8adc-04b006fc5c73
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1797586404; i=holger.magnussen@t-online.de;
	bh=ZEHtg1ot3bkcgHbAaH/qPCES2zChdACzw9dpVHHSV0k=;
	h=Date:To:From:Subject;
	b=M1GKRnR135Lv9b6GVEF7lLfk7dbDxc2/h3e5Lo/IHPxmdjZG1S8eJitmltullDuJH
	 gez5sUjPBIvMTRhCJGm42Bnim/TgH2xTYAU1cWqSqtYQ+q8ksI9IslDS92K0GaA0hU
	 1BB9he7r2a+iqQZaTPtKZu9napeCDXee4sLhkdw/r6HKc9c0X6/w6tY6RA2Svz7Ik3
	 yEOY0qcWYeE/+F8peRKqHBopBKRAYI7NQfsBDAe5D3zfmnyuLuUQIsDpM4/bUcQWD3
	 UeQQQaWT3L7bJMTJH2GwbOo56TjGmtMdt7zaFb2K5lGcLxsz/z+prtywd3csKaPlfa
	 XAsbpYccKbTnQ==

This is a multi-part message in MIME format.
--------------35sJFTnrTZNhTzu1vRnxWoey
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi list,

Here is a patch for the drivers/platform/x86/hp/hp-wmi.c kernel module.

This is what this patch is about:

I bought a quite new HP OmniBook Flip X 14 2-in-1 convertible (came out 
in Summer 2026, board type is 0x8EA1), and I run Debian Testing (forky) 
on the machine, which works flawlessly out of the box with one exception.

The exception is that the desktop environment (in my case KDE) does not 
notice when the laptop is in TABLET_MODE (i.e. lid rotated more than 180 
degrees). Looking at the kernel modules in drivers/platform/x86, I 
realized that this has been implemented for some vendors/models, but for 
HP this functionality was still missing.

When rotating the lid, I noticed that the hp_wmi kernel module is 
sending messages like
   "hp_wmi: Unknown event_id - 36 - 0x4"
I found out that the lid position is coded in the event_data field and 
could therefore be used to trigger the SW_TABLET_MODE via libinput.

NB: In the original code, the capability SW_TABLET_MODE is set only if 
the laptop is capable of tablet mode (checked via 
dmi_get_system_info(DMI_CHASSIS_TYPE)). My patch will therefore only be 
relevant for laptops that can do tablet mode.

BR

-holger

--------------35sJFTnrTZNhTzu1vRnxWoey
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-PATCH-Add-capability-to-set-SW_TABLET_MODE-on-HP-Omn.patch"
Content-Disposition: attachment;
 filename*0="0001-PATCH-Add-capability-to-set-SW_TABLET_MODE-on-HP-Omn.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAwMTFkOTcxMDFhZGI4MjgxZGE1ZGQzNzVmNDNkZDNmYWU1ODdiMjg3IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBIb2xnZXIgTWFnbnVzc2VuIDxob2xnZXJAcmVpc2Vt
YW5uLm11c2NhdGUtbWFnbnVzc2VuLmRlPgpEYXRlOiBGcmksIDE4IERlYyAyMDI2IDA5OjUx
OjQyICswMTAwClN1YmplY3Q6IFtQQVRDSF0gW1BBVENIXSBBZGQgY2FwYWJpbGl0eSB0byBz
ZXQgU1dfVEFCTEVUX01PREUgb24gSFAgT21uaUJvb2sKIEZsaXAgWCAxNCAgSSBoYXZlIGEg
bmV3IChjYW1lIG91dCBpbiBTdW1tZXIgMjAyNikgSFAgT21uaUJvb2sgRmxpcCBYIDE0CiBs
YXB0b3AgKGJvYXJkICAweDhFQTEpLiBUaGUgZXhpc3Rpbmcga2VybmVsIG1vZHVsZSBpcyBu
b3QgYWJsZSB0byBub3RpZnkgS0RFCiB0aGF0IHRoZSBtb2RlICBjaGFuZ2VzIHRvL2Zyb20g
VEFCTEVUX01PREUgd2hlbiB0aGUgbGlkIGlzIG9wZW5lZCA+IDE4MAogZGVncmVlcy4gIEkg
bm90aWNlZCBrZXJuZWwgbWVzc2FnZXMgImhwX3dtaTogVW5rbm93biBldmVudF9pZCAtIDM2
IC0gMHg0IiBpbgogZG1lc2cuICBTb21lIGV4cGVyaW1lbnRzIHNob3dlZCB0aGF0IGV2ZW50
X2RhdGEgZm9yIGV2ZW50X2lkIDM2IGRlc2NyaWJlcyB0aGUKICBwb3NpdGlvbiBvZiB0aGUg
bGlkOiAgLSAweDAwOiBsaWQgb3BlbmVkIDM2MCBkZWdyZWVzICh0YWJsZXQpICAtIDB4MDE6
IGxpZCAKIG9wZW5lZCA+IDE4MCBkZWdyZWVzLCBkaXNwbGF5IHVwc2lkZSBkb3duICAtIDB4
MDI6IGxpZCBvcGVuZWQgPiAxODAgZGVncmVlcywKIGRpc3BsYXkgaW4gbm9ybWFsIG9yaWVu
dGF0aW9uICAtIDB4MDM6IGxpZCBvcGVuIDE4MCBkZWdyZWVzICAtIDB4MDQ6IGxpZCBvcGVu
CiBpbiBub3JtYWwgbGFwdG9wIG1vZGUgIC0gMHgwNTogZGlzcGxheSByb3RhdGVkIDkwIGRl
Z3JlZXMgbGVmdCBvciByaWdodCAgLQogMHgwODogbGlkIGNsb3NlZCAgVGhpcyBwYXRjaCBz
ZW5kcyBhIGlucHV0X3JlcG9ydF9zd2l0Y2goKSBmb3IgU1dfVEFCTEVUX01PREUKIHZpYSBs
aWJpbnB1dCAgYmFzZWQgb24gdGhlIHJlY2VpdmVkIGV2ZW50X2RhdGEsIHNvIHRoYXQgS0RF
IChhbmQgcHJvYmFibHkKIG90aGVycykga25vdyAgd2hlbiB0aGUgbGFwdG9wIGlzIGluIFRB
QkxFVF9NT0RFIGFuZCB3aGVuIG5vdC4gIE5COiB0aGlzCiBmdW5jdGlvbmFsaXR5IGlzIG9u
bHkgYWN0aXZlIGZvciBsYXB0b3BzIHRoYXQgcmVwb3J0IHZpYSAKIGRtaV9nZXRfc3lzdGVt
X2luZm8oRE1JX0NIQVNTSVNfVFlQRSkgdGhhdCB0aGV5IHN1cHBvcnQgVEFCTEVUX01PREUu
CgotLS0KIGRyaXZlcnMvcGxhdGZvcm0veDg2L2hwL2hwLXdtaS5jIHwgMjAgKysrKysrKysr
KysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCA0IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGxhdGZvcm0veDg2L2hwL2hwLXdtaS5j
IGIvZHJpdmVycy9wbGF0Zm9ybS94ODYvaHAvaHAtd21pLmMKaW5kZXggMDA2OWFmODY4MDBl
Li5mOWVjOWE2MGI1ZmQgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvcGxhdGZvcm0veDg2L2hwL2hw
LXdtaS5jCisrKyBiL2RyaXZlcnMvcGxhdGZvcm0veDg2L2hwL2hwLXdtaS5jCkBAIC00MTAs
NiArNDEwLDcgQEAgZW51bSBocF93bWlfZXZlbnRfaWRzIHsKIAlIUFdNSV9GTl9QX0hPVEtF
WQkJPSAweDFCLAogCUhQV01JX09NRU5fS0VZCQkJPSAweDFELAogCUhQV01JX1NNQVJUX0VY
UEVSSUVOQ0VfQVBQCT0gMHgyMSwKKwlIUFdNSV9MSURfQU5HTEUgCQk9IDB4MjQsCiB9Owog
CiAvKgpAQCAtMTczNSw2ICsxNzM2LDE5IEBAIHN0YXRpYyB2b2lkIGhwX3dtaV9ub3RpZnko
dW5pb24gYWNwaV9vYmplY3QgKm9iaiwgdm9pZCAqY29udGV4dCkKIAkJYnJlYWs7CiAJY2Fz
ZSBIUFdNSV9TTUFSVF9FWFBFUklFTkNFX0FQUDoKIAkJYnJlYWs7CisJY2FzZSBIUFdNSV9M
SURfQU5HTEU6CisJCS8vIGV2ZW50X2RhdGEgZGVzY3JpYmVzIGxpZCBhbmdsZTogMCAob3Bl
bmVkIDM2MCBkZWdyZWVzKSwKKwkJLy8gMSAob3BlbmVkID4gMTgwIGRlZ3JlZXMgYW5kIGRp
c3BsYXkgdXBzaWRlIGRvd24pLAorCQkvLyAyIChvcGVuZWQgPiAxODAgZGVncmVlcyBhbmQg
ZGlzcGxheSBpbiBub3JtYWwgb3JpZW50YXRpb24pLAorCQkvLyAzIChvcGVuIDE4MCBkZWdy
ZWVzKSwgNCAob3BlbiBpbiBub3JtYWwgbGFwdG9wIG1vZGUpLAorCQkvLyA1IChkaXNwbGF5
IHJvdGF0ZWQgOTAgZGVncmVlcyBsZWZ0IG9yIHJpZ2h0KSwgOCAoY2xvc2VkKQorCQlpZiAo
aHBfd21pX2lucHV0X2RldiAmJiB0ZXN0X2JpdChTV19UQUJMRVRfTU9ERSwgaHBfd21pX2lu
cHV0X2Rldi0+c3diaXQpICYmIGV2ZW50X2RhdGEgIT0gMHgwNSkgeworCQkJaW5wdXRfcmVw
b3J0X3N3aXRjaChocF93bWlfaW5wdXRfZGV2LCBTV19UQUJMRVRfTU9ERSwgZXZlbnRfZGF0
YSA8IDMgPyAxIDogMCk7CisJCQlpbnB1dF9zeW5jKGhwX3dtaV9pbnB1dF9kZXYpOworCQl9
CisJCWVsc2UKKwkJCXByX2luZm8oIlVua25vd24gZXZlbnRfaWQgLSAlZCAtIDB4JXhcbiIs
IGV2ZW50X2lkLCBldmVudF9kYXRhKTsKKwkJYnJlYWs7CiAJZGVmYXVsdDoKIAkJcHJfaW5m
bygiVW5rbm93biBldmVudF9pZCAtICVkIC0gMHgleFxuIiwgZXZlbnRfaWQsIGV2ZW50X2Rh
dGEpOwogCQlicmVhazsKQEAgLTE3NTQsMTkgKzE3NjgsMTcgQEAgc3RhdGljIGludCBfX2lu
aXQgaHBfd21pX2lucHV0X3NldHVwKHZvaWQpCiAJaHBfd21pX2lucHV0X2Rldi0+cGh5cyA9
ICJ3bWkvaW5wdXQwIjsKIAlocF93bWlfaW5wdXRfZGV2LT5pZC5idXN0eXBlID0gQlVTX0hP
U1Q7CiAKLQlfX3NldF9iaXQoRVZfU1csIGhwX3dtaV9pbnB1dF9kZXYtPmV2Yml0KTsKLQog
CS8qIERvY2sgKi8KIAl2YWwgPSBocF93bWlfZ2V0X2RvY2tfc3RhdGUoKTsKIAlpZiAoISh2
YWwgPCAwKSkgewotCQlfX3NldF9iaXQoU1dfRE9DSywgaHBfd21pX2lucHV0X2Rldi0+c3di
aXQpOworCSAgCWlucHV0X3NldF9jYXBhYmlsaXR5KGhwX3dtaV9pbnB1dF9kZXYsIEVWX1NX
LCBTV19ET0NLKTsKIAkJaW5wdXRfcmVwb3J0X3N3aXRjaChocF93bWlfaW5wdXRfZGV2LCBT
V19ET0NLLCB2YWwpOwogCX0KIAogCS8qIFRhYmxldCBtb2RlICovCiAJdmFsID0gaHBfd21p
X2dldF90YWJsZXRfbW9kZSgpOwogCWlmICghKHZhbCA8IDApKSB7Ci0JCV9fc2V0X2JpdChT
V19UQUJMRVRfTU9ERSwgaHBfd21pX2lucHV0X2Rldi0+c3diaXQpOworCSAgCWlucHV0X3Nl
dF9jYXBhYmlsaXR5KGhwX3dtaV9pbnB1dF9kZXYsIEVWX1NXLCBTV19UQUJMRVRfTU9ERSk7
CiAJCWlucHV0X3JlcG9ydF9zd2l0Y2goaHBfd21pX2lucHV0X2RldiwgU1dfVEFCTEVUX01P
REUsIHZhbCk7CiAJfQogCi0tIAoyLjUzLjAKCg==

--------------35sJFTnrTZNhTzu1vRnxWoey--
