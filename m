Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B221CC4706C
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 11:22:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPhWO-0007Ey-OU; Tue, 16 Jan 2024 06:22:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1rPhWM-0007En-C2
 for grub-devel@gnu.org; Tue, 16 Jan 2024 06:22:18 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1rPhWK-0004Xu-LA
 for grub-devel@gnu.org; Tue, 16 Jan 2024 06:22:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=einval.com; 
 s=default;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
 Subject:Cc:To:From:Date:From:Reply-To:Subject:Content-Transfer-Encoding:
 Content-ID:Content-Description:X-Debbugs-Cc;
 bh=oaRkjMVgX+rrAaOMAe/GPPI2XBjvhN3mcL/msBqa38M=; b=3Cu8bDBvI6QNO7nZi+KF7hEBmt
 LD8lV/N3DOx0jURyl60nThRYHnt6XUQVL9VMhoPUzRl6hMV5N87EeJ2M0cJtKWvS4G9n54cB6OMcx
 RiF/mzD46ylppOrVy+IuahYgrwsKtceA3xsDxujhKUGOMfVOprU8gdPPXJl2oAZ0eZ6zZh4Y1K0Jw
 0OJQeNAZemIXRpivABw4ZULMH6eXKeBpv9a6yrodZajZMiDtq34MOE11TQ+OL1Qz9sjSkHWSFBaKU
 NnO4bitT52Ci3k1/R70X9XIzKjma+DdB65fU8n19vofpRtra+lOBtmkacaRmmV1gMqE4DTSUS38Sg
 dWpaPRkw==;
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.92)
 (envelope-from <steve@einval.com>)
 id 1rPhWE-00084I-9q; Tue, 16 Jan 2024 11:22:10 +0000
Received: from steve by tack.einval.org with local (Exim 4.94.2)
 (envelope-from <steve@einval.com>)
 id 1rPhVw-007H7q-Ug; Tue, 16 Jan 2024 11:21:52 +0000
