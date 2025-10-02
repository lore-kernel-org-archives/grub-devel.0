Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C769CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:06:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4LnD-0004oS-J3; Thu, 02 Oct 2025 12:04:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LnB-0004mY-2u
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:04:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Ln1-0006JB-NX
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:04:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33182 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248881AblJBQEJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 18:04:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 18:04:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 7/9] btrfs: add environment block to reserved header
 area
Message-ID: <20251002160407.cd3taai2i5hejh6f@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-8-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-8-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MjBQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIHJlc2VydmVzIHNwYWNlIGZvciB0aGUg
R1JVQiBlbnZpcm9ubWVudCBibG9jayBpbnNpZGUgdGhlCj4gQnRyZnMgaGVhZGVyLiBUaGUgYmxv
Y2sgaXMgcGxhY2VkIGF0IGFuIG9mZnNldCBvZiAyNTYgS2lCIGZyb20gdGhlIHN0YXJ0Cj4gb2Yg
dGhlIGRldmljZSBhbmQgb2NjdXBpZXMgb25lIHNlY3Rvci4gVG8gcHJvdGVjdCB0aGUgc3BhY2Us
IG92ZXJmbG93Cj4gZ3VhcmQgc2VjdG9ycyBhcmUgcGxhY2VkIGJlZm9yZSBhbmQgYWZ0ZXIgdGhl
IHJlc2VydmVkIGJsb2NrLgo+Cj4gVGhlIEJ0cmZzIGhlYWRlciBhbHJlYWR5IGRlZmluZXMgcmVn
aW9ucyBmb3IgYm9vdGxvYWRlciB1c2UuIEJ5IGFkZGluZwo+IHRoaXMgZW50cnksIEdSVUIgZ2Fp
bnMgYSBmaXhlZCBhbmQgc2FmZSBsb2NhdGlvbiB0byBzdG9yZSB0aGUKPiBlbnZpcm9ubWVudCBi
bG9jayB3aXRob3V0IGNvbmZsaWN0aW5nIHdpdGggb3RoZXIgc3RydWN0dXJlcyBpbiB0aGUKPiBo
ZWFkZXIuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+
Cj4gUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiAtLS0KPiAg
Z3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAzICsrLQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2J0cmZz
LmMgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwo+IGluZGV4IDdiZjhkOTIyZi4uZDM1ZmY1ZmE1IDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2ZzL2J0
cmZzLmMKPiBAQCAtMjM0MSw3ICsyMzQxLDcgQEAgc3RydWN0IGVtYmVkX3JlZ2lvbiB7Cj4KPiAg
c3RhdGljIGNvbnN0IHN0cnVjdCB7Cj4gICAgc3RydWN0IGVtYmVkX3JlZ2lvbiBhdmFpbGFibGU7
Cj4gLSAgc3RydWN0IGVtYmVkX3JlZ2lvbiB1c2VkWzZdOwo+ICsgIHN0cnVjdCBlbWJlZF9yZWdp
b24gdXNlZFs3XTsKPiAgfSBidHJmc19oZWFkID0gewo+ICAgIC5hdmFpbGFibGUgPSB7MCwgR1JV
Ql9ESVNLX0tpQl9UT19TRUNUT1JTICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4gKi8KPiAg
ICAudXNlZCA9IHsKPiBAQCAtMjM0OSw2ICsyMzQ5LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCB7
Cj4gICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCkgLSAxLCAxfSwgICAgICAgICAg
ICAgICAgICAgICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KPiAgICAgIHtHUlVCX0RJU0tfS2lC
X1RPX1NFQ1RPUlMgKDY0KSwgR1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg0KX0sIC8qIDQgS2lC
IHN1cGVyYmxvY2suICovCj4gICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2OCksIDF9
LCAgICAgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KPiArICAg
IHsoRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpIC0gMSwgM30sICAg
ICAgICAgIC8qIEVudmlyb25tZW50IEJsb2NrLiAqLwoKeyhFTlZfQlRSRlNfT0ZGU0VUID4+IEdS
VUJfRElTS19TRUNUT1JfQklUUykgLSAxLCAxfSwgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwp7KEVO
Vl9CVFJGU19PRkZTRVQgPj4gR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKSwgMX0sICAgICAgLyogRW52
aXJvbm1lbnQgYmxvY2suICovCnsoRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9S
X0JJVFMpICsgMSwgMX0sICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KCj4gICAgICB7R1JVQl9ESVNL
X0tpQl9UT19TRUNUT1JTICgxMDI0KSAtIDEsIDF9LCAgICAgICAgICAgICAgICAgICAgICAvKiBP
dmVyZmxvdyBndWFyZC4gKi8KPiAgICAgIHswLCAwfSAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qIEFycmF5IHRlcm1pbmF0b3IuICovCgpQ
bHVzIGNvbW1lbnRzIGZyb20gcGF0Y2ggIzEuLi4KCkFuZCBjb3VsZCB5b3UgYWRkIGEgcGF0Y2gg
d2hpY2ggdXBkYXRlcyBvdXRkYXRlZCBsaW5rIHRvIHRoZSBCdHJmcwpkb2N1bWVudGF0aW9uIGp1
c3QgYmVmb3JlIGJ0cmZzX2hlYWQgdmFyaWFibGU/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
