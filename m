Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7981ECAC5B1
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 15:20:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1nlI-0003dV-GB; Thu, 25 Sep 2025 11:20:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1nl2-0003aR-JB
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:19:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1nkx-0000Oj-2f
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:19:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39396 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843067AblIYPTe (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Sep 2025 17:19:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Sep 2025 17:19:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v12 17/22] appended signatures: Read default db keys from
 the ELF Note
Message-ID: <20250925151933.gtkj5f4wuyf4i3gv@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-18-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922092814.39630-18-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMDI6NTc6NThQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IElmIHNlY3VyZSBib290IGlzIGVuYWJsZWQgd2l0aCBkeW5hbWljIGtleSBt
YW5hZ2VtZW50IG1vZGUgYW5kIHRoZQo+IHVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhl
biByZWFkIHRoZSBzdGF0aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKPiBrZXlzIGZyb20gdGhlIEdS
VUIgRUxGIE5vdGUgYW5kIGFkZCB0aGVtIGludG8gdGhlIGRiIGxpc3QuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4g
IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIHwgMTYgKysrKysr
KysrKysrKy0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlv
bnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBw
ZW5kZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5j
Cj4gaW5kZXggNDQ0MTJhNjE0Li5mYTk3YTY0NDAgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+IEBAIC0xMTM1LDkgKzExMzUsMTkgQEAgY3Jl
YXRlX2Ric19mcm9tX3BrcyAodm9pZCkKPiAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCj4g
ICAgICBncnViX3ByaW50ZiAoIndhcm5pbmc6IGRieCBsaXN0IG1pZ2h0IG5vdCBiZSBmdWxseSBw
b3B1bGF0ZWRcbiIpOwo+Cj4gLSAgZXJyID0gbG9hZF9wa3MyZGIgKCk7Cj4gLSAgaWYgKGVyciAh
PSBHUlVCX0VSUl9OT05FKQo+IC0gICAgZ3J1Yl9wcmludGYgKCJ3YXJuaW5nOiBkYiBsaXN0IG1p
Z2h0IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwo+ICsgIC8qCj4gKyAgICogVGhlIHN0YXRp
YyBrZXlzIGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYXJlIHBvcHVsYXRlZCBpbiB0aGUgZGIgbGlz
dAo+ICsgICAqIGlmIHVzZV9zdGF0aWNfa2V5cyBmYWxnIGlzIHNldCB0byB0cnVlIHdoZW4gc2Vj
dXJlIGJvb3QgaXMgZW5hYmxlZAo+ICsgICAqIHdpdGggZHluYW1pYyBrZXkgbWFuYWdlbWVudC4K
PiArICAgKi8KPiArICBpZiAocGtzX2tleXN0b3JlLT51c2Vfc3RhdGljX2tleXMgPT0gdHJ1ZSkK
Ckkgc3VwcG9zZSB0aGF0IGVhcmxpZXIgcGF0Y2ggYWRkcyB0aGlzIHN0cnVjdCBtZW1iZXIuIEhv
d2V2ZXIsIGl0IHNob3VsZApoYXBwZW4gaW4gdGhpcyBwYXRjaC4gQWRkaXRpb25hbGx5LCBhbGwg
Y29kZSBkZWFsaW5nIHdpdGggdGhlIHVzZV9zdGF0aWNfa2V5cwpzaG91bGQgYmUgaGVyZSB0b28u
Cgo+ICsgICAgbG9hZF9lbGYyZGIgKCk7Cj4gKyAgZWxzZQo+ICsgICAgewo+ICsgICAgICBlcnIg
PSBsb2FkX3BrczJkYiAoKTsKPiArICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+ICsg
ICAgICAgIGdydWJfcHJpbnRmICgid2FybmluZzogZGIgbGlzdCBtaWdodCBub3QgYmUgZnVsbHkg
cG9wdWxhdGVkXG4iKTsKPiArICAgIH0KCkkgY2FuIGltYWdpbmUgdGhhdCB0aGlyZCBvcHRpb24g
Y291bGQgYmUgdG8gY2FsbCBib3RoIGxvYWRfcGtzMmRiKCkgYW5kCmxvYWRfZWxmMmRiKCkuIFNv
LCB1c2Vfc3RhdGljX2tleXMgY291bGQgYmUgYW4gZW51bSB3aXRoIHRocmVlIHZhbHVlczoKTk9f
U1RBVElDX0tFWVMsIE9OTFlfU1RBVElDX0tFWVMsIFBLU19BTkRfU1RBVElDX0tFWVMuCgpEYW5p
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
