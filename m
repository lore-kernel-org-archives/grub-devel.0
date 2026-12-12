Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A94606A31A
	for <grub-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=tW3lk2+C;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=caqh4gg6fvh4xo7pr42vne43n4.protonmail2 header.b=o6iw04+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:MIME-Version:Subject:To:Date:in-reply-to:references
	; bh=CBB74hp+f7+H4o/03KUpDD4H+tP/S1hbNeJqkmymKdw=; b=tW3lk2+CtypgKegDjnHDuuLP
	qcf1yu3texsCANBkeSIvDZ+eB4uY5ZsQh6kTGPxr2rNZIqI+9bWNogjX7lRkZtcFbzr7zt9/jhRZy
	hpHYPZIERIsJi0xZDixMP3CMFLEqSNUJQDGIXqWJkbJcXUVXW6ROGn9r/g1MbM7D5OkksF4Y8qKkD
	yY3z9lVT1X7NVW+SQaNeqdxul6XbNNDqEBZUZ1XQunle4hm8plOTZbZiLhp1LJBh0vRad9uN9UaeG
	6R/NZQWhwFF9max+J1ICG3XCxpmxCqITDPF2Nsm5FetCyqfOA/iq1m0owJWsf8vvrwhYNJooj2Y/O
	2723AyWSIQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xcNYs-0004BA-Bw; Sat, 12 Dec 2026 08:54:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uugzozefng@proton.me>)
 id 1xcMQ9-0007Hw-FV
 for grub-devel@gnu.org; Sat, 12 Dec 2026 07:41:49 -0500
