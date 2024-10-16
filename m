Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF651D2A520
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 15:13:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t15hZ-0003ng-IL; Wed, 16 Oct 2024 11:12:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t15hV-0003mu-Hx
 for grub-devel@gnu.org; Wed, 16 Oct 2024 11:12:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t15hT-0007JX-N5
 for grub-devel@gnu.org; Wed, 16 Oct 2024 11:12:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49184 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2243133AbkJPPMd (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Oct 2024 17:12:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Oct 2024 17:12:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com, pjones@redhat.com
Subject: Re: [PATCH v3 2/2] mkimage: adding sbat metadata into sbat ELF Note
 on powerpc
Message-ID: <20241016151231.sipv7rbw7bcsmap2@tomti.i.net-space.pl>
References: <20240913112759.3055065-1-sudhakar@linux.ibm.com>
 <20240913112759.3055065-3-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240913112759.3055065-3-sudhakar@linux.ibm.com>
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

T24gRnJpLCBTZXAgMTMsIDIwMjQgYXQgMDQ6NTc6NTlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoZSBTQkFUIG1ldGFkYXRhLCB3aGljaCBpcyByZWFkIGZyb20gLmNzdiBm
aWxlIGFuZCB0cmFuc2Zvcm1lZCBpbnRvIGFuIEVMRiBub3RlLAo+IGlzIG1hZGUgaW50byBhbiBp
bWFnZSB1c2luZyB0aGUgLXMgb3B0aW9uLgo+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IENvLWF1dGhvcmVkLWJ5OiBEYW5pZWwg
QXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KCnMvQ28tYXV0aG9yZWQtYnkvU2lnbmVkLW9mZi1ieS8g
YW5kIHBsZWFzZSByZW9yZGVyIFNPQnMuLi4KCj4gLS0tCj4gIHV0aWwvbWtpbWFnZS5jIHwgMTIg
KysrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAyIGRlbGV0
aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3V0aWwvbWtpbWFnZS5jIGIvdXRpbC9ta2ltYWdlLmMK
PiBpbmRleCBlNjdmN2NlNzMuLmJhZmUxOTBiMCAxMDA2NDQKPiAtLS0gYS91dGlsL21raW1hZ2Uu
Ywo+ICsrKyBiL3V0aWwvbWtpbWFnZS5jCj4gQEAgLTk0Myw4ICs5NDMsOSBAQCBncnViX2luc3Rh
bGxfZ2VuZXJhdGVfaW1hZ2UgKGNvbnN0IGNoYXIgKmRpciwgY29uc3QgY2hhciAqcHJlZml4LAo+
ICAgICAgICB0b3RhbF9tb2R1bGVfc2l6ZSArPSBkdGJfc2l6ZSArIHNpemVvZiAoc3RydWN0IGdy
dWJfbW9kdWxlX2hlYWRlcik7Cj4gICAgICB9Cj4KPiAtICBpZiAoc2JhdF9wYXRoICE9IE5VTEwg
JiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9FRkkpCj4gLSAgICBncnViX3V0aWxfZXJyb3Ig
KF8oIi5zYmF0IHNlY3Rpb24gY2FuIGJlIGVtYmVkZGVkIGludG8gRUZJIGltYWdlcyBvbmx5Iikp
Owo+ICsgIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiAoaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFH
RV9FRkkgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9QUEMpKQo+ICsgICAgZ3J1Yl91dGls
X2Vycm9yIChfKCIuc2JhdCBzZWN0aW9uIGNhbiBiZSBlbWJlZGRlZCBpbnRvIEVGSSBpbWFnZXMv
Igo+ICsgICAgICAgICAgICAgICAgICAgICAgICJzYmF0IEVMRiBOb3RlIGNhbiBiZSBhZGRlZCBp
bnRvIHBvd2VycGMtaWVlZTEyNzUgaW1hZ2VzIG9ubHkiKSk7CgpJIHRoaW5rICJTQkFUIGRhdGEg
Y2FuIGJlIGFkZGVkIG9ubHkgdG8gRUZJIG9yIHBvd2VycGMtaWVlZTEyNzUgaW1hZ2VzIgp3b3Vs
ZCBiZSBtdWNoIGJldHRlciBoZXJlLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
