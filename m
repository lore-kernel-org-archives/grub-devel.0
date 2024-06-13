Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6088FC27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 08:38:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHfxy-0007Rl-Al; Thu, 13 Jun 2024 04:37:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHfxw-0007P7-Ir
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:37:52 -0400
Received: from relay2.mymailcheap.com ([151.80.165.199])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHfxu-0005Jd-L3
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:37:52 -0400
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay2.mymailcheap.com (Postfix) with ESMTPS id ECE7F3E8B9;
 Thu, 13 Jun 2024 10:37:48 +0200 (CEST)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id 93CF340084;
 Thu, 13 Jun 2024 08:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1718267868; bh=3nMDY/5zggwpkaE2O/T3+WlUP5NMPq3Lr53cXBX3mLg=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=A/FCH3ZYtI58xcFdwftef48fchRUUx2fcNOAOEJm4ImPTNKVf9x8uPoI7+3F5cKji
 nE6jAZaorFHP23rzdVqpgJ5EA+sqLX4HzzEgFoipWTRE5vJBWQaZs2r+PTHmsCHN4r
 22gWG1zPcvpNxThnyi7TL+FfziLtUOaiRN4hs67g=
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 2616F41517;
 Thu, 13 Jun 2024 08:37:43 +0000 (UTC)
MIME-Version: 1.0
Date: Thu, 13 Jun 2024 16:37:42 +0800
From: jeffbai@aosc.io
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH] util/grub-mkrescue: use capitalised paths for removable
 EFI images
In-Reply-To: <28642315589941591668@scdbackup.webframe.org>
References: <58ab6ea0482798fe0dab79ed28685764@aosc.io>
 <28642315589941591668@scdbackup.webframe.org>
