Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 972A3C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:08:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIAPk-0006vQ-Jj; Fri, 14 Jun 2024 13:08:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAPi-0006v8-2V
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:08:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIAPg-0001WM-KJ
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:08:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37588 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2228155AbkFNRIb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 19:08:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 19:08:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Add --noefistub option for linux
Message-ID: <20240614170830.pstov5uezo6dxt7j@tomti.i.net-space.pl>
References: <20240516184346.2592-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240516184346.2592-1-phcoder@gmail.com>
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

T24gVGh1LCBNYXkgMTYsIDIwMjQgYXQgMDk6NDM6NDZQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBJbiBzb21lIGNhc2VzIGxpa2UgbG9hZGluZyBrZXJuZWwgZnJvbSBuYXRp
dmUgZGlzayAoZS5nLiBudm1lKSBub3QKPiBzdXBwb3J0ZWQgYnkgRUZJIGluIHF1ZXN0aW9uIGVm
aSBzdHViIGlzIG5vdCBhbiBvcHRpb24uIEFsbG93Cj4gdXNlciB0byBkaXNhYmxlIGVmaSBzdHVi
IGFuZCBmYWxsYmFjayB0byBvbGRlciBwcm90b2NvbAoKSSB0aGluayB0aGlzIHBhdGNoIHNob3Vs
ZCBiZSBjb25zaWRlcmVkIHRvZ2V0aGVyIHdpdGggTlZNZSBwYXRjaC4KCk1pc3NpbmcgU09CLgoK
PiAtLS0KPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEwICsrKysrKysrKy0KPiAg
MSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9saW51eC5jCj4gaW5kZXggYmZiZDk1YWVlLi4wYmY5ZDljYmIgMTAwNjQ0Cj4gLS0tIGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMKPiBAQCAtNDU5LDEwICs0NTksMTggQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFu
ZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAgZ3J1Yl9maWxlX3QgZmlsZSA9
IDA7Cj4gICAgc3RydWN0IGxpbnV4X2FyY2hfa2VybmVsX2hlYWRlciBsaDsKPiAgICBncnViX2Vy
cl90IGVycjsKPiArICBpbnQgZm9yY2VfbGVnYWN5ID0gMDsKCkkgd291bGQgdXNlIGJvb2wgaGVy
ZS4KCj4gICAgZ3J1Yl9kbF9yZWYgKG15X21vZCk7Cj4KPiAtICBpZiAoZ3J1Yl9pc19zaGltX2xv
Y2tfZW5hYmxlZCAoKSA9PSB0cnVlKQo+ICsgIGlmIChhcmdjID4gMCAmJiBncnViX3N0cmNtcChh
cmd2WzBdLCAiLS1ub2VmaXN0dWIiKSA9PSAwKQo+ICsgICAgewo+ICsgICAgICBmb3JjZV9sZWdh
Y3kgPSAxOwo+ICsgICAgICBhcmd2Kys7Cj4gKyAgICAgIGFyZ2MtLTsKPiArICAgIH0KPiArCj4g
KyAgaWYgKGdydWJfaXNfc2hpbV9sb2NrX2VuYWJsZWQgKCkgPT0gdHJ1ZSB8fCBmb3JjZV9sZWdh
Y3kpCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
