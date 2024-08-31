Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE0AFCA101E
	for <grub-devel@archiver.kernel.org>; Sat, 31 Aug 2024 02:50:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skEBa-0004ge-7n; Fri, 30 Aug 2024 22:49:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skEBY-0004g8-5M
 for grub-devel@gnu.org; Fri, 30 Aug 2024 22:49:56 -0400
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skEBW-00048L-Ie
 for grub-devel@gnu.org; Fri, 30 Aug 2024 22:49:55 -0400
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-6d5893cd721so569987b3.0
 for <grub-devel@gnu.org>; Fri, 30 Aug 2024 19:49:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725072593; x=1725677393; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=edx8xjggK3DLC1h7LFUX+L0hGMruUtq78Gw1W/Qg8zc=;
 b=JFwHwNrLWAaERK56nI/nBaIB0mlHCgw+fmLSIWqRh40aGHQ+1yPt3wp85Bsuzry5Z/
 HbceYSwudQQsraMd5bITsE1wKh5QBwiDtLzw/3frcNC3AMH63nNxNl5BeOSOTxqPQkt8
 DkUSHo9kxoqoWAtZ392ilIx0+a0TVmQnIKDV5rn48xyY0VupVwiYpA2YA3vrq/VEIKQW
 rmx/kzeBvsBFe6IJR+6KgZjmwy+SaSnITL4CKKG52oFsPMXH6qtk0wPlbsRdslhQJFU8
 eqiz6BBio38U3sVpwCNjyM/UPehl5K26S5Ved9dcdeHV0A3ZwpOmvppvYSoQGO1TFCA5
 Htrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725072593; x=1725677393;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=edx8xjggK3DLC1h7LFUX+L0hGMruUtq78Gw1W/Qg8zc=;
 b=oQc5WNMA+AYH9UGQB5CjX9o51ihVmQpunvRxRTRCVqnqh6F5rDHNnJwCKNG9aG6XyP
 GR4wLcu2cRrD+5SGNCvPvUAH1DGX+RNvGEvAgw6RKqqKX7v1Alqucx5TLmmAR7rZjEm+
 UecqimdyeeRbu8eKBaCaa9hlZWuuGTLrqmk5Mqtz5AT9pvow32C7W0xJUe1zHr+So+Iv
 ixlY7TDPAZA22wkCpqa1ukZQ0Tt52YrjcCFIEyiFggovj3+okCKFbg0jh36nXuX8uZ/m
 7dUzVuQf4ocafiCSwS+bDqauBiOd8FdE4dvq9EDGCK3V9eM2MSZn1cWoR0rxnwJchlde
 aoKg==
X-Gm-Message-State: AOJu0YxIfrJwdmxe/voBbdDpUPYUcx9s2BA0RGcCmhWnBiaKfQrGPr2v
 d1+egsoARB4t54p+tKBzRlovJ2U7Q6Ln4Q1mR6RUaCqWPXvIUcAhBUSvqpLmf9bOF3CsCL5bFv7
 d8BRp0OGrhk2fN8UZa8mJWCcDF5IF9f4J
X-Google-Smtp-Source: AGHT+IFu17N11diP7R52iadYqYpZnXjQzsqSiX0GTlg8W8lclL3zWNqifgiy/CRMbg+13BVGl/WspcWwjsPlx35XXTc=
X-Received: by 2002:a05:690c:88:b0:6ad:f6ae:7685 with SMTP id
 00721157ae682-6d40e6881dcmr43989257b3.20.1725072593154; Fri, 30 Aug 2024
 19:49:53 -0700 (PDT)
