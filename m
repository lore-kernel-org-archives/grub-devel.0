Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82F07C71157
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 15:01:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRuHU-0007jG-Sa; Wed, 18 Jun 2025 11:00:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRuHO-0007ir-Sp
 for grub-devel@gnu.org; Wed, 18 Jun 2025 11:00:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRuHN-0006po-3w
 for grub-devel@gnu.org; Wed, 18 Jun 2025 11:00:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49190 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1094182AblFRPAj (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Jun 2025 17:00:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Jun 2025 17:00:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] lsefi: fixed memory leaks
Message-ID: <20250618150038.lzk5oq7vc3hbgelc@tomti.i.net-space.pl>
References: <20250610095239.93779-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610095239.93779-1-rmetrich@redhat.com>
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMTE6NTI6MzlBTSArMDIwMCwgUmVuYXVkIE3DqXRyaWNo
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8
cm1ldHJpY2hAcmVkaGF0LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2Vm
aS5jIHwgNiArKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwo+IGluZGV4IDdiODMxNmQ0MS4uYTcwZjI0
M2QwIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwo+ICsrKyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwo+IEBAIC0xLDYgKzEsNiBAQAo+ICAvKgo+
ICAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgo+IC0gKiAgQ29weXJpZ2h0
IChDKSAyMDEyICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KPiArICogIENvcHlyaWdo
dCAoQykgMjAyNSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCj4gICAqCj4gICAqICBH
UlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2Rp
ZnkKPiAgICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExp
Y2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gQEAgLTEyNyw4ICsxMjcsMTIgQEAgZ3J1Yl9jbWRfbHNl
ZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gIAkgICAg
Z3J1Yl9wcmludGYgKCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKPiAgCX0KPgo+ICsgICAgICBp
ZiAocHJvdG9jb2xzKQo+ICsJZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMpOwoKSG93IG1h
bnkgdGltZXMgaGF2ZSBJIHRvIHNheSB0aGlzIGZ1bmN0aW9uIGRvZXMgbm90IGV4aXN0IGluIEdS
VUIgdXBzdHJlYW0/ClRoaXMgc2hvd3MgeW91IGV2ZW4gZGlkIG5vdCBidWlsZCB0aGUgR1JVQiB3
aXRoIHRoaXMgY2hhbmdlIGJlZm9yZQpzZW5kaW5nIHRoZSBlbWFpbC4uLgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