Message-ID: <e1788c7dd1a99433dddcf3b430586a7f@aosc.io>
X-Sender: jeffbai@aosc.io
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Queue-Id: 93CF340084
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-1.88 / 10.00]; BAYES_HAM(-1.78)[93.68%];
 MIME_GOOD(-0.10)[text/plain]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCVD_TLS_ALL(0.00)[];
 FROM_NO_DN(0.00)[];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 MIME_TRACE(0.00)[0:+]; MID_RHS_MATCH_FROM(0.00)[];
 RCPT_COUNT_TWO(0.00)[2]; TO_DN_ALL(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[gmx.net]; MISSING_XM_UA(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FREEMAIL_CC(0.00)[gmx.net]; RCVD_COUNT_ONE(0.00)[1]
Received-SPF: pass client-ip=151.80.165.199; envelope-from=jeffbai@aosc.io;
 helo=relay2.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgVGhvbWFzLAoK5ZyoIDIwMjQtMDYtMTMgMTY6MzDvvIxUaG9tYXMgU2NobWl0dCB2aWEgR3J1
Yi1kZXZlbCDlhpnpgZPvvJoKPiBIaSwKPiAKPiBNaW5nY29uZyBCYWkgd3JvdGU6Cj4+IFRoYW5r
cyBmb3IgeW91ciByZXZpZXcuIEkgd2lsbCBub3cgc3VibWl0IHYyLgo+IAo+IFdlbGwsIGl0J3Mg
bm90IGFjdHVhbGx5IGEgcmV2aWV3IGJ1dCByYXRoZXIgcG9pbnRpbmcgb3V0IGEgcHJvYmxlbSAK
PiB3aGljaAo+IHdvdWxkIHByb2JhYmx5IGNhdXNlIGEgZmFpbHVyZSBvZiB0aGUgeG9ycmlzbyBy
dW4sIHdoZW4gdGhlIG9wdGlvbgo+ICAgLWhmcy1ibGVzcy1ieSBpIC9TeXN0ZW0vTGlicmFyeS9D
b3JlU2VydmljZXMvYm9vdC5lZmkKPiBkb2VzIG5vdCBmaW5kICJib290LmVmaSIgYmVjYXVzZSBp
dCB3b3VsZCBub3cgYmUgbmFtZWQgIkJPT1QuRUZJIi4KPiBJJ2QgZXhwZWN0IHRoaXMgbWVzc2Fn
ZSBhbmQgbm8gcmVzdWx0aW5nIElTTyBpbWFnZToKPiAgIHhvcnJpc28gOiBGQUlMVVJFIDogQ2Fu
bm90IGZpbmQgcGF0aCAKPiAnL1N5c3RlbS9MaWJyYXJ5L0NvcmVTZXJ2aWNlcy9ib290LmVmaScg
aW4gbG9hZGVkIElTTyBpbWFnZQo+IAoKWWVzLCBnb29kIGNhdGNoLiBJIGhhdmUgcmVtb3ZlZCB0
aGlzIGNoYW5nZSBpbiB2Mi4KCj4gSSdtIG9ubHkgcXVhbGlmaWVkIGZvciBqdWRnaW5nIHRoZSB4
b3JyaXNvIGFzcGVjdCBvZiBncnViLW1rcmVzY3VlLgo+IFRoZSBFRkkgYXNwZWN0IGlzIG1vc3Rs
eSBvdXQgb2YgbXkgc2NvcGUuIFNvIGkgY2FuJ3QgYWRkIGEgCj4gIlJldmlld2VkLWJ5OiIuCgpO
byB3b3JyaWVzLCBpdCdzIGFwcHJlY2lhdGVkIG5vbmV0aGVsZXNzLgoKPiAKPiBUd28gbW9yZSB0
aG91Z2h0cyB3aGljaCBjYW1lIHRvIG1lIHNpbmNlIG1vbmRheToKPiAKPiAtIFdoaWNoIG9mIHRo
ZSBwbGF0Zm9ybXMgZGlkIHlvdSBhY3R1YWxseSB0ZXN0ID8KPiAgIChJIHdvdWxkIGJlIGFzdG9u
aXNoZWQgaWYgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0kzODZfRUZJIGFuZAo+ICAgR1JVQl9JTlNU
QUxMX1BMQVRGT1JNX1g4Nl82NF9FRkkgd2VyZSBhbW9uZyB0aGVtLCBiZWNhdXNlIGVsc2UgCj4g
eG9ycmlzbwo+ICAgc2hvdWxkIGhhdmUgdGhyb3duIGFib3ZlIGVycm9yLikKPiAKCkkgd2FzIHRl
c3RpbmcgZm9yIGxvb25nYXJjaDY0LWVmaS4gQXMgbm90ZWQgaW4gdGhlIGNvbW1pdCBtZXNzYWdl
LCBJIApmb3VuZCB0aGF0IExvb25nc29uJ3MgZmlybXdhcmUgaW5jYXBhYmxlIG9mIGhhbmRsaW5n
IG5vbi11cHBlci1jYXNlIEVGSSAKYm9vdCBwYXRocyAod2hpY2ggZ3J1Yi1pbnN0YWxsIGhhcHBl
bnMgdG8gZXZhZGUsIGFzIGl0IGNyZWF0ZXMgCnVwcGVyLWNhc2UgcGF0aHMgYW5kIGZpbGVuYW1l
cyBpbiB0aGUgZmlyc3QgcGxhY2UpLgoKQW5kIHllcywgd2l0aCB0aGUgYm9vdC5lZmkgY2hhbmdl
IHJlbW92ZWQsIHRoZXJlIHNob3VsZG4ndCBiZSBhbnkgbW9yZSAKZXJyb3IgLSByaWdodD8KCj4g
LSBUaGUgbmV3IG5hbWUgIkJPT1R4NjQuRUZJIiBpc24ndCBhY3R1YWxseSBhbGwgdXBwZXJjYXNl
Lgo+ICAgSSBhbSBhd2FyZSB0aGF0IHRoZSBzcGVjcyBpbmRlZWQgbWVudGlvbiB0aGUgbmFtZSB0
aGF0IHdheSBpbiBVRUZJIAo+IDIuOAo+ICAgdGFibGUgMTUuIEJ1dCB0aGF0IHRhYmxlIGlzIG9i
dmlvdXNseSBidWdneSBieSBjYWxsaW5nIGluIGNvbHVtbiAxCj4gICBhbGwgdGhyZWUgUklTQy1W
IGFyY2hpdGVjdHVyZXMgIjMyLWJpdCIuCj4gICBTbyB0aGUgbG93ZXJjYXNlICJ4IiBpbiAiQk9P
VHg2NC5FRkkiIG1pZ2h0IGJlIGFuIG9sZCB0eXBvIGluIHRoZSAKPiBzcGVjcy4KPiAgIChJdCdz
IGFscmVhZHkgcHJlc2VudCBpbiBVRUZJIDIuNCB0YWJsZSAxMi4pCj4gCgpJbmRlZWQsIGJ1dCBJ
J20gbm8gb25lIHRvIGFyZ3VlIHdpdGggdGhlIHNwZWNpZmljYXRpb25zLiBJIHdvdWxkIGJlIApo
YXBweSB0byBoZWFyIHdoYXQgb3RoZXJzIGhhdmUgdG8gc2F5IGFib3V0IHRoaXMgLSBzaG91bGQg
d2Ugc3RpY2sgd2l0aCAKQk9PVFg2NC5FRkkgb3IgdXNlIEJPT1R4NjQuRUZJIGFzIG9yZGVyZWQu
Cgo+IAo+IEhhdmUgYSBuaWNlIGRheSA6KQo+IAo+IFRob21hcwo+IAo+IAo+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
