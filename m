Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90D87CCF9E3
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 14:29:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCfH2-00073W-LC; Sat, 25 Oct 2025 10:29:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCfGw-00070q-4m
 for grub-devel@gnu.org; Sat, 25 Oct 2025 10:29:35 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCfGu-0000Lo-9G
 for grub-devel@gnu.org; Sat, 25 Oct 2025 10:29:33 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b3f5e0e2bf7so693390566b.3
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 07:29:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761402570; x=1762007370; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ccNWLI/vDaElS8E0THErIrmVRtiOevfjwlMYpxqVqq0=;
 b=f6C8vQmhdL0pZLRFzRs22n2VDmJ1cDAJYfcQdkRyLRcfze0NMbq0jFGq70H1GGZhNC
 t1RZhTKgSOq4KLMKQyxhBdZgbym8hJ8h0Kfvze5Nq/SYv9FNRhqP6LnR3B3giSoUIfie
 Fx05dVRjfGHIuxJAXXMXd/TxuFQpq1ijIoE4vipDocqo0uG1o8hACjiLQhTK4FAH59jf
 JQGY4+gPVpkUPMPjOo3Y1AqUoMobflXVN7EmlPUP5IUIcRAW+D8e0lslOBGJ5tl8Q8ZO
 ajdXQUZhptB+arZ1XL95Cbf1okRz3vD/5OxwVMIHc9OSaC1M2DSxxfTWB6mgE8Z+/nlb
 u2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761402570; x=1762007370;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ccNWLI/vDaElS8E0THErIrmVRtiOevfjwlMYpxqVqq0=;
 b=bUmVqbhvR3zBq6NJA79QNVj/ropb4Nr3v4Ee7NNy3t9qULE/p94FlxmB+6VobpoTfA
 chXuw/DRzXf9/fvQp5sjj9/PHCQvi6006wKzLZoNt1XGS67ltMJP8xzniv1eiJ8PrN7h
 SbzUM2FA9OsT8oGlj53asqsxu2jZiX+3cknAQJlSKtO1fm2Hh5OeMeXEJkeVzJL6x6YL
 aMh9hEK5UFKMxVh5ZazgBcAXtFiqjopwwENwOdiWpnLYulA5cYMrvbXUcYPTIWoqQMoY
 oQYJLQVAwtpqClJZuct3Jz7ovkFRUMUlMFX6ho7d6CyyATJCXiEH5Su62nriys5qy4vf
 qXjA==
X-Gm-Message-State: AOJu0Yx3BGqZgqOMhaG4MzreJflkvSPFPUUH4TeANsAmILDM+hHZipUo
 5FAw3PdxBYmX6mt0a+hgUBnjuQmOwRVZ6DDtEeTE7vZmviIsGIB/v8oQYlAvAY6+vlJsWvtBkCN
 faRSpHgRK4ZaZYzQbaG8wmwXHY+sycuutKTnU5gY=
X-Gm-Gg: ASbGncsfMohy3aiJljBlEf5fQfeEhOHqqzJqQFayhiYn8NNOemBxrIpxbM2f4Hahti+
 hE8PzRRXBsNaxtiz26JDEFA8haV3IdhfhVpkDNB8DI75y0Yg4pRvMjZa4AyDiJNEpsitXfp6Kuy
 xnF4tFJ1+RF6xCCZlZJMWOmbgAy4XtAO1hZrVwF2G3ao6/sO7sscHmqvwOobQF6fkT6PvMd4xG4
 7Rs8wr92JiImPzbfQmi81wTUryIPdBRH9spxe/HGef+lSJAJYyW982PZostkh9+bmtcr74=
X-Google-Smtp-Source: AGHT+IHnboj4JxjBCKWKCGnT5cwZnFSyJ9dDeUAQpdecTBXTGeJ5+2bOJuA+S5uWSyd9VAaeHZmzaLwS8DsywP6aHPY=
X-Received: by 2002:a17:907:9701:b0:b6d:7124:3d8f with SMTP id
 a640c23a62f3a-b6d71243e63mr610415666b.6.1761402570033; Sat, 25 Oct 2025
 07:29:30 -0700 (PDT)
MIME-Version: 1.0
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
 <20251024205632.15108-4-daniel.kiper@oracle.com>
 <CA+04=DbMJ-sCnbbfEgRZo1D=S-JwQqu1JguVx5_XwyvBHcT3VA@mail.gmail.com>
