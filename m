Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 240A1C19F2E
	for <grub-devel@archiver.kernel.org>; Thu, 27 Feb 2025 16:28:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tngjs-0001IZ-2O; Thu, 27 Feb 2025 11:27:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tngjp-0001GS-Uw
 for grub-devel@gnu.org; Thu, 27 Feb 2025 11:27:54 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tngjZ-0004Bu-DC
 for grub-devel@gnu.org; Thu, 27 Feb 2025 11:27:44 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262223AblB0Q1a (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 27 Feb 2025 17:27:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 27 Feb 2025 17:27:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 5/6] commands/ls: Print full paths for file args
Message-ID: <20250227162729.npxhlilwvxidko3z@tomti.i.net-space.pl>
References: <cover.1736132547.git.development@efficientek.com>
 <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
 <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
 <20250227002832.6855626e@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250227002832.6855626e@crass-HP-ZBook-15-G2>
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

T24gVGh1LCBGZWIgMjcsIDIwMjUgYXQgMTI6Mjg6MzFBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gTW9uLCAyNCBGZWIgMjAyNSAxODoxNDo1OSArMDEwMCBEYW5pZWwgS2lwZXIg
PGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4gT24gTW9uLCBKYW4gMDYsIDIwMjUgYXQg
MDE6MDI6NDNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiA+IEZvciBhcmd1bWVu
dHMgdGhhdCBhcmUgcGF0aHMgdG8gZmlsZXMsIHByaW50IHRoZSBmdWxsIHBhdGggb2YgdGhlIGZp
bGUuCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2xz
LmMgfCA4ICsrKysrLS0tCj4gPiA+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAz
IGRlbGV0aW9ucygtKQo+ID4gPgo+ID4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwo+ID4gPiBpbmRleCBlMzNjMTYxNThkNjMu
LjM4NGQzZTNjZWRlOCAxMDA2NDQKPiA+ID4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMK
PiA+ID4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKPiA+ID4gQEAgLTk4LDYgKzk4LDcg
QEAgc3RhdGljIGludAo+ID4gPiAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNv
bnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKPiA+ID4gIAkJICB2b2lkICpkYXRh
KQo+ID4gPiAgewo+ID4gPiArICBjaGFyICpwYXRobmFtZSA9IE5VTEw7Cj4gPiA+ICAgIHN0cnVj
dCBncnViX2xzX2xpc3RfZmlsZXNfY3R4ICpjdHggPSBkYXRhOwo+ID4gPgo+ID4gPiAgICBpZiAo
KCEgY3R4LT5hbGwpICYmIChmaWxlbmFtZVswXSA9PSAnLicpKQo+ID4gPiBAQCAtMTE3LDcgKzEx
OCw2IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1
Yl9kaXJob29rX2luZm8gKmluZm8sCj4gPiA+ICAgIGlmICghIGluZm8tPmRpcikKPiA+ID4gICAg
ICB7Cj4gPiA+ICAgICAgICBncnViX2ZpbGVfdCBmaWxlOwo+ID4gPiAtICAgICAgY2hhciAqcGF0
aG5hbWU7Cj4gPiA+Cj4gPiA+ICAgICAgICBpZiAoY3R4LT5kaXJuYW1lW2dydWJfc3RybGVuIChj
dHgtPmRpcm5hbWUpIC0gMV0gPT0gJy8nKQo+ID4gPiAgCXBhdGhuYW1lID0gZ3J1Yl94YXNwcmlu
dGYgKCIlcyVzIiwgY3R4LT5kaXJuYW1lLCBmaWxlbmFtZSk7Cj4gPiA+IEBAIC0xNDMsNyArMTQz
LDYgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnVi
X2Rpcmhvb2tfaW5mbyAqaW5mbywKPiA+ID4gICAgICAgIGVsc2UKPiA+ID4gIAlncnViX3hwdXRz
ICgiPz8/Pz8/Pz8/Pz8/Iik7Cj4gPiA+Cj4gPiA+IC0gICAgICBncnViX2ZyZWUgKHBhdGhuYW1l
KTsKPiA+ID4gICAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ID4gPiAgICAgIH0K
PiA+ID4gICAgZWxzZQo+ID4gPiBAQCAtMTY1LDcgKzE2NCwxMCBAQCBwcmludF9maWxlIChjb25z
dCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+
ID4gPiAgCQkgICAgIGRhdGV0aW1lLmRheSwgZGF0ZXRpbWUuaG91ciwKPiA+ID4gIAkJICAgICBk
YXRldGltZS5taW51dGUsIGRhdGV0aW1lLnNlY29uZCk7Cj4gPiA+ICAgICAgfQo+ID4gPiAtICBn
cnViX3ByaW50ZiAoIiVzJXNcbiIsIGZpbGVuYW1lLCBpbmZvLT5kaXIgPyAiLyIgOiAiIik7Cj4g
PiA+ICsgIGdydWJfcHJpbnRmICgiJXMlc1xuIiwgKGN0eC0+ZmlsZW5hbWUpID8gcGF0aG5hbWUg
OiBmaWxlbmFtZSwKPiA+Cj4gPiAiKHBhdGhuYW1lICE9IE5VTEwpID8gcGF0aG5hbWUgOiBmaWxl
bmFtZSIgd291bGQgbm90IGJlIG1vcmUgbmF0dXJhbC9jb3JyZWN0Pwo+Cj4gSSB0aGluayB0aGlz
IGlzIGVxdWl2YWxlbnQuIFllcywgdGhpcyBkb2VzIHNlZW0gbW9yZSBpbnR1aXRpdmUuIERvIHlv
dQo+IHdhbnQgbWUgdG8gdXBkYXRlIGFuZCBzZW5kIGEgdjU/CgpZZXMsIHBsZWFzZSEgQW5kIGZl
ZWwgZnJlZSB0byBhZGQgbXkgUkIgdG8gYWxsIHBhdGNoZXMuLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
