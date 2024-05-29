Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E062FC25B75
	for <grub-devel@archiver.kernel.org>; Wed, 29 May 2024 15:03:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCKpL-0008IP-Hq; Wed, 29 May 2024 11:02:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sCKpI-0008ET-J4
 for grub-devel@gnu.org; Wed, 29 May 2024 11:02:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sCKpD-00057n-FH
 for grub-devel@gnu.org; Wed, 29 May 2024 11:02:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46810 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S79165AbkE2PCq (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 May 2024 17:02:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 May 2024 17:02:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 5/5] keccak: Disable acceleration with SSE asm
Message-ID: <20240529150245.27wczqlwmvmb36dc@tomti.i.net-space.pl>
References: <20240524173007.988-1-phcoder@gmail.com>
 <20240524173007.988-5-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240524173007.988-5-phcoder@gmail.com>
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

U2FtZSBjb21tZW50cyBhcyBmb3IgZWFybGllciBwYXRjaGVzLi4uCgpUaGFuayB5b3UgZm9yIG1v
dmluZyB0aGlzIHRvIHNlcGFyYXRlIHBhdGNoLgoKT24gRnJpLCBNYXkgMjQsIDIwMjQgYXQgMDg6
MzA6MDZQTSArMDMwMCwgVmxhZGltaXIgU2VyYmluZW5rbyB3cm90ZToKPiAtLS0KPiAgLi4uL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLmRpZmYgIHwgMTkgKysrKysrKysrKysr
KysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUgbW9k
ZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLmRp
ZmYKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAyX2tl
Y2Nha19zc2UuZGlmZiBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2Fr
X3NzZS5kaWZmCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAuLjk4MGVi
YjJiNwo+IC0tLSAvZGV2L251bGwKPiArKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRj
aGVzLzAyX2tlY2Nha19zc2UuZGlmZgo+IEBAIC0wLDAgKzEsMTkgQEAKPiArY29tbWl0IGIwY2Yw
NjI3MWRhNWZlMjAzNjA5NTNhNTNhNDdjNjlkYTg5NjY5Y2QKPiArQXV0aG9yOiBWbGFkaW1pciBT
ZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiArRGF0ZTogICBTdW4gQXByIDcgMDY6MzM6
MTEgMjAyNCArMDMwMAo+ICsKPiArICAgIGtlY2NhazogRGlzYWJsZSBhY2NlbGVyYXRpb24gd2l0
aCBTU0UgYXNtCgpDb3VsZCB5b3UgZXhwbGFpbiBpbiB0aGUgY29tbWl0IG1lc3NhZ2UgaGVyZSBh
bmQgYWJvdmUgd2h5IHRoaXMgY2hhbmdlCmlzIG5lZWRlZD8KCj4gK2RpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMgYi9ncnViLWNvcmUvbGliL2xpYmdj
cnlwdC9jaXBoZXIva2VjY2FrLmMKPiAraW5kZXggMTFlNjRiM2U3Li44YjU3MDI2M2IgMTAwNjQ0
Cj4gKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYwo+ICsrKysg
Yi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMKPiArQEAgLTI1MSw3ICsy
NTEsNyBAQCBrZWNjYWtfYWJzb3JiX2xhbmUzMmJpKHUzMiAqbGFuZSwgdTMyIHgwLCB1MzIgeDEp
Cj4gKyAvKiBDb25zdHJ1Y3QgZ2VuZXJpYyA2NC1iaXQgaW1wbGVtZW50YXRpb24uICovCj4gKyAj
aWZkZWYgVVNFXzY0QklUCj4gKwo+ICstI2lmIF9fR05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4
Nl82NF9fKQo+ICsrI2lmIF9fR05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4Nl82NF9fKSAmJiAw
Cj4gKwo+ICsgc3RhdGljIGlubGluZSB2b2lkIGFic29yYl9sYW5lczY0XzgodTY0ICpkc3QsIGNv
bnN0IGJ5dGUgKmluKQo+ICsgewoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
