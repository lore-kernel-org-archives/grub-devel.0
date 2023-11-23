Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9767C5AD4C
	for <grub-devel@archiver.kernel.org>; Thu, 23 Nov 2023 18:38:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6EZ0-0001my-Ol; Thu, 23 Nov 2023 13:36:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6EYy-0001mJ-Gr
 for grub-devel@gnu.org; Thu, 23 Nov 2023 13:36:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6EYw-0004Ar-B8
 for grub-devel@gnu.org; Thu, 23 Nov 2023 13:36:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60818 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206621AbjKWSg1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Nov 2023 19:36:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Nov 2023 19:36:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org,
	Julian Andres Klode <julian.klode@canonical.com>
Subject: Re: [PATCH v3] grub-install: Delay copying files to {grubdir,
 platdir} after install_device was validated.
Message-ID: <20231123183622.jllet5m2kizmt7gl@tomti.i.net-space.pl>
References: <20231122115312.386730-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231122115312.386730-1-mate.kukri@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBOb3YgMjIsIDIwMjMgYXQgMTE6NTM6MTNBTSArMDAwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBQcmV2aW91c2x5IGdydWItaW5zdGFsbCBjb3BpZWQgbW9kdWxlcyB0byBncnViZGlyIGJl
Zm9yZSBkb2luZyBhbnkgdmFsaWRhdGlvbiBvbgo+IHRoZSBpbnN0YWxsX2RldmljZS4KPgo+IFdo
ZW4gZ3J1Yi1pbnN0YWxsIHdhcyBjYWxsZWQgd2l0aCBhbiBpbnZhbGlkIGluc3RhbGxfZGV2aWNl
LCBtb2R1bGVzCj4gd2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQg
b3V0IGFuZCB3YXMgZm9yY2VkIHRvIHJlbHkKPiBvbiBhdGV4aXQgcm9sbGJhY2suCj4KPiBUaGlz
IHBhdGNoIGRlbGF5cyBjb3B5aW5nIHRoZSBtb2R1bGVzIGFmdGVyIGF0IGxlYXN0IHNvbWUgaW5z
dGFsbF9kZXZpY2UKPiB2YWxpZGF0aW9uIHdhcyBkb25lLCBhbmQgdGh1cyByZWR1Y2VzIHJlbGlh
bmNlIG9uIHN1Y2Nlc3NmdWwgcm9sbGJhY2suCj4KPiBTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3Jp
IDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gUmV2aWV3ZWQtYnk6IEp1bGlhbiBBbmRyZXMg
S2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5vbmljYWwuY29tPgo+IC0tLQo+ICB1dGlsL2dydWItaW5z
dGFsbC5jIHwgMzggKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0KPiAgMSBm
aWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDE4IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAt
LWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gaW5kZXgg
MWFkMDRkYjM2Li44ODM4ZmI2NzcgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYwo+
ICsrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiBAQCAtMTI5MSwxMyArMTI5MSw2IEBAIG1haW4g
KGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gIAl9Cj4gICAgICB9Cj4KPiAtICBncnViX2luc3Rh
bGxfY29weV9maWxlcyAoZ3J1Yl9pbnN0YWxsX3NvdXJjZV9kaXJlY3RvcnksCj4gLQkJCSAgIGdy
dWJkaXIsIHBsYXRmb3JtKTsKPiAtCj4gLSAgY2hhciAqZW52ZmlsZSA9IGdydWJfdXRpbF9wYXRo
X2NvbmNhdCAoMiwgZ3J1YmRpciwgImdydWJlbnYiKTsKPiAtICBpZiAoIWdydWJfdXRpbF9pc19y
ZWd1bGFyIChlbnZmaWxlKSkKPiAtICAgIGdydWJfdXRpbF9jcmVhdGVfZW52YmxrX2ZpbGUgKGVu
dmZpbGUpOwo+IC0KPiAgICBzaXplX3QgbmRldiA9IDA7Cj4KPiAgICAvKiBXcml0ZSBkZXZpY2Ug
dG8gYSB2YXJpYWJsZSBzbyB3ZSBkb24ndCBoYXZlIHRvIHRyYXZlcnNlIC9kZXYgZXZlcnkgdGlt
ZS4gICovCj4gQEAgLTEzODQsMTggKzEzNzcsNyBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJn
dltdKQo+ICAJCSAgICAgICB0KTsKPiAgICAgIGZyZWUgKHQpOwo+ICAgIH0KPiAtICBsb2FkX2Nm
ZyA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgcGxhdGRpciwKPiAtCQkJCSAgImxvYWQuY2Zn
Iik7Cj4gLQo+IC0gIGdydWJfdXRpbF91bmxpbmsgKGxvYWRfY2ZnKTsKPgo+IC0gIGlmIChkZWJ1
Z19pbWFnZSAmJiBkZWJ1Z19pbWFnZVswXSkKPiAtICAgIHsKPiAtICAgICAgbG9hZF9jZmdfZiA9
IGdydWJfdXRpbF9mb3BlbiAobG9hZF9jZmcsICJ3YiIpOwo+IC0gICAgICBoYXZlX2xvYWRfY2Zn
ID0gMTsKPiAtICAgICAgZnByaW50ZiAobG9hZF9jZmdfZiwgInNldCBkZWJ1Zz0nJXMnXG4iLAo+
IC0JICAgICAgZGVidWdfaW1hZ2UpOwo+IC0gICAgfQo+ICAgIGNoYXIgKnByZWZpeF9kcml2ZSA9
IE5VTEw7Cj4gICAgY2hhciAqaW5zdGFsbF9kcml2ZSA9IE5VTEw7Cj4KPiBAQCAtMTQxOSw2ICsx
NDAxLDI2IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gIAl9Cj4gICAgICB9Cj4K
PiArICBsb2FkX2NmZyA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgcGxhdGRpciwKPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJsb2FkLmNmZyIpOwo+ICsKPiArICBncnVi
X3V0aWxfdW5saW5rIChsb2FkX2NmZyk7Cj4gKwo+ICsgIGlmIChkZWJ1Z19pbWFnZSAmJiBkZWJ1
Z19pbWFnZVswXSkKPiArICAgIHsKPiArICAgICAgbG9hZF9jZmdfZiA9IGdydWJfdXRpbF9mb3Bl
biAobG9hZF9jZmcsICJ3YiIpOwo+ICsgICAgICBoYXZlX2xvYWRfY2ZnID0gMTsKPiArICAgICAg
ZnByaW50ZiAobG9hZF9jZmdfZiwgInNldCBkZWJ1Zz0nJXMnXG4iLAo+ICsgICAgICAgICAgICAg
IGRlYnVnX2ltYWdlKTsKPiArICAgIH0KPiArCj4gKyAgZ3J1Yl9pbnN0YWxsX2NvcHlfZmlsZXMg
KGdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5LAo+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgICBncnViZGlyLCBwbGF0Zm9ybSk7Cj4gKwo+ICsgIGNoYXIgKmVudmZpbGUgPSBncnViX3V0
aWxfcGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJncnViZW52Iik7Cj4gKyAgaWYgKCFncnViX3V0
aWxfaXNfcmVndWxhciAoZW52ZmlsZSkpCj4gKyAgICBncnViX3V0aWxfY3JlYXRlX2VudmJsa19m
aWxlIChlbnZmaWxlKTsKPiArCgpJIHRoaW5rIGNoYW5nZWQgb3JkZXIgb2YgaHVua3MgaW4gdGhp
cyBwYXRjaCByZXF1aXJlcyBhdCBsZWFzdCBzaG9ydApleHBsYW5hdGlvbiBpbiB0aGUgY29tbWl0
IG1lc3NhZ2UuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