Date: Tue, 16 Jan 2024 11:21:52 +0000
From: Steve McIntyre <steve@einval.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xinhui Yang <cyan@cyano.uk>
Subject: Re: Strange failure during de_CH.po generation with make -j
Message-ID: <20240116112152.GP2838317@tack.einval.com>
References: <20240114075841.1585658-1-cyan@cyano.uk>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240114075841.1585658-1-cyan@cyano.uk>
X-attached: unknown
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=93.93.131.118; envelope-from=steve@einval.com;
 helo=cheddar.halon.org.uk
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkhCgpPbiBTdW4sIEphbiAxNCwgMjAyNCBhdCAwMzo1ODo0MlBNICswODAwLCBYaW5odWkgWWFu
ZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPgo+UmVjZW50bHkgd2Ugb2JzZXJ2ZWQgYSBzdHJhbmdl
IGZhaWx1cmUgd2hpbGUgcGFja2FnaW5nIEdSVUIgMi4xMiBmb3IKPm91ciBkaXN0cm8uIFRoZSB0
cmFuc2xhdGlvbiBmaWxlIGdlbmVyYXRpb24gcHJvY2VzcyBtaWdodCBmYWlsIGlmCj5wYXJhbGxl
bGlzbSB3YXMgZW5hYmxlZCAoZS5nLiBgbWFrZSAtaicsIG9yIHdpdGggYC1qMTYnIGFuZCBsYXJn
ZXIKPm51bWJlcnMpLgo+Cj5XZSBmb3VuZCB0aGF0IHRoZSBidWlsZCBhbHdheXMgZmFpbGVkIHdo
aWxzdCBnZW5lcmF0aW5nIGRlX0NICj50cmFuc2xhdGlvbiBkYXRhIGZyb20gZGUucG8sIGNvbXBs
YWluaW5nIGFib3V0IHN5bnRheCBlcnJvcnMgb3IgYQo+cHJlbWF0dXJlIEVPRiB3aGlsc3QgcHJv
Y2Vzc2luZyB0aGUgc3RyaW5ncy4gVGhlIGV4YWN0IGxpbmUgbnVtYmVycwo+bXNnZmlsdGVyIGNv
bXBsYWluZWQgYWJvdXQgd2VyZSByYW5kb20uIElmIHdlIHJlbW92ZSBkZV9DSCBmcm9tCj5saW5n
dWFzLnNoLCB0aGUgYnVpbGQgcGFzc2VzIGV2ZXJ5IHRpbWUsIGV2ZW4gd2l0aCBwYXJhbGxlbGlz
bQo+ZW5hYmxlZCAtIG9mIGNvdXJzZSwgd2l0aCBwYXJhbGxlbGlzbSBkaXNhYmxlZCwgd2UgZGlk
IG5vdCBvYnNlcnZlCj50aGlzIGlzc3VlLgo+Cj5UaGlzIGlzc3VlIGhhcyBiZWVuIHJlcHJvZHVj
ZWQgb246Cj4KPi0gQU9TQyBPUywgdGhlIGFmb3JlbWVudGlvbmVkIGRpc3RybyB0aGF0IEkgd29y
ayBvbi4KPi0gRGViaWFuIEJvb2t3b3JtLgo+Cj5JIHByb3Bvc2UgdGhlIGZvbGxvd2luZyBzb2x1
dGlvbnM6Cj4KPi0gVGVsbCB0aGUgZGlzdHJvIG1haW50YWluZXJzIG5vdCB0byB1c2UgLWouCj4t
IFBhdGNoIHBvL2dldHRleHQtcGF0Y2hlcyB0byBhZGQgYSAuTk9UUEFSQUxMRUwgZGlyZWN0aXZl
IGluIE1ha2VmaWxlLmluLmluLgo+Cj5XZSBoYXZlIG9wdGVkIHRvIHRlbXBvcmFyaWx5IGRpc2Fi
bGUgcGFyYWxsZWxpc20gaW4gcG8vTWFrZWZpbGUsIHNpbmNlIHdlCj5jb3VsZCBub3QgZmluZCB0
aGUgY3VscHJpdCB0byB0aGlzIGlzc3VlLgoKSSd2ZSBzZWVuIHRoaXMgYmVmb3JlIHdoZW4gaGFj
a2luZyBvbiB0aGUgRGViaWFuIHBhY2thZ2luZyB0b28uIElJUkMKaXQncyBiZWNhdXNlIHRoZSBw
byBidWlsZCBkb2VzIG5vdCB1c2Ugc2VwYXJhdGVkLW91dCBidWlsZCBkaXJzIGxpa2UKdGhlIGJp
bmFyeSBidWlsZHMsIGFuZCB0aGF0IHdvdWxkIHRoZSByaWdodCB3YXkgdG8gZml4IHRoaXMuCgot
LSAKU3RldmUgTWNJbnR5cmUsIENhbWJyaWRnZSwgVUsuICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBzdGV2ZUBlaW52YWwuY29tCiJUaGUgcHJvYmxlbSB3aXRoIGRlZmVuZGluZyB0aGUg
cHVyaXR5IG9mIHRoZSBFbmdsaXNoIGxhbmd1YWdlIGlzIHRoYXQKIEVuZ2xpc2ggaXMgYWJvdXQg
YXMgcHVyZSBhcyBhIGNyaWJob3VzZSB3aG9yZS4gV2UgZG9uJ3QganVzdCBib3Jyb3cgd29yZHM7
IG9uCiBvY2Nhc2lvbiwgRW5nbGlzaCBoYXMgcHVyc3VlZCBvdGhlciBsYW5ndWFnZXMgZG93biBh
bGxleXdheXMgdG8gYmVhdCB0aGVtCiB1bmNvbnNjaW91cyBhbmQgcmlmbGUgdGhlaXIgcG9ja2V0
cyBmb3IgbmV3IHZvY2FidWxhcnkuIiAgLS0gSmFtZXMgRC4gTmljb2xsCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
