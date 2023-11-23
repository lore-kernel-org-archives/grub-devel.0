Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 937D2C61D97
	for <grub-devel@archiver.kernel.org>; Thu, 23 Nov 2023 16:40:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6CjO-0006eP-Ro; Thu, 23 Nov 2023 11:39:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6CjG-0006c4-TU
 for grub-devel@gnu.org; Thu, 23 Nov 2023 11:39:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6CjC-0002tW-Mw
 for grub-devel@gnu.org; Thu, 23 Nov 2023 11:39:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59860 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206621AbjKWQix (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Nov 2023 17:38:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Nov 2023 17:38:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
Subject: Re: [PATCH v6 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Message-ID: <20231123163852.37q2gqvfo6ub5ded@tomti.i.net-space.pl>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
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

T24gTW9uLCBOb3YgMjAsIDIwMjMgYXQgMDk6NDk6NTdBTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBDIGllZWUx
Mjc1IG1lbW9yeSBhbGxvY2F0b3IKPiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAo
UG93ZXJQQykgcmVnaW9uc19jbGFpbSBtZW1vcnkgYWxsb2NhdG9yCj4gdGhhdCB0YWtlcyBpbnRv
IGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwK
PiBzdWNoIGFzIHRoZSBnYXAgYmV0d2VlbiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1v
cnkgcmVnaW9ucyBiZXlvbmQKPiBhbiBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNl
bnQuIE90aGVyd2lzZSB0aG9zZSB0d28gY291bGQgYmUKPiBsb2FkZWQgaW50byByZXN0cmljdGVk
IG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+IGNvcnJ1cHRpb24g
b2YgdGhlIGZhZHVtcC4KPgo+IEkgYWRqdXN0ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQg
aW4gbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUgdG8gdXNlIHRoZQo+IG5ldyBtZW1vcnkgYWxsb2Nh
dG9yIG9ubHkgb24gUG93ZXJWTSBhbmQgUG93ZXJLVk0gc2luY2UgdGhpcyBjb2RlIGlzIHNoYXJl
ZAo+IHdpdGggb3RoZXIgcGxhdGZvcm1zLCBzdWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpTYWRseSB5
b3VyIHBhdGNoIHNldCBicmVha3MgYXQgbGVhc3QgaTM4Ni9pZWVlMTI3NSBidWlsZC4uLgoKICAu
L2NvbmZpZ3VyZSAtLXRhcmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1pZWVlMTI3NSAuLi4KICBt
YWtlCgogIGtlcm4vaWVlZTEyNzUvY21haW4uYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9pZWVlMTI3
NV9maW5kX29wdGlvbnPigJk6CiAga2Vybi9pZWVlMTI3NS9jbWFpbi5jOjE5OTozMTogZXJyb3I6
IOKAmEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk3igJkgdW5kZWNsYXJlZCAoZmlyc3QgdXNl
IGluIHRoaXMgZnVuY3Rpb24pCiAgICAgICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJf
SUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+CgouLi4gb3IuLi4KCiAga2Vybi9pZWVlMTI3
NS9pbml0LmM6MzIyOjE6IGVycm9yOiBubyBwcmV2aW91cyBwcm90b3R5cGUgZm9yIOKAmGdydWJf
cmVnaW9uc19jbGFpbeKAmSBbLVdlcnJvcj1taXNzaW5nLXByb3RvdHlwZXNdCiAgICAzMjIgfCBn
cnViX3JlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4s
CiAgICAgICAgfCBefn5+fn5+fn5+fn5+fn5+fn4KICBrZXJuL2llZWUxMjc1L2luaXQuYzogSW4g
ZnVuY3Rpb24g4oCYZ3J1Yl9yZWdpb25zX2NsYWlt4oCZOgogIGtlcm4vaWVlZTEyNzUvaW5pdC5j
OjUxMDoxMDogZXJyb3I6IGludmFsaWQgdXNlIG9mIHVuZGVmaW5lZCB0eXBlIOKAmHN0cnVjdCBy
ZWdpb25zX2NsYWltX3JlcXVlc3TigJkKICAgIDUxMCB8ICAgaWYgKHJjci0+YWxpZ24pCiAgICAg
ICAgfCAgICAgICAgICBefgogIEluIGZpbGUgaW5jbHVkZWQgZnJvbSAuLi9pbmNsdWRlL2dydWIv
ZGwuaDoyOSwKICAgICAgICAgICAgICAgICAgIGZyb20ga2Vybi9pZWVlMTI3NS9pbml0LmM6MjM6
CiAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTEyOjUzOiBlcnJvcjogaW52YWxpZCB1c2Ugb2YgdW5k
ZWZpbmVkIHR5cGUg4oCYc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdOKAmQogICAgNTEyIHwg
ICAgICAgZ3J1Yl91aW50NjRfdCBhbGlnbl9hZGRyID0gQUxJR05fVVAgKGFkZHIsIHJjci0+YWxp
Z24pOwogICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIF5+CiAgLi4vaW5jbHVkZS9ncnViL21pc2MuaDozMTozNzogbm90ZTogaW4gZGVm
aW5pdGlvbiBvZiBtYWNybyDigJhBTElHTl9VUOKAmQogICAgIDMxIHwgICAgICAgICAoKChhZGRy
KSArICh0eXBlb2YgKGFkZHIpKSAoYWxpZ24pIC0gMSkgJiB+KCh0eXBlb2YgKGFkZHIpKSAoYWxp
Z24pIC0gMSkpCiAgICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBe
fn5+fgogIC4uLgoKUGxlYXNlIGZpeCB0aGVzZSBpc3N1ZXMuLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
