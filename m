Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6780BE6FE49
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 21:51:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smgqz-0007Ek-Gs; Fri, 06 Sep 2024 17:50:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1smgqw-0007EW-FK
 for grub-devel@gnu.org; Fri, 06 Sep 2024 17:50:50 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1smgqu-0008FK-KT
 for grub-devel@gnu.org; Fri, 06 Sep 2024 17:50:50 -0400
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>)
 id 1smgqp-0005IP-0k; Fri, 06 Sep 2024 23:50:43 +0200
Message-ID: <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
Date: Fri, 6 Sep 2024 23:50:36 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, pete@akeo.ie, scdbackup@gmx.net,
 adrian15sgd@gmail.com, adrian.gibanel@btactic.com
References: <20240906132914.27842-1-safinaskar@zohomail.com>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <20240906132914.27842-1-safinaskar@zohomail.com>
Received-SPF: pass client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMDYvMDkvMjAyNCBhdCAxNToxNSwgQXNrYXIgU2FmaW4gd3JvdGU6Cj4gCj4gV2hpbGUgdGVz
dGluZyB0aGlzIHNjcmlwdCBJIG5vdGljZWQgdGhpczogaWYgSSBib290IGZyb20gZGlzayAoaS4g
ZS4KPiB1c2luZyAiLWRyaXZlIiBRZW11IG9wdGlvbiksIHRoZW4gImdydWIuY2ZnIiBpcyByZWFk
IGZyb20gRVNQLCBpLiBlLgo+IEZBVC4gQnV0IGlmIEkgYm9vdCBmcm9tIENEIChpLiBlLiB1c2lu
ZyAiLWNkcm9tIiBRZW11IG9wdGlvbiksIHRoZW4KPiAiZ3J1Yi5jZmciIGlzIHJlYWQgZnJvbSBt
YWluIC5pc28gcGFydGl0aW9uLCBpLiBlLiBpc285NjYwLiBJIGRvbid0IGtub3cKPiB3aGV0aGVy
IHRoaXMgaXMgZXhwZWN0ZWQgYmVoYXZpb3Igb3IganVzdCBhIGJ1Zy4KCkkgZG8gbm90IGtub3cg
ZWl0aGVyLCBidXQgaXQgbWF0Y2hlcyBteSBwcmV2aW91cyBvYnNlcnZhdGlvbi4gV2hlbiAKYm9v
dGluZyBmcm9tIGEgRUZJIHBhcnRpdGlvbiBvbiBhIHJlZ3VsYXIgZGlzaywgdGhlbiAkcm9vdCBp
cyBzZXQgdG8gdGhlIApFRkkgcGFydGl0aW9uIChoZFgsWSkuIFdoZW4gYm9vdGluZyBmcm9tIGEg
RUZJIEVsIFRvcml0byBpbWFnZSBvbiBhIENELCAKdGhlbiAkcm9vdCBpcyBzZXQgdG8gdGhlIHdo
b2xlIENEIChjZFgpLCBhbmQgdGhlIEVsIFRvcml0byBpbWFnZSBpcyBub3QgCnZpc2libGUuCgo+
IEZBVCBpcyBjYXNlIGluc2Vuc2l0aXZlIGZyb20gR1JVQiBwb2ludCBvZiB2aWV3LiBCdXQgaXNv
OTY2MCBpcyBjYXNlCj4gc2Vuc2l0aXZlLiBTbywgdGhlIGZpbGUgKGluIGNhc2Ugb2YgQ0QgYm9v
dCkgbXVzdCBiZSBuYW1lZCBleGFjdGx5Cj4gL0VGSS9kZWJpYW4vZ3J1Yi5jZmcuIE5hbWUgL2Vm
aS9kZWJpYW4vZ3J1Yi5jZmcgd2lsbCBub3Qgd29yaywKSSBmYWNlZCBhIHNpbWlsYXIgaXNzdWUg
d2hlbiB0cnlpbmcgdG8gdXNlICRjbWRwYXRoIGluc3RlYWQgb2YgdGhlIApoYXJkY29kZWQgcHJl
Zml4IC9FRkkvZGViaWFuOyB0aGUgY2FzZSBpbiAkY21kcGF0aCBpcyB2YXJpYWJsZSBhbmQgCmRl
cGVuZHMgb24gdGhlIFVFRkkgZmlybXdhcmUgYW5kIGJvb3QgbWV0aG9kIChmcm9tIEVGSSBib290
IGVudHJ5LCAKc2VsZWN0IGJvb3QgZGV2aWNlLCBzZWxlY3QgRUZJIGZpbGUpLiBJIGhhdmUgc2Vl
biAiL0VGSS9CT09UIiBtb3N0IG9mdGVuIApidXQgYWxzbyAiL0VGSS9Cb290IiBhbmQgIi9lZmkv
Ym9vdCIuCgpPbiAwNi8wOS8yMDI0IGF0IDIwOjA5LCBUaG9tYXMgU2NobWl0dCB3cm90ZToKPgo+
IEkgY2FuIGNvbmZpcm0gdGhhdCBtYW55IGRpc3RybyBJU09zIGhhdmUgYSBjb3B5IG9mIHRoZSBm
aWxlIHRyZWUgb2YgdGhlaXIKPiBFRkkgc3lzdGVtIHBhcnRpdGlvbiBhcyBmaWxlIHRyZWUgIi9F
RkkvYm9vdCIgaW4gdGhlIElTTyA5NjYwIGZpbGVzeXN0ZW0uCj4gTm9ib2R5IHNlZW1zIHRvIGNv
bXBsYWluIGFib3V0IHRoZSBtaXhlZCBjYXNlLgo+IFRoaXMgY29weSBub3JtYWxseSBwbGF5cyBu
byByb2xlIGluIGJvb3RpbmcKCkl0IHBsYXlzIGEgcm9sZSBpbiBEZWJpYW4gSVNPaHlicmlkIGlt
YWdlcyB3aGVuIGJvb3RpbmcgZnJvbSBDRCB3aXRoIGEgCm1vbm9saXRoaWMgc2lnbmVkIEdSVUIg
aW1hZ2Ugd2hpY2ggZmV0Y2hlcyBhbiBlYXJseSBncnViLmNmZyBpbiB0aGUgRUZJIApwYXJ0aXRp
b24sIGJlY2F1c2UgR1JVQiBkb2VzIG5vdCBzZWUgdGhlIEVsIFRvcml0byBpbWFnZSBhbmQgY2Fu
IHJlYWQgCnRoZSBlYXJseSBncnViLmNmZyBvbmx5IGZyb20gdGhlIElTTyA5NjYwIGZpbGVzeXN0
ZW0uCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
