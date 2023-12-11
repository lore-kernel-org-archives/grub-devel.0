Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DA9FC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:46:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWIu-0007Dp-JO; Sun, 10 Dec 2023 21:45:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWIs-00077L-OD
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:45:54 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWIr-0007SR-3T
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:45:54 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-5dd3affae03so38863677b3.1
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262751; x=1702867551; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+avlKGcbL91vBDyN02USR7kE8MyquCkuyCMv6eLH0UM=;
 b=RbZJF58aAqwns6evgS1x/QP1ECbpHrrW7fNdFJo3BWSv+5A36b3FCTB6+LnprxA+c7
 aGIwz/mTpHFRGtFGoqGxjK/WxExN2xmMH+pJC2id62dGJvL7gtrMbFSUZ4VFMrEeXzMN
 aTAviXLpu27LEj068LfaOKbS/SE5y0d3tLAVSMyM16V9XwFcfDVqZCQMXAJtIk4u8qk7
 8AKAIHdBJ8NMe6O1qsv2e4HNC9GMkmgYQ7A6m1dQzSZuOfWWuSDDOyvoUfXmvzt5FfLe
 l8FEFgrF39mSE5MBDRstRG6WzICb7oLqAMMA0yFKIHNDOz34vMLypkJbQFFsmUIyxfjC
 O5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262751; x=1702867551;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=+avlKGcbL91vBDyN02USR7kE8MyquCkuyCMv6eLH0UM=;
 b=r9D2zQAi3b5gvGL3+jKwICvnVuhZizFXTK7Je29RKVT8um5LpCOaG8Rm+UJkMe4Gms
 lhd/E0aErTWi3KOUNI5A2cHMhJVS6f/LZlpHmqUITM1MnSnLrO94Y6AAd4hGIpqkemiY
 aXTcjcSWav8S+6ntwovIXz/n02oEe6sgmFZqwB/JtUD8O8bm1i7ZeyPXNmFCEiiOCQfX
 tDv5T7q1drROGMBp1inMLvYrVOITzutPhqWfdaHfaYRl2qQ1k0qlDI2Tueo7XBzrY+XW
 7SKrG5TNgL2ZclC3w+BeUJVT4nLgRKbk72oQbRux+U5kdz7PMGXQtfEpUlnVZI8ROPTE
 hM4A==
X-Gm-Message-State: AOJu0Yw1FfCWIelsWdwg2tzOsAOs2TzGa1Ijv9nuh4aHRMdkT3hY4ZPh
 ScfRBU1Vh+lL12H1h2rAzbWIiOA4bx7x2YfTDreFUM7ooK9k4TVT
X-Google-Smtp-Source: AGHT+IE0I0Mt7SOz6oEyIRQ83CDxA34QPtF4pNred8Dn+lo+Q8YTu46uUImOEQ8K5BhD75iT4Yry4h3Jq4IGCbdlveI=
X-Received: by 2002:a5b:f81:0:b0:db5:41fe:30c with SMTP id
 q1-20020a5b0f81000000b00db541fe030cmr1914982ybh.64.1702262751313; 
 Sun, 10 Dec 2023 18:45:51 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:45:39 +0100
Message-ID: <CAEaD8JPwyLA9kuVfMrMTPG=_S06wnipng59gUqfC1BmMT_gNtg@mail.gmail.com>
Subject: [PATCH 14/14] mm: Use %x and a case for displaying sizeof.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009c32ae060c32ee90"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=phcoder@gmail.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000009c32ae060c32ee90
Content-Type: text/plain; charset="UTF-8"

There is some variance in how compiler treat sizeof especially on
32-bit platforms where it can be naturally either int or long.
Explicit cast solves the issue

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--0000000000009c32ae060c32ee90
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0014-mm-Use-x-and-a-case-for-displaying-sizeof.patch"
Content-Disposition: attachment; 
	filename="0014-mm-Use-x-and-a-case-for-displaying-sizeof.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0ba6di0>
X-Attachment-Id: f_lq0ba6di0

RnJvbSAzZTczOGNiOTllYjE1ZjJjZmE5ZDVjN2RjODg3ZDI4NjkxNDNhNjllIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAxMzozNzo0MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTQvMTRdIG1tOiBVc2UgJXggYW5kIGEgY2FzZSBmb3IgZGlzcGxheWluZyBzaXplb2YuCgpUaGVy
ZSBpcyBzb21lIHZhcmlhbmNlIGluIGhvdyBjb21waWxlciB0cmVhdCBzaXplb2YgZXNwZWNpYWxs
eSBvbgozMi1iaXQgcGxhdGZvcm1zIHdoZXJlIGl0IGNhbiBiZSBuYXR1cmFsbHkgZWl0aGVyIGlu
dCBvciBsb25nLgpFeHBsaWNpdCBjYXN0IHNvbHZlcyB0aGUgaXNzdWUKClNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9r
ZXJuL21tLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbW0uYyBiL2dydWItY29yZS9r
ZXJuL21tLmMKaW5kZXggNzkyYWIwYTgzLi4yYmEwYzE4NGUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9rZXJuL21tLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbW0uYwpAQCAtMjM4LDggKzIzOCw4IEBA
IGdydWJfbW1faW5pdF9yZWdpb24gKHZvaWQgKmFkZHIsIGdydWJfc2l6ZV90IHNpemUpCiAgICAg
ICAgKiAgIHw8cSByZWdpb24+fC1xLT5wb3N0X3NpemUtfC0tLS1zaXplLS0tLS18CiAgICAgICAg
Ki8KICAgICAgIGdydWJfZHByaW50ZiAoInJlZ2lvbnMiLCAiQ2FuIHdlIGV4dGVuZCBpbnRvIHJl
Z2lvbiBiZWxvdz8iCi0gICAgICAgICAgICAgICAgICAgICIgJXAgKyAlIiBQUkl4R1JVQl9TSVpF
ICIgKyAlIiBQUkl4R1JVQl9TSVpFICIgKyAlIiBQUkl4R1JVQl9TSVpFICIgPz0/ICVwXG4iLAot
ICAgICAgICAgICAgICAgICAgICAoZ3J1Yl91aW50OF90ICopIHEsIHNpemVvZigqcSksIHEtPnNp
emUsIHEtPnBvc3Rfc2l6ZSwgKGdydWJfdWludDhfdCAqKSBhZGRyKTsKKyAgICAgICAgICAgICAg
ICAgICAgIiAlcCArICV4ICsgJSIgUFJJeEdSVUJfU0laRSAiICsgJSIgUFJJeEdSVUJfU0laRSAi
ID89PyAlcFxuIiwKKyAgICAgICAgICAgICAgICAgICAgKGdydWJfdWludDhfdCAqKSBxLCAoaW50
KSBzaXplb2YoKnEpLCBxLT5zaXplLCBxLT5wb3N0X3NpemUsIChncnViX3VpbnQ4X3QgKikgYWRk
cik7CiAgICAgICBpZiAoKGdydWJfdWludDhfdCAqKSBxICsgc2l6ZW9mICgqcSkgKyBxLT5zaXpl
ICsgcS0+cG9zdF9zaXplID09CiAJICAoZ3J1Yl91aW50OF90ICopIGFkZHIpCiAJewotLSAKMi4z
OS4yCgo=
--0000000000009c32ae060c32ee90
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000009c32ae060c32ee90--

