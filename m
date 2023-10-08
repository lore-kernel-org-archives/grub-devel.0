Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F794E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:04:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUOB-0007KG-EW; Sun, 08 Oct 2023 10:04:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUO9-0007Jv-UG
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:04:10 -0400
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUO7-0002Ys-Fl
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:04:08 -0400
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-1c364fb8a4cso31928855ad.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:04:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773845; x=1697378645; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=pL6Uf8K0Z7UP+dySHOT/daJZBM1OY+7TbJRBPSOBRU8=;
 b=X4RqF4VHkxEj8R/Dz68vu65jV+M/wlq7AMxaDcDC/Iq5gTU97ZQyKP8iw95oCnqpAN
 23VgvZc1CwknWzZzws9P7z3Ox3PuWbSTtVlx+xhbljqa2oDFaKxrf0nswhRPS5R0eWG6
 Yf7LTck6GAN9LNm8FSMObVydjFSMHbX9Y876weVprpc4U8fMNm06+144nWxwHq1+jo1o
 nMxJFe+IWKIm6t3wZYZ8ytYtu7b7WeoxIuRlLdlSBg/S4lVkl7Vy0jRaI28pnIj0D2He
 L6i8EmmxRTTnVKpmV/R4QcZ8LOl1S3HfKX8hOriI7gGECcfzEgeoEnE0hKMbt2SMFMQV
 R51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773845; x=1697378645;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=pL6Uf8K0Z7UP+dySHOT/daJZBM1OY+7TbJRBPSOBRU8=;
 b=XXqWKH9AQcDkW2Rc64LSUqOyzpNrZo46SM4kk29htsMx/dL3Rdj+QTTne4ZKgdAxpH
 UUm1UOdpuFJqiRks8hi9KdqWHiJwVGhA2rcNot1ClczB/II4WxgZ92QiIO6ysAK/tQwM
 AwPC1TnG+R55hI/yeE27NFrg0gTJ9mGb2UsP0SSpPKht19qkGwkZDg47/H4mVxcBDbu8
 8Bd475KCL9LlroXkEeAxUhTVyw+shHFC9Wfc/rot/dQGctk9nxvqb7/nISkZXfMI93Z3
 kAwvzyS5V7RoPKObFG5RIticypDa5fRSi0VMNwmVtwzgINz5xp1TOitLAvWmMxO5gDkn
 xlAQ==
X-Gm-Message-State: AOJu0YzRWxiVz2Oop8McoD4JrpChXUtwXVf+2oXoo/2HX5FJ/WBD8Ur7
 JkCUOI6AFF+HkuP5IFzXcIr2j4rjpHH4kUSxslPnnhGWn425pg==
X-Google-Smtp-Source: AGHT+IFNkZmQGldg8WVt7B/9iNmKXCzJuTFFbraPdI3Z0vFjenRa+vBEtDI7oQZ1M4P4QUxRN9+HSdUFrYPO8vcv82U=
X-Received: by 2002:a17:90a:9dc2:b0:268:ef84:b0cd with SMTP id
 x2-20020a17090a9dc200b00268ef84b0cdmr11664208pjv.18.1696773845351; Sun, 08
 Oct 2023 07:04:05 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:03:52 +0200
Message-ID: <CAEaD8JPW8jET=7Yk92VzF5aVsSXMZKWyA+5d1y3b=BBJ6V8Z_g@mail.gmail.com>
Subject: [PATCH 13/13] mm: Use %x and a case for displaying sizeof.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000511685060734f206"
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000511685060734f206
Content-Type: multipart/alternative; boundary="000000000000511683060734f204"

--000000000000511683060734f204
Content-Type: text/plain; charset="UTF-8"



--000000000000511683060734f204
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000511683060734f204--

--000000000000511685060734f206
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0013-mm-Use-x-and-a-case-for-displaying-sizeof.patch"
Content-Disposition: attachment; 
	filename="0013-mm-Use-x-and-a-case-for-displaying-sizeof.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f99f8b071816bd1>
X-Attachment-Id: 18b0f99f8b071816bd1

RnJvbSAxNmU4ODkzMDhjMzM1YWFhNGM1NGJhMDcyNGI2NTVjZmZhMmVkODUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAxMzozNzo0MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTMvMTNdIG1tOiBVc2UgJXggYW5kIGEgY2FzZSBmb3IgZGlzcGxheWluZyBzaXplb2YuCgpUaGVy
ZSBpcyBzb21lIHZhcmlhbmNlIGluIGhvdyBjb21waWxlciB0cmVhdCBzaXplb2YgZXNwZWNpYWxs
eSBvbgozMi1iaXQgcGxhdGZvcm1zIHdoZXJlIGl0IGNhbiBiZSBuYXR1cmFsbHkgZWl0aGVyIGlu
dCBvciBsb25nLgpFeHBsaWNpdCBjYXN0IHNvbHZlcyB0aGUgaXNzdWUKLS0tCiBncnViLWNvcmUv
a2Vybi9tbS5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21tLmMgYi9ncnViLWNvcmUv
a2Vybi9tbS5jCmluZGV4IDc5MmFiMGE4My4uMmJhMGMxODRlIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUva2Vybi9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL21tLmMKQEAgLTIzOCw4ICsyMzgsOCBA
QCBncnViX21tX2luaXRfcmVnaW9uICh2b2lkICphZGRyLCBncnViX3NpemVfdCBzaXplKQogICAg
ICAgICogICB8PHEgcmVnaW9uPnwtcS0+cG9zdF9zaXplLXwtLS0tc2l6ZS0tLS0tfAogICAgICAg
ICovCiAgICAgICBncnViX2RwcmludGYgKCJyZWdpb25zIiwgIkNhbiB3ZSBleHRlbmQgaW50byBy
ZWdpb24gYmVsb3c/IgotICAgICAgICAgICAgICAgICAgICAiICVwICsgJSIgUFJJeEdSVUJfU0la
RSAiICsgJSIgUFJJeEdSVUJfU0laRSAiICsgJSIgUFJJeEdSVUJfU0laRSAiID89PyAlcFxuIiwK
LSAgICAgICAgICAgICAgICAgICAgKGdydWJfdWludDhfdCAqKSBxLCBzaXplb2YoKnEpLCBxLT5z
aXplLCBxLT5wb3N0X3NpemUsIChncnViX3VpbnQ4X3QgKikgYWRkcik7CisgICAgICAgICAgICAg
ICAgICAgICIgJXAgKyAleCArICUiIFBSSXhHUlVCX1NJWkUgIiArICUiIFBSSXhHUlVCX1NJWkUg
IiA/PT8gJXBcbiIsCisgICAgICAgICAgICAgICAgICAgIChncnViX3VpbnQ4X3QgKikgcSwgKGlu
dCkgc2l6ZW9mKCpxKSwgcS0+c2l6ZSwgcS0+cG9zdF9zaXplLCAoZ3J1Yl91aW50OF90ICopIGFk
ZHIpOwogICAgICAgaWYgKChncnViX3VpbnQ4X3QgKikgcSArIHNpemVvZiAoKnEpICsgcS0+c2l6
ZSArIHEtPnBvc3Rfc2l6ZSA9PQogCSAgKGdydWJfdWludDhfdCAqKSBhZGRyKQogCXsKLS0gCjIu
NDIuMAoK
--000000000000511685060734f206
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000511685060734f206--