MIME-Version: 1.0
References: <20240831024500.155395-1-adhamilt@gmail.com>
In-Reply-To: <20240831024500.155395-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 30 Aug 2024 21:49:42 -0500
Message-ID: <CA+04=Da8jrWq6t-fLCqnXGNL2JCm7SQo2L0RodR=x0e=JQe3Ug@mail.gmail.com>
Subject: Re: [PATCH] net/net: Delete Routes for Deleted Interfaces
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x1135.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSBzZWUgSSBtZXNzZWQgdXAgdGhlIGRlc2NyaXB0aW9uIG9mIHRoZSBlbWFpbC4uLiBzb3JyeSBh
Ym91dCB0aGF0LgpGdWxsIGRlc2NyaXB0aW9uOgotLS0tLS0tLS0tCkNvcnJlY3QgaW5jb3JyZWN0
IGhhbmRsaW5nIG9mIHJvdXRlcyBiZWluZyBtYWludGFpbmVkIHdoZW4gYW4KYXNzb2NpYXRlZCBp
bnRlcmZhY2UgaXMgZGVsZXRlZC4gUHJldmlvdXNseSB0aGUgcm91dGUocykgZm9yIGFuIGludGVy
ZmFjZQpiZWluZyByZW1vdmVkIHdlcmUgbm90IGRlbGV0ZWQuIFRoaXMgcmVzdWx0ZWQgaW4gZGlz
cGxheWluZyBjb3JydXB0ZWQKb3V0cHV0IHRvIHRoZSBjb25zb2xlIGluIHRoZSBmb2xsb3dpbmcg
c2VxdWVuY2U6Cm5ldF9hZGRfYWRkcgppZjAgZW11MCAxOTIuMTY4LjEwMC4yCm5ldF9sc19yb3V0
ZXMgaWYwOmxvY2FsIDE5Mi4xNjguMTAwLjAvMjQgaWYwCm5ldF9kZWxfYWRkciBpZjAKbmV0X2xz
X3JvdXRlcyBpZjA6bG9jYWwgMTkyLjE2OC4xMDAuMC8yNCA/Pz8KLi4uCm5ldF9sc19yb3V0ZXMK
aWYwOmxvY2FsIDE5Mi4xNjguMTAwLjAvMjQgPzc/ClRoZSBmaWVsZHMgaW5jbHVkaW5nIHRoZSBx
dWVzdGlvbiBtYXJrcyBhYm92ZSB3aWxsIGNvbnRhaW4gcHNldWRvLXJhbmRvbQpkYXRhIGZyb20g
dGhlIGhlYXAgd2hpY2ggbWF5IGNoYW5nZSBvdmVyIHRpbWUuIEluIHNvbWUgY2FzZXMgdGhpcyBt
YXkKaGF2ZSByZXN1bHRlZCBpbiBjcmFzaGVzIGFzIHdlbGwgYWZ0ZXIgYSByb3V0ZSB3YXMgZGVs
ZXRlZCBhbmQgYXR0ZW1wdGVkCnRvIGJlIHVzZWQgaW4gYWN0dWFsIG5ldHdvcmsgcm91dGluZyBv
cGVyYXRpb25zLgoKV2l0aCB0aGlzIHVwZGF0ZSwgcm91dGVzIG1hcHBlZCB0byBhIGRlbGV0ZWQg
aW50ZXJmYWNlIHdpbGwgYmUgZGVsZXRlZC4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRv
biA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0tLS0tLS0tLS0tCgpPbiBGcmksIEF1ZyAzMCwgMjAy
NCBhdCA5OjQ14oCvUE0gQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+IHdyb3Rl
Ogo+Cj4gV2l0aCB0aGlzIHVwZGF0ZSwgcm91dGVzIG1hcHBlZCB0byBhIGRlbGV0ZWQgaW50ZXJm
YWNlIHdpbGwgYmUgZGVsZXRlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8
YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbmV0L25ldC5jIHwgMTcgKysr
KysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKykKPgo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0L25ldC5jIGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwo+IGlu
ZGV4IDhjYWQ0ZmI2ZC4uNTFlMGRkMzEyIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9uZXQvbmV0
LmMKPiArKysgYi9ncnViLWNvcmUvbmV0L25ldC5jCj4gQEAgLTcxOCw2ICs3MTgsMjMgQEAgZ3J1
Yl9jbWRfZGVsYWRkciAoc3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwKPiAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywKPiAgICAgICAg
ICAgICAgICAgICAgICAgIE5fKCJ5b3UgY2FuJ3QgZGVsZXRlIHRoaXMgYWRkcmVzcyIpKTsKPgo+
ICsgIHN0cnVjdCBncnViX25ldF9yb3V0ZSAqcm91dGU7Cj4gKyAgc3RydWN0IGdydWJfbmV0X3Jv
dXRlICoqcHJldjsKPiArCj4gKyAgLyogUmVtb3ZlIGFueSBleGlzdGluZyByb3V0ZXMgdXNpbmcg
dGhpcyBpbnRlcmZhY2UuICovCj4gKyAgZm9yIChwcmV2ID0gJmdydWJfbmV0X3JvdXRlcywgcm91
dGUgPSAqcHJldjsgcm91dGU7Cj4gKyAgICAgICBwcmV2ID0gJigoKnByZXYpLT5uZXh0KSwgcm91
dGUgPSAqcHJldikKPiArICAgIHsKPiArICAgICAgaWYgKGdydWJfc3RyY21wIChyb3V0ZS0+aW50
ZXJmYWNlLT5uYW1lLCBpbnRlci0+bmFtZSkgPT0gMCkKPiArICAgICAgICB7Cj4gKyAgICAgICAg
ICAqcHJldiA9IHJvdXRlLT5uZXh0Owo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChyb3V0ZS0+bmFt
ZSk7Cj4gKyAgICAgICAgICBncnViX2ZyZWUgKHJvdXRlKTsKPiArICAgICAgICAgIGlmICgqcHJl
diA9PSBOVUxMKQo+ICsgICAgICAgICAgICBicmVhazsKPiArICAgICAgICB9Cj4gKyAgICB9Cj4g
Kwo+ICAgIGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlX3VucmVnaXN0ZXIgKGludGVy
KTsKPiAgICBncnViX2ZyZWUgKGludGVyLT5uYW1lKTsKPiAgICBncnViX2ZyZWUgKGludGVyKTsK
PiAtLQo+IDIuMzkuMgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
