Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52DF9C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 17:17:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmc34-00074Q-N9; Mon, 24 Feb 2025 12:15:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmc2r-0006y7-Gh
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:15:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmc2o-0005ZU-Kc
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:15:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58076 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AblBXRPA (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 18:15:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 18:14:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 5/6] commands/ls: Print full paths for file args
Message-ID: <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
References: <cover.1736132547.git.development@efficientek.com>
 <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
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

T24gTW9uLCBKYW4gMDYsIDIwMjUgYXQgMDE6MDI6NDNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gRm9yIGFyZ3VtZW50cyB0aGF0IGFyZSBwYXRocyB0byBmaWxlcywgcHJpbnQgdGhl
IGZ1bGwgcGF0aCBvZiB0aGUgZmlsZS4KPgo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5k
cy9scy5jIHwgOCArKysrKy0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAz
IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKPiBpbmRleCBlMzNjMTYxNThkNjMuLjM4NGQzZTNjZWRl
OCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwo+ICsrKyBiL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCj4gQEAgLTk4LDYgKzk4LDcgQEAgc3RhdGljIGludAo+ICBwcmludF9m
aWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZv
ICppbmZvLAo+ICAJCSAgdm9pZCAqZGF0YSkKPiAgewo+ICsgIGNoYXIgKnBhdGhuYW1lID0gTlVM
TDsKPiAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCAqY3R4ID0gZGF0YTsKPgo+ICAg
IGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09ICcuJykpCj4gQEAgLTExNyw3ICsx
MTgsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdy
dWJfZGlyaG9va19pbmZvICppbmZvLAo+ICAgIGlmICghIGluZm8tPmRpcikKPiAgICAgIHsKPiAg
ICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKPiAtICAgICAgY2hhciAqcGF0aG5hbWU7Cj4KPiAgICAg
ICAgaWYgKGN0eC0+ZGlybmFtZVtncnViX3N0cmxlbiAoY3R4LT5kaXJuYW1lKSAtIDFdID09ICcv
JykKPiAgCXBhdGhuYW1lID0gZ3J1Yl94YXNwcmludGYgKCIlcyVzIiwgY3R4LT5kaXJuYW1lLCBm
aWxlbmFtZSk7Cj4gQEAgLTE0Myw3ICsxNDMsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpm
aWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ICAgICAgICBl
bHNlCj4gIAlncnViX3hwdXRzICgiPz8/Pz8/Pz8/Pz8/Iik7Cj4KPiAtICAgICAgZ3J1Yl9mcmVl
IChwYXRobmFtZSk7Cj4gICAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ICAgICAg
fQo+ICAgIGVsc2UKPiBAQCAtMTY1LDcgKzE2NCwxMCBAQCBwcmludF9maWxlIChjb25zdCBjaGFy
ICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ICAJCSAg
ICAgZGF0ZXRpbWUuZGF5LCBkYXRldGltZS5ob3VyLAo+ICAJCSAgICAgZGF0ZXRpbWUubWludXRl
LCBkYXRldGltZS5zZWNvbmQpOwo+ICAgICAgfQo+IC0gIGdydWJfcHJpbnRmICgiJXMlc1xuIiwg
ZmlsZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKPiArICBncnViX3ByaW50ZiAoIiVzJXNc
biIsIChjdHgtPmZpbGVuYW1lKSA/IHBhdGhuYW1lIDogZmlsZW5hbWUsCgoiKHBhdGhuYW1lICE9
IE5VTEwpID8gcGF0aG5hbWUgOiBmaWxlbmFtZSIgd291bGQgbm90IGJlIG1vcmUgbmF0dXJhbC9j
b3JyZWN0PwoKT3RoZXJ3aXNlIHBhdGNoZXMgTEdUTS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
