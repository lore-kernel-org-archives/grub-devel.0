Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623C1606A31D
	for <grub-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fPD+kKhB;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=e54Wk93t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:Subject:To:MIME-Version:Date:in-reply-to:references
	; bh=JFMCJtZ1+8QhZL8hd/fD+1lEbISlXg3Y0KfNWiCIUEU=; b=fPD+kKhBk9m7Rhz1mE8Acnn2
	hYwVvKcKAczlkTrAbAkiAI6htmtYKBKhblQdksJHoL9JuqjISD2xHzn/9/2Hm/jy8bRGUeV8r0DKR
	T3IhBPECXZDyzhgAyt+fEInuTS6TK1ailDPOUHf2crI9VzZ59BWIju4Y6i57cY5PYZyX8gel8k59I
	EM6DdH2FkoHx+K9pWsVL9VICAw2vGyGmpldcITDx2MJEZPaBmqqHPC0QFd3B6IlZRJCexmIfLTE49
	KJ//nUYN76XWo0px2xuI+f1HJVsjlPMTfc2yKTQlL6svMk65TeX2J4i1Rge6xn8lwwXD0Nv4gf83i
	B/2w8RmD5g==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xeB3v-0000eV-1Z; Thu, 17 Dec 2026 07:58:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nanotonne@free.fr>) id 1xe7d6-0007SV-Ax
 for grub-devel@gnu.org; Thu, 17 Dec 2026 04:18:28 -0500
Received: from smtp1-g21.free.fr ([212.27.42.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nanotonne@free.fr>) id 1xe7d4-0004jX-A7
 for grub-devel@gnu.org; Thu, 17 Dec 2026 04:18:28 -0500
Received: from [IPV6:2a01:e0a:923:f690:7f04:2e52:6035:9195] (unknown
 [IPv6:2a01:e0a:923:f690:7f04:2e52:6035:9195])
 (Authenticated sender: nanotonne@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 45915B00583
 for <grub-devel@gnu.org>; Thu, 17 Dec 2026 10:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797499102;
 bh=heMIOpHCPUrRFQ+M+q0sKL2IdXfYMxLwVRj+bSV6iWo=;
 h=Date:To:Subject:From:From;
 b=e54Wk93t54GYKKTkRjRxhK50YQJKLtFZhfZp9uC3FVUbWedvBd0ghGP6OPzWV71Qf
 eQ9gDcAhn2F+yMWjRNrknm10CzgasjyVlE3bQDTIw7OcW4knmErB6tWBTAJYIzhtZs
 2WpfdSsU1wocbY/MHjTWmRsscvdxUz/LROtllWXN1Z7Y0AKMKA5s/WGVBsB9X1Amxc
 fyeRuIBGEghQoY64dK/qzdlQ7IYouK3IMLlFEs9P0VNz93oeYC0LQjrTfIuDweQIRm
 cV80kGeN3/rDzuAcGhjUMAWYU04AcUwnoe3wBxuiMdnnZCz4TzJd+rd1nJ8Qgcx0gU
 XSAmsNlw09+9Q==
Message-ID: <cd7a3980-7fc3-4eaa-8c51-14ac3c1f4a35@free.fr>
Date: Thu, 17 Dec 2026 10:18:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Subject: RFC: GRUB 2.14 image reader improvements and additional formats
Content-Language: en-US
Received-SPF: pass client-ip=212.27.42.1; envelope-from=nanotonne@free.fr;
 helo=smtp1-g21.free.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 07:58:19 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: nanotonne via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: nanotonne <nanotonne@free.fr>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gR1JVQiBkZXZlbG9wZXJzLAoKSSBhbSB3b3JraW5nIG9uIGltcHJvdmVtZW50cyB0byBH
UlVCJ3MgaW1hZ2UgcmVhZGVycyB1bmRlciB0aGUgbmFtZSAKbmFub3Rvbm5lLCB3aXRoIGFzc2lz
dGFuY2UgZnJvbSBDaGF0R1BULiBJIHdvdWxkIGxpa2UgdG8gZGlzY3VzcyAKY29udHJpYnV0aW5n
IHRoZSB0ZXN0ZWQgcGFydHMgdXBzdHJlYW0uCgpUaGUgd29yayBjb3ZlcnMgSlBFRyAoc2VwYXJh
dGUgUjQxIHJlYWRlciksIFBORywgQk1QLCBzdGF0aWMgV2ViUCwgU1ZHLCAKR0lGIChmaXJzdCBm
cmFtZSksIElDTyBhbmQgVEdBLiBUaGUgY3VycmVudCByZXZpZXcgY2FuZGlkYXRlIGlzIGJhc2Vk
IG9uIAp0aGUgR1JVQiAyLjE0IHJlbGVhc2UuIFR3byBpbmRlcGVuZGVudCBmdWxsIGJ1aWxkcyBv
ZiB0aGUgaW50ZWdyYXRlZCBhbmQgCnBhdGNoZWQgcmVsZWFzZSB0cmVlcyBwcm9kdWNlZCAzMDAg
aTM4Ni1wYyBhbmQgMjk5IHg4Nl82NC1lZmkgbW9kdWxlcywgCndpdGggaWRlbnRpY2FsIG1vZHVs
ZSBoYXNoZXMgYmV0d2VlbiB0aGUgYnVpbGRzLiBUaGUgbGF0ZXN0IFRHQSBydW5zIGluIApRRU1V
IG9uIFNlYUJJT1MgYW5kIE9WTUYgcGFzc2VkIDQ0OCBjaGVja3MsIGluY2x1ZGluZyBzdWNjZXNz
ZnVsIApkZWNvZGluZyBhbmQgcmVqZWN0aW9uIG9mIGluY29tcGxldGUgaGVhZGVycy4gRWFybGll
ciBpbmRpdmlkdWFsIApxdWFsaWZpY2F0aW9uIHJ1bnMgYW5kIGdyYXBoaWNhbCBjb21wYXJpc29u
cyBhcmUgZG9jdW1lbnRlZCBzZXBhcmF0ZWx5LiAKUGh5c2ljYWwgaGFyZHdhcmUgYW5kIGN1cnJl
bnQgbWFzdGVyIGhhdmUgbm90IHlldCBiZWVuIHZhbGlkYXRlZC4KCkEgcmV2aWV3IHBhY2thZ2Ug
Y29udGFpbnMgdW5pZmllZCBkaWZmcywgcmVwcm9kdWNpYmxlIGJ1aWxkIGluc3RydWN0aW9ucyAK
YW5kIHRlc3QgZXZpZGVuY2UuIEkgd291bGQgcHJlZmVyIHRvIHN1Ym1pdCBzbWFsbCwgZm9jdXNl
ZCBzZXJpZXMgaW4gdGhlIApvcmRlciB0aGF0IGlzIG1vc3QgdXNlZnVsIHRvIHRoZSBtYWludGFp
bmVycywgYWZ0ZXIgY2hlY2tpbmcgdGhlbSAKYWdhaW5zdCBjdXJyZW50IG1hc3Rlci4gSSB3b3Vs
ZCBhcHByZWNpYXRlIHlvdXIgYWR2aWNlIG9uIHdoaWNoIHJlYWRlcnMgCnRvIHByaW9yaXRpemUg
YW5kIHRoZSBhcHBsaWNhYmxlIGNvbnRyaWJ1dGlvbiBhbmQgY29weXJpZ2h0IHJlcXVpcmVtZW50
cy4KCkJlc3QgcmVnYXJkcywKbmFub3Rvbm5lCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
