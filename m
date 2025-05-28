Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F472C5AD49
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 15:48:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKJ0e-0004H3-8I; Wed, 28 May 2025 11:48:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKJ0c-0004Gp-8l
 for grub-devel@gnu.org; Wed, 28 May 2025 11:48:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKJ0a-000870-Oy
 for grub-devel@gnu.org; Wed, 28 May 2025 11:48:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55932 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843311AblE1Pr4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 May 2025 17:47:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 May 2025 17:47:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v2 07/21] grub-install: support embedding x509 certificates
Message-ID: <20250528154755.kmxicsjhw3vlqrlq@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-8-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-8-sudhakar@linux.ibm.com>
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjhBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEZyb206IEFsYXN0YWlyIEQnU2lsdmEgPGFsYXN0YWlyQGQtc2lsdmEub3Jn
Pgo+Cj4gVG8gc3VwcG9ydCB2ZXJpZmljYXRpb24gb2YgYXBwZW5kZWQgc2lnbmF0dXJlcywgd2Ug
bmVlZCBhIHdheSB0bwo+IGVtYmVkIHRoZSBuZWNlc3NhcnkgcHVibGljIGtleXMuIEV4aXN0aW5n
IGFwcGVuZGVkIHNpZ25hdHVyZSBzY2hlbWVzCj4gaW4gdGhlIExpbnV4IGtlcm5lbCB1c2UgWC41
MDkgY2VydGlmaWNhdGVzLCBzbyBhbGxvdyBjZXJ0aWZpY2F0ZXMgdG8KPiBiZSBlbWJlZGRlZCBp
biB0aGUgZ3J1YiBjb3JlIGltYWdlIGluIHRoZSBzYW1lIHdheSBhcyBQR1Aga2V5cy4KCnMvZ3J1
Yi9HUlVCLwoKPiBTaWduZWQtb2ZmLWJ5OiBBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNp
bHZhLm9yZz4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4K
PiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0t
LQo+ICBncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgICAgfCAgMiArLQo+ICBpbmNsdWRlL2dydWIv
a2VybmVsLmggICAgICAgfCAgMiArKwo+ICBpbmNsdWRlL2dydWIvdXRpbC9pbnN0YWxsLmggfCAg
MyArKysKPiAgdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMgIHwgMTkgKysrKysrKysrKysrKysr
KysrLQo+ICB1dGlsL2dydWItbWtpbWFnZS5jICAgICAgICAgfCAxNCArKysrKysrKysrKystLQo+
ICB1dGlsL21raW1hZ2UuYyAgICAgICAgICAgICAgfCAzMyArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLS0KPiAgNiBmaWxlcyBjaGFuZ2VkLCA2NyBpbnNlcnRpb25zKCspLCA2IGRlbGV0
aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWIt
Y29yZS9jb21tYW5kcy9wZ3AuYwo+IGluZGV4IDk2MWFiZjc3NS4uZmEzZWY1Yzc1IDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5k
cy9wZ3AuYwo+IEBAIC05NDQsNyArOTQ0LDcgQEAgR1JVQl9NT0RfSU5JVChwZ3ApCj4gICAgICBn
cnViX21lbXNldCAoJnBzZXVkb19maWxlLCAwLCBzaXplb2YgKHBzZXVkb19maWxlKSk7Cj4KPiAg
ICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8KPiAtICAgIGlmIChoZWFkZXItPnR5
cGUgIT0gT0JKX1RZUEVfUFVCS0VZKQo+ICsgICAgaWYgKGhlYWRlci0+dHlwZSAhPSBPQkpfVFlQ
RV9HUEdfUFVCS0VZKQoKVGhpcyBwYXRjaCBzaG91bGQgYmUgc3BsaXQgaW50byB0d28uIE9uZSBz
aG91bGQgZG8gcmVxdWlyZWQgcmVuYW1lcyBpbgpleGlzdGluZyBjb2RlIGFuZCBhbm90aGVyIG9u
ZSBzaG91bGQgYWRkIFguNTA5IGNvZGUuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
