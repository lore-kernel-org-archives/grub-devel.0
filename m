Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB480C48260
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 16:22:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rY79q-00057E-FN; Thu, 08 Feb 2024 11:21:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY79n-00056w-8G
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:21:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY79l-0003YD-JE
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:21:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47290 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1817660AbkBHQVk (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 17:21:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 17:21:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: ValdikSS <iam@valdikss.org.ru>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
Message-ID: <20240208162138.pbdal5zr4455a5nd@tomti.i.net-space.pl>
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
 <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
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

T24gVHVlLCBKYW4gMzAsIDIwMjQgYXQgMTA6MzQ6MzNQTSArMDMwMCwgVmFsZGlrU1MgdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gSW5jcmVhc2UgdGhlIHZhbHVlIGZyb20gNjMgdG8gc3BlZWQgdXAg
cmVhZGluZyBwcm9jZXNzLgo+Cj4gVGhpcyBjb21taXQgaW5jcmVhc2VzIHR3byBsaW1pdHM6IHRo
ZSBsb3ctbGV2ZWwgaW50IDEzaCByZWFkaW5nIGNvZGUKPiBhbmQgYSBoaWdoLWxldmVsIHJlYWRp
bmcgY29kZSB3aXRoIGRpc2sgY2FjaGUuCj4gVGhlIGRpc2sgY2FjaGUgaW1wb3NlcyBhbiBvdmVy
YWxsIGxpbWl0YXRpb24gb2YgYSBoaWdoZXItbGF5ZXIgcmVhZGluZwo+IGNvZGUuIFRoZSBvcmln
aW5hbCBjb21tZW50IHJlZ2FyZGluZyAxNksgaXMgaW5jb3JyZWN0LCBpdCB3YXMKPiA1MTI8PDYg
PSAzMjc2OCwgYW5kIG5vdyBpdCBpcyA1MTI8PDcgPSA2NTUzNi4KPgo+IEFjY29yZGluZyB0byBb
V2lraXBlZGlhXVsxXSBhbmQgW09TRGV2XVsyXSwgdGhlIHVwcGVyIHNhZmUgdmFsdWUgZm9yIExC
QQo+IHJlYWQgdXNpbmcgSUJNL01TIElOVDEzIEV4dGVuc2lvbnMgaXMgMTI3IHNlY3RvcnMgZHVl
IHRvIHRoZQo+IGxpbWl0YXRpb25zIG9mIHNvbWUgQklPU2VzLgo+IEdSVUIgW2FscmVhZHkgZW5m
b3JjZWRdWzNdIHRoZSBsaW1pdCwgYnV0IGl0IHdhcyBuby1vcCBkdWUgdG8gb3RoZXIKPiBjb25z
dHJhaW50cy4gVGhpcyB2YWx1ZSBpcyBhbHNvIHVzZWQgaW4gW3N5c2xpbnV4XVs0XS4KPgo+IEFz
IHdlJ3JlIG5vdyByZWFkaW5nIHVwIHRvIDEyNyBzZWN0b3JzIG9mIDUxMiBieXRlcywgd2UgbmVl
ZCB0byBiZSBhYmxlCj4gdG8gc3RvcmUgaW4gdGhlIGNhY2hlIHVwIHRvIDY1MDI0IGJ5dGVzLiBX
aXRob3V0IHRoaXMgY2hhbmdlLCBHUlVCCj4gd291bGRuJ3QgdHJ5IHRvIHJlYWQgbW9yZSB0aGFu
IDY0IHNlY3RvcnMgYXQgb25jZQo+IChldmVuIGlmIHRoZSBsb3dlciByZWFkaW5nIGxheWVyIGFs
bG93cyBpdCkuCj4KPiBbMV06IGh0dHBzOi8vZW4ud2lraXBlZGlhLm9yZy93aWtpL0lOVF8xM0gj
SU5UXzEzaF9BSD00Mmg6X0V4dGVuZGVkX1JlYWRfU2VjdG9yc19Gcm9tX0RyaXZlCj4gWzJdOiBo
dHRwczovL3dpa2kub3NkZXYub3JnL0Rpc2tfYWNjZXNzX3VzaW5nX3RoZV9CSU9TXyhJTlRfMTNo
KSNMQkFfaW5fRXh0ZW5kZWRfTW9kZQo+IFszXTogaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9y
Zy9jZ2l0L2dydWIuZ2l0L3RyZWUvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jP2g9
Z3J1Yi0yLjEyLXJjMSNuNDMwCj4gWzRdOiBodHRwczovL3JlcG8ub3IuY3ovc3lzbGludXguZ2l0
L2Jsb2IvcmVmcy90YWdzL3N5c2xpbnV4LTYuMDM6L2NvcmUvZnMvZGlza2lvX2Jpb3MuYyNsMzQ5
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBWYWxkaWtTUyA8aWFtQHZhbGRpa3NzLm9yZy5ydT4KClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
