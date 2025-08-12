Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEEAECA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 11:31:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulnD8-0004hg-Nj; Tue, 12 Aug 2025 07:30:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnD6-0004h0-14
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:30:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnD1-0004mp-Kt
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:30:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36626 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1921000AblHLLaY (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Aug 2025 13:30:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Aug 2025 13:30:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
Message-ID: <20250812113021.2n5mhftglikwqf5j@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
 <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
 <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMTA6MzA6NTVBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoYW5rIHlvdSBEYW5pZWwuCj4KPiA+IE9uIDExIEF1ZyAyMDI1LCBhdCA5
OjI04oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPiBP
biBUdWUsIEp1bCAyOSwgMjAyNSBhdCAwODoyMTo0NlBNICswNTMwLCBTdWRoYWthciBLdXBwdXNh
bXkgd3JvdGU6CgpbLi4uXQoKPiA+PiArICBpZiAoaXNfY2VydF9yZW1vdmVkX2Zyb21fZGIgKGNl
cnQpID09IGZhbHNlKQo+ID4+ICsgICAgZXJyID0gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfRU9GLAo+
ID4+ICsgICAgICAgICAgICAgICAgICAgICAgIm5vdCBmb3VuZCBjZXJ0aWZpY2F0ZSB3aXRoIENO
OiVzIGluIHRoZSBkYiBsaXN0IiwgY2VydC0+c3ViamVjdCk7Cj4gPgo+ID4gRmlyc3Qgb2YgYWxs
LCBJIGFtIG5vdCBjb252aW5jZWQgdGhlIGNlcnQgc2hvdWxkIGJlIHJlbW92ZWQgYXV0b21hdGlj
YWxseQo+ID4gZnJvbSB0aGUgZGIuIEkgdGhpbmsgaXQgd291bGQgYmUgYmV0dGVyIGlmIGl0IGlz
IGRvY3VtZW50ZWQgaXQgc2hvdWxkIGJlCj4gPiBkb25lIG1hbnVhbGx5LiBIb3dldmVyLCBpZiB5
b3UgY29udmluY2UgbWUgaXQgc2hvdWxkIGJlIGRvbmUgYXV0b21hdGljYWxseQo+ID4gaGVyZSB0
aGVuIGxhY2sgb2YgY2VydCBpbiB0aGUgZGIgc2hvdWxkIG5vdCB0cmlnZ2VyIGFuIGVycm9yLi4u
Cj4KPiBJdCBpcyBub3QgYXV0b21hdGljYWxseSByZW1vdmluZyB0aGUgY2VydCBmcm9tIHRoZSBk
YiBidXQgZG9lcyBpdCBtYW51YWxseQo+IHdoZW4gdXNlciB0cnkgdG8gcmVtb3ZlIGRpc3RydXN0
ZWQgY2VydCB2aWEgYXBwZW5kX3JtX2RieF9jZXJ0IGNvbW1hbmQuCgpTbywgSSBtZWFuIGl0IHNo
b3VsZCBub3QgaGFwcGVuIHRoZW4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
