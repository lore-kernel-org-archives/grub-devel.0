Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB13ACA1015
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 14:01:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uuAVz-0004lV-0N; Thu, 04 Sep 2025 10:00:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuAVe-0004i5-Ex
 for grub-devel@gnu.org; Thu, 04 Sep 2025 10:00:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuAVS-0007EH-KT
 for grub-devel@gnu.org; Thu, 04 Sep 2025 10:00:11 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53758 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274640AblIDN75 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 4 Sep 2025 15:59:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 4 Sep 2025 15:59:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] lsefi: fixed memory leaks
Message-ID: <20250904135956.t3jd5bddawfn4na2@tomti.i.net-space.pl>
References: <20250902115514.415430-2-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902115514.415430-2-rmetrich@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDE6NTU6MTVQTSArMDIwMCwgUmVuYXVkIE3DqXRyaWNo
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8
cm1ldHJpY2hAcmVkaGF0LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2Vm
aS5jIHwgIDQgKysrKwo+ICBpbmNsdWRlL2dydWIvZWZpL2VmaS5oICAgICAgICAgfCAyNyArKysr
KysrKysrKysrKysrKysrKysrKysrKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCAzMSBpbnNlcnRpb25z
KCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gaW5kZXggN2I4MzE2ZDQxLi5iZGEyNWEzYTkg
MTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gKysrIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCj4gQEAgLTEyNyw4ICsxMjcsMTIgQEAgZ3J1Yl9j
bWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4g
IAkgICAgZ3J1Yl9wcmludGYgKCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKPiAgCX0KPgo+ICsg
ICAgICBpZiAocHJvdG9jb2xzKQo+ICsJZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMpOwo+
ICAgICAgfQo+Cj4gKyAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKPiArCj4gICAgcmV0dXJuIDA7Cj4g
IH0KPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oIGIvaW5jbHVkZS9ncnVi
L2VmaS9lZmkuaAo+IGluZGV4IGI0ZDJmMmQ0Ni4uNTM4YmRjZGE4IDEwMDY0NAo+IC0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCj4gQEAg
LTcxLDYgKzcxLDcgQEAgRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfZ2V0X21lbW9yeV9tYXApIChncnVi
X2VmaV91aW50bl90ICptZW1vcnlfbWFwX3NpemUsCj4gIAkJCQkgICAgICBncnViX2VmaV91aW50
bl90ICpkZXNjcmlwdG9yX3NpemUsCj4gIAkJCQkgICAgICBncnViX2VmaV91aW50MzJfdCAqZGVz
Y3JpcHRvcl92ZXJzaW9uKTsKPiAgdm9pZCBncnViX2VmaV9tZW1vcnlfZmluaSAodm9pZCk7Cj4g
KwoKUGxlYXNlIGRyb3AgdGhpcyBub2lzZS4uLgoKPiAgZ3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3Qg
KkVYUE9SVF9GVU5DKGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UpIChncnViX2VmaV9oYW5kbGVf
dCBpbWFnZV9oYW5kbGUpOwo+ICB2b2lkIEVYUE9SVF9GVU5DKGdydWJfZWZpX3ByaW50X2Rldmlj
ZV9wYXRoKSAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAqZHApOwo+ICBjaGFyICpFWFBPUlRfRlVO
QyhncnViX2VmaV9nZXRfZmlsZW5hbWUpIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCk7Cj4g
QEAgLTE5Myw0ICsxOTQsMzAgQEAgc3RydWN0IGdydWJfbmV0X2NhcmQ7Cj4gIGdydWJfZWZpX2hh
bmRsZV90Cj4gIGdydWJfZWZpbmV0X2dldF9kZXZpY2VfaGFuZGxlIChzdHJ1Y3QgZ3J1Yl9uZXRf
Y2FyZCAqY2FyZCk7Cj4KPiArc3RhdGljIGlubGluZSBncnViX2VmaV9zdGF0dXNfdAo+ICtfX2F0
dHJpYnV0ZV9fKChfX3VudXNlZF9fKSkKClBsZWFzZSBkcm9wIHRoaXMgYXR0cmlidXRlLiBBbmQg
aWYgeW91IGludHJvZHVjZSB0aGlzIGZ1bmN0aW9uIHBsZWFzZSBkbwp0aGlzIGluIHNlcGFyYXRl
IHBhdGNoIGFuZCBhZGQgaXRzIGNhbGwgaW4gZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMuCgo+ICtn
cnViX2VmaV9hbGxvY2F0ZV9wb29sIChncnViX2VmaV9tZW1vcnlfdHlwZV90IHBvb2xfdHlwZSwK
PiArCQkJZ3J1Yl9lZmlfdWludG5fdCBidWZmZXJfc2l6ZSwKPiArCQkJdm9pZCAqKmJ1ZmZlcikK
PiArewo+ICsgIGdydWJfZWZpX2Jvb3Rfc2VydmljZXNfdCAqYjsKPiArICBncnViX2VmaV9zdGF0
dXNfdCBzdGF0dXM7Cj4gKwo+ICsgIGIgPSBncnViX2VmaV9zeXN0ZW1fdGFibGUtPmJvb3Rfc2Vy
dmljZXM7Cj4gKyAgc3RhdHVzID0gYi0+YWxsb2NhdGVfcG9vbChwb29sX3R5cGUsIGJ1ZmZlcl9z
aXplLCBidWZmZXIpOwoKTWlzc2luZyBzcGFjZSBiZWZvcmUgIigiLgoKPiArICByZXR1cm4gc3Rh
dHVzOwo+ICt9Cj4gKwo+ICtzdGF0aWMgaW5saW5lIGdydWJfZWZpX3N0YXR1c190Cj4gK19fYXR0
cmlidXRlX18oKF9fdW51c2VkX18pKQoKVGhpcyBhdHRyaWJ1dGUgaXMgbm90IG5lZWRlZC4KCj4g
K2dydWJfZWZpX2ZyZWVfcG9vbCAodm9pZCAqYnVmZmVyKQo+ICt7Cj4gKyAgZ3J1Yl9lZmlfYm9v
dF9zZXJ2aWNlc190ICpiOwo+ICsgIGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKPiArCj4gKyAg
YiA9IGdydWJfZWZpX3N5c3RlbV90YWJsZS0+Ym9vdF9zZXJ2aWNlczsKPiArICBzdGF0dXMgPSBi
LT5mcmVlX3Bvb2woYnVmZmVyKTsKCk1pc3Npbmcgc3BhY2UgYmVmb3JlICIoIi4KCj4gKyAgcmV0
dXJuIHN0YXR1czsKPiArfQo+ICsKPiAgI2VuZGlmIC8qICEgR1JVQl9FRklfRUZJX0hFQURFUiAq
LwoKRllJLCBJIGFtIHBsYW5uaW5nIGNvZGUgZnJlZXplIG9uIDNyZCBvZiBPY3RvYmVyIDIwMjUu
IElmIHlvdSB3YW50IG1lIHRvCnRha2UgeW91ciBwYXRjaGVzIGludG8gdGhlIHVwY29taW5nIHJl
bGVhc2UgSSBzdWdnZXN0IHRvIHNwZWVkIHVwIGEgdHVybgpvdmVyLi4uCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