In-Reply-To: <CA+04=DbMJ-sCnbbfEgRZo1D=S-JwQqu1JguVx5_XwyvBHcT3VA@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 25 Oct 2025 09:29:18 -0500
X-Gm-Features: AWmQ_bnYbsodON3-Mo16TaHEf8pWAvOOGlpV7H-MtvjqkqwLQAuZknyZIDchUgw
Message-ID: <CA+04=DZL2Kptz2_44UQhh3zv6aryhyECA5zKjW26-=NFut0KAQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] build: Add appended signatures header file to
 EXTRA_DIST
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SSBkaWQgc29tZSBtb3JlIGludmVzdGlnYXRpb24gb24gdGhlc2UgYW5kIGZvdW5kIHRoZSBmb2xs
b3dpbmc6CgpncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL3RwbTJrZXkuYXNu
CiAgIC0gU2VlbXMgb25seSByZXF1aXJlZCBpZiBtYW51YWxseSByZWdlbmVyYXRpbmcgZmlsZQpn
cnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL3RwbTJrZXlfYXNuMV90YWIuYyBi
dXQgbWF5IGJlCmhlbHBmdWwgdG8gaW5jbHVkZSBmb3IgcmVmZXJlbmNlIG9yIGlmIHNvbWVvbmUg
d2FudHMgdG8gY2hhbmdlIGl0IGZvcgpzb21lIHJlYXNvbi4gSSB3aWxsIHNlbmQgYSBwYXRjaCB0
byBpbmNsdWRlIGl0LgoKZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGk6IGVjLmMKZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGk6IGVjLWVkMjU1MTkuYwpncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1ncnViL21waTogZWMtaHctczM5MHguYwpncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL21waTogZWMtbmlzdC5jCmdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjOiBj
b250ZXh0LmMKZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6IGdlbi1ub3RlLWludGVn
cml0eS5zaApncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYzogaHdmLWFybS5jCmdydWIt
Y29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjOiBod2YtcHBjLmMKZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtZ3J1Yi9zcmM6IGh3Zi1zMzkweC5jCmdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
c3JjOiBod2YteDg2LmMKZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6IG1waWNhbGMu
YwogIC0gVGhlc2UgZG9uJ3Qgc2VlbSB0byBiZSBuZWVkZWQgaW4gdGhlIGRpc3QgYXJjaGl2ZSwg
YnVpbGRpbmcgZnJvbQpnaXQgc291cmNlIGFuZCBkaXN0IHJlc3VsdHMgaW4gdGhlIHNhbWUgb3V0
cHV0IGVpdGhlciB3YXkuCmdydWItY29yZS90ZXN0czogY21kbGluZV9jYXRfdGVzdC5jCmdydWIt
Y29yZS90ZXN0czogZ2Z4dGVybV9tZW51LmMKIC0gVGhlc2UgdGVzdHMgYXJlIGRpc2FibGVkIHNv
IG1ha2Ugc2Vuc2UgdGhleSBhcmVuJ3QgaW5jbHVkZWQuCgpNQUlOVEFJTkVSUwpTRUNVUklUWQog
LSBUaGVzZSBtYXkgYmUgd29ydGggaW5jbHVkaW5nLCBJJ2xsIHN1Ym1pdCBhIHBhdGNoIHRoYXQg
YWRkcyB0aGVtCmZvciBjb25zaWRlcmF0aW9uLgoudHJhdmlzLnltbAogLSBJIGd1ZXNzIHRoaXMg
d2FzIGludGVuZGVkIGZvciBhIENJIHByb2Nlc3MgYnV0IG1heSBub3QgYmUgYWN0dWFsbHkKdXNl
ZCBhbnl3aGVyZSBjdXJyZW50bHkuCgpJIGFsc28gZm91bmQgdGhlIG5ldyB6c3RkIHRlc3QgZmls
ZXMgbmVlZCB0byBiZSBhZGRlZCBzbyB3aWxsIHNlbmQgYQpwYXRjaCBmb3IgdGhvc2UgdG9vLgoK
SW4gc3VtbWFyeSwgdGhpcyBsb29rcyBnb29kIHRvIG1lLCBJJ2xsIHNlbmQgYSBwYXRjaCBmb3Ig
b3RoZXIgcG9zc2libGUgdXBkYXRlcy4KClJldmlld2VkLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFk
aGFtaWx0QGdtYWlsLmNvbT4KClRoYW5rcywKQW5kcmV3CgoKCk9uIEZyaSwgT2N0IDI0LCAyMDI1
IGF0IDU6NTDigK9QTSBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4gd3JvdGU6
Cj4KPiBIZWxsbywKPgo+IEkgbm90aWNlIHRoYXQgdGhlc2UgZmlsZXMgYXJlbid0IGluIHRoZSBk
aXN0IGFyY2hpdmUgY3VycmVudGx5LCBzaG91bGQKPiB0aGV5IGJlIGFkZGVkIHRvbz8KPgo+IGdy
dWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvdHBtMmtleS5hc24KPiBncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1ncnViL21waTogZWMuYwo+IGdydWItY29yZS9saWIvbGliZ2NyeXB0
LWdydWIvbXBpOiBlYy1lZDI1NTE5LmMKPiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21w
aTogZWMtaHctczM5MHguYwo+IGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpOiBlYy1u
aXN0LmMKPiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYzogY29udGV4dC5jCj4gZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6IGdlbi1ub3RlLWludGVncml0eS5zaAo+IGdy
dWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjOiBod2YtYXJtLmMKPiBncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1ncnViL3NyYzogaHdmLXBwYy5jCj4gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9zcmM6IGh3Zi1zMzkweC5jCj4gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6
IGh3Zi14ODYuYwo+IGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjOiBtcGljYWxjLmMK
PiBncnViLWNvcmUvdGVzdHM6IGNtZGxpbmVfY2F0X3Rlc3QuYwo+IGdydWItY29yZS90ZXN0czog
Z2Z4dGVybV9tZW51LmMKPgo+IFRoZXNlIEkgd2Fzbid0IHN1cmUgaWYgaXQgd2FzIGludGVudGlv
bmFsIHRvIGxlYXZlIHRoZW0gb3V0Pwo+IE1BSU5UQUlORVJTCj4gU0VDVVJJVFkKPiAudHJhdmlz
LnltbAo+Cj4gVGhhbmtzLAo+IEFuZHJldwo+Cj4gT24gRnJpLCBPY3QgMjQsIDIwMjUgYXQgMzo1
OOKAr1BNIERhbmllbCBLaXBlciB2aWEgR3J1Yi1kZXZlbAo+IDxncnViLWRldmVsQGdudS5vcmc+
IHdyb3RlOgo+ID4KPiA+IFRoaXMgZmlsZSB3YXMgbm90IGFkZGVkIHRvIEVYVFJBX0RJU1QgZHVy
aW5nIHRoZSBhcHBlbmRlZCBzaWduYXR1cmVzIG1lcmdlLgo+ID4KPiA+IEZpeGVzOiAzZTRmZjZm
ZmIgKGFwcGVuZGVkIHNpZ25hdHVyZXM6IFBhcnNlIEFTTjEgbm9kZSkKPiA+Cj4gPiBTaWduZWQt
b2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gLS0tCj4g
PiAgY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMiArKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1k
aXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0Cj4gPiBpbmRleCA4NDZkNDUzNDEuLmRjYjBi
ZWQwNyAxMDA2NDQKPiA+IC0tLSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+ID4gKysrIGIv
Y29uZi9NYWtlZmlsZS5leHRyYS1kaXN0Cj4gPiBAQCAtNzYsNiArNzYsOCBAQCBFWFRSQV9ESVNU
ICs9IGdydWItY29yZS90ZXN0cy9hc24xL2FzbjFfdGVzdC5oCj4gPiAgRVhUUkFfRElTVCArPSAk
KHNoZWxsIGZpbmQgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cyAtbmFt
ZSAnKi5oJykKPiA+ICBFWFRSQV9ESVNUICs9ICQoc2hlbGwgZmluZCAkKHRvcF9zcmNkaXIpL2dy
dWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IgLW5hbWUgJyouaCcpCj4gPgo+ID4g
K0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmgKPiA+ICsKPiA+ICBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvTHptYURlYy5jCj4gPgo+
ID4gIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2ZzL2NwaW9fY29tbW9uLmMKPiA+IC0tCj4gPiAy
LjExLjAKPiA+Cj4gPgo+ID4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiA+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gPiBHcnViLWRldmVsQGdudS5v
cmcKPiA+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