Received: from mail-06.mail-europe.com ([85.9.210.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uugzozefng@proton.me>)
 id 1xcMQ6-0001l8-5X
 for grub-devel@gnu.org; Sat, 12 Dec 2026 07:41:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=caqh4gg6fvh4xo7pr42vne43n4.protonmail2; t=1797079293;
 x=1797338493; bh=9FNsVqr7lFhdw/YdiiPtGI+xjlvhiqf/Xyj3uAQGRnk=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=o6iw04+izAYBYIzruOQ0Oruh7Mc/skGPvqk8tEMtzNduEsm7qi125Dg5DFBnGEhrS
 GwYgMavV1JiflcI2tHuxcHx0j+fjsxWxcorWPYLsDwscpJibmdKLcsCWbXJeS/W/8Q
 ClxYD8rloGjVV52fAjOGSQWsXWrtiqx51OFBccjU46Lykliq9e6p0RUSCvFDcYXy19
 1Fds9QGbP5GPQFUTBfkZArS18DogIAlrpAd6hbQcgBS6tDmCOrdeFmDIEe33regwgk
 6gdKjL6i8qIRT9k8ObuAPBqy+rkB08OmRLJ536bd5kr+1Lu4KYyNkDPA8aWOM+qMFC
 wU6Q4bujebHOw==
Date: Sat, 12 Dec 2026 04:31:06 +0000
To: grub-devel@gnu.org
Subject: [RFC PATCH] loader/multiboot_elfxx: reject p_filesz > p_memsz and
 wrapping segment end
Message-ID: <179704986062.2642324.8451939378434902331@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 833ad073fb9d9c46310a337dd2ac906b306d2ef6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=85.9.210.45; envelope-from=uugzozefng@proton.me;
 helo=mail-06.mail-europe.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DATE_IN_PAST_06_12=1.543,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 08:54:48 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: faycalbaklouti via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: faycalbaklouti <uugzozefng@proton.me>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gZ3J1Yl9tdWx0aWJvb3RfbG9hZF9lbGYoKSwgc2VnbWVudCBidWZmZXIgc2l6aW5nIGRlcml2
ZXMgZnJvbQpwX3BhZGRyICsgcF9tZW1zeiB3aXRob3V0IHZlcmlmeWluZyB0aGF0IHBfZmlsZXN6
IDw9IHBfbWVtc3ogb3IgdGhhdApwX3BhZGRyICsgcF9tZW1zeiBkb2VzIG5vdCB3cmFwIGluIDMy
LWJpdCBFTEYgaGVhZGVycy4gQSBtYWxmb3JtZWQKTXVsdGlib290IEVMRiBzZWdtZW50IHdpdGgg
cF9maWxlc3ogPiBwX21lbXN6IChvciBhIHdyYXBwaW5nIHNlZ21lbnQKZW5kKSBvdmVyZmxvd3Mg
dGhlIGFsbG9jYXRlZCBzZWdtZW50IGJ1ZmZlciB3aGVuIGdydWJfZmlsZV9yZWFkKCkgcmVhZHMK
cF9maWxlc3ogYnl0ZXMuCgpSZWplY3Qgc2VnbWVudHMgd2hlcmUgcF9maWxlc3ogPiBwX21lbXN6
IG9yIHBfcGFkZHIgKyBwX21lbXN6IHdyYXBzCmJlZm9yZSBhbGxvY2F0aW9uLgoKLS0tClNlbnQg
YXMgYW4gYW5vbnltb3VzIFJGQyB3aXRob3V0IGEgU2lnbmVkLW9mZi1ieSBsaW5lICh0aGlzIGFj
Y291bnQKY29udHJpYnV0ZXMgYW5vbnltb3VzbHk7IGEgbWFpbnRhaW5lciBpcyB3ZWxjb21lIHRv
IGFkb3B0IGFuZCBzaWduIG9mZgpvbiB0aGUgY2hhbmdlIHVuZGVyIHRoZWlyIG93biBuYW1lKS4g
UHJlcGFyZWQgd2l0aCBBSSBhc3Npc3RhbmNlLgpWZXJpZmllZCBhZ2FpbnN0IEdOVSBHUlVCIG1h
c3RlciAoYjA3Y2MzNykgd2l0aCBBU2FuL1VCU2FuIGZpeHR1cmVzCihib3RoIHBfZmlsZXN6ID4g
cF9tZW1zeiBhbmQgMzItYml0IHdyYXAtYXJvdW5kIGNhc2VzKSBhbmQgdGVzdGVkCmFnYWluc3Qg
YSByZWFsIFhlbiBtdWx0aWJvb3QyIEVMRiAoeGVuLmd6KSBwbHVzIC5ic3Mga2VybmVscy4KCi0t
LSBhL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290X2VsZnh4LmMKKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9tdWx0aWJvb3RfZWxmeHguYwpAQCAtMTE0LDYgKzExNCwxMSBAQCBDT05DQVQoZ3J1Yl9t
dWx0aWJvb3RfbG9hZF9lbGYsIFhYKSAobWJpX2xvYWRfZGF0YV90ICptbGQpCiAgIGZvciAoaSA9
IDA7IGkgPCBwaG51bTsgaSsrKQogICAgIGlmIChwaGRyKGkpLT5wX3R5cGUgPT0gUFRfTE9BRCkK
ICAgICAgIHsKKwkvKiBTZWdtZW50IGRhdGEgbXVzdCBmaXQgaW4gdGhlIHNlZ21lbnQgYW5kIHRo
ZSBzZWdtZW50IG11c3Qgbm90IHdyYXAuICovCisJaWYgKHBoZHIoaSktPnBfZmlsZXN6ID4gcGhk
cihpKS0+cF9tZW1zegorCSAgICB8fCBwaGRyKGkpLT5wX3BhZGRyICsgcGhkcihpKS0+cF9tZW1z
eiA8IHBoZHIoaSktPnBfcGFkZHIpCisJICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X09TLCAiaW52YWxpZCBFTEYgc2VnbWVudCBzaXplIik7CisKIAltbGQtPmxpbmtfYmFzZV9hZGRy
ID0gZ3J1Yl9taW4gKG1sZC0+bGlua19iYXNlX2FkZHIsIHBoZHIoaSktPnBfcGFkZHIpOwogCWhp
Z2hlc3RfbG9hZCA9IGdydWJfbWF4IChoaWdoZXN0X2xvYWQsIHBoZHIoaSktPnBfcGFkZHIgKyBw
aGRyKGkpLT5wX21lbXN6KTsKICAgICAgIH0KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
