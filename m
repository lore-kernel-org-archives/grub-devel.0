Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDFA7CD4F4C
	for <grub-devel@archiver.kernel.org>; Sun,  8 Sep 2024 15:47:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1snK7W-0004GC-HB; Sun, 08 Sep 2024 11:46:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1snK7S-0004Dj-Ai
 for grub-devel@gnu.org; Sun, 08 Sep 2024 11:46:30 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1snK7Q-0005Z0-Lx
 for grub-devel@gnu.org; Sun, 08 Sep 2024 11:46:30 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2f75d044201so9461091fa.0
 for <grub-devel@gnu.org>; Sun, 08 Sep 2024 08:46:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725810387; x=1726415187; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oZfhuSMyMd4ezoAcDNhSbCVOAIFQjhPsU61/7GyUnSQ=;
 b=kLVRuGIFwjhGvvLWB5arC+9UNe9IsB3UE9Yz0DG7utzsLly21zSyhcZfoOquavCpMJ
 8Ca+Wmii0ubwbE8oHfiHNMUs74GCDCP7vuWq3dl4GHl266feaTYWkDDyElRMd5YIQ/f+
 mjPsTxWzkNHosvWQ0PrW6CcTSrfVJqXJB+4ue1pWvSi7s5Kz8G4YT2vvMU3djuIJApLg
 mV4Bcd1lcvoeSWU1dV3NYvXcAbyvmfAk8PrUVMrsdnYLtSMLHw67uqVex7ZGvvQPgFRz
 AI5hjXysl/jcofIQAPqVVkdQrE7hCSIPwAXQekxu7gX2M1roQK2RsoI0kDlcrjo+CNzH
 cJKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725810387; x=1726415187;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oZfhuSMyMd4ezoAcDNhSbCVOAIFQjhPsU61/7GyUnSQ=;
 b=YJT+jjtbEG+CRHp9LjB2tkHumCPhBOXKgXxdMmD7i2/o9GzWkgepjxbBduvv/qjEZv
 Jo/52sfd7GljYigK69TSikF+UjdJEwzWafPUBKU1FoLLw0cFIjZnViqz8o7z+5K7YHfS
 J5fSJYs6l+Q8iNR/b6NEDmuUs63JjrKZV1rKJnuRnBUDr22WDM/tr1MTkwSZAYQ7faq3
 C3asWtZxJ7cvJVzwkoYF+4lDVOYs8ZR/PF24505Xn4TWH7c1SEDcMdR1N8I9Da4o2MTB
 KTM/g+M4YrAAnUx358ZBKtNYEO6/z6OtOcfhYZsLyy5Z6BLKYlPrac7IriROg4/GTYVK
 C+/A==
X-Gm-Message-State: AOJu0YxIGchcws0BAnv+BlOD6J64r3ohQ2qlPTqtu4DSgKmfvZX5OoRb
 +0jXkdl049Sq/oyiBDNEnwBiIaPlG+YuP854S26prf1qXLJ+d2dJl/nHb2BxHSmrFwDPrvPMJBB
 iwtCkViWNoTCObqCusmr4rrBIlbXvTpPo
X-Google-Smtp-Source: AGHT+IGOItUOlY+99Mf4NSN89hQcqqfocWCGW4Tcfr9pvKNsbyTOR/ZS0NamlJLkBzNK0G+X7TxL6n5RYLFUdXJsKMA=
X-Received: by 2002:a2e:a99e:0:b0:2f7:6371:6c5a with SMTP id
 38308e7fff4ca-2f763716e79mr6926661fa.16.1725810386810; Sun, 08 Sep 2024
 08:46:26 -0700 (PDT)
MIME-Version: 1.0
References: <20240903172934.26772-1-phcoder@gmail.com>
 <20240905125346.dolxv5pslkywfwtz@tomti.i.net-space.pl>
In-Reply-To: <20240905125346.dolxv5pslkywfwtz@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Sep 2024 18:46:14 +0300
Message-ID: <CAEaD8JMRYBHGTmsQ2a8u6XGwpLpNDoXwPdVPnCVWo6EFuL44_w@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] Import libgcrypt 1.10.3
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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

T24gVGh1LCBTZXAgNSwgMjAyNCBhdCAzOjUz4oCvUE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0
LXNwYWNlLnBsPiB3cm90ZToKPgo+IE9uIFR1ZSwgU2VwIDAzLCAyMDI0IGF0IDA4OjI5OjMwUE0g
KzAzMDAsIFZsYWRpbWlyIFNlcmJpbmVua28gd3JvdGU6Cj4gPiBXZSBjdXJyZW50bHkgdXNlIGFu
IG9sZCB2ZXJzaW9uIG9mIGxpYmNyeXB0IHdoaWNoCj4gPiByZXN1bHRzIGluIHVzIGhhdmluZyBm
ZXdlciBjaXBoZXJzIGFuZCBtaXNzaW5nIG9uIG1hbnkKPiA+IG90aGVyIGltcHJvdmVtZW50cy4K
PiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWls
LmNvbT4KPgo+IE5vdyBhdCBsZWFzdCBpdCBidWlsZHMgYnV0Li4uCj4KPiBDb3VsZCB5b3UgdXBk
YXRlIGxpYmdjcnlwdCB0byB0aGUgbGF0ZXN0IHZlcnNpb24sIDEuMTEuMD8KPgpEb25lCj4gV2hl
biBJIGFwcGx5IHRoZSBwYXRjaGVzIGdpdCBjb21wbGFpbnMgaW4gdGhlIGZvbGxvd2luZyB3YXk6
Cj4gSSBhbSBPSyB3aXRoIHdhcm5pbmdzIGZyb20gb3JpZ2luYWwgbGliZ2NyeXB0IGltcG9ydCBi
dXQgb3VyIHBhdGNoZXMKPiBzaG91bGQgYmUgY2xlYW4uCj4KV2FybmluZ3MgY29tZSBmcm9tIHRo
ZSBmYWN0IHRoYXQgc3BhY2VzIGFyZSBuZWVkZWQgaW4gLnBhdGNoIGZpbGVzLgpPdGhlcndpc2Ug
dGhleSdyZSBicm9rZW4uCgo+IFdoZW4gSSBydW4gYm9vdHN0cmFwIEkgY2FuIHNlZSB0aGlzOgo+
Cj4gICBJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCj4gICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBt
b2R1bGU6IGJsYWtlMi5jCj4gICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1j
dXJ2ZXMuYwo+ICAgV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBlY2MtZWNkaC5jCj4g
ICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1lY2RzYS5jCj4gICBXQVJOSU5H
OiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1lZGRzYS5jCj4gICBXQVJOSU5HOiBDIGZpbGUg
aXNuJ3QgYSBtb2R1bGU6IGVjYy1nb3N0LmMKPiAgIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1v
ZHVsZTogZWNjLW1pc2MuYwo+ICAgV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBlY2Mt
c20yLmMKPiAgIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogZ29zdC1zLWJveC5jCj4g
ICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IHBvbHkxMzA1LmMKPiAgIFdBUk5JTkc6
IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogcHJpbWVnZW4uYwo+ICAgcGF0Y2hpbmcgZmlsZSBncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9tZC5jCj4gICBwYXRjaGluZyBmaWxlIGdy
dWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tlY2Nhay5jCj4gICBIdW5rICMxIHN1
Y2NlZWRlZCBhdCAyNTMgKG9mZnNldCAyIGxpbmVzKS4KPgo+IFBsZWFzZSBmaXggdGhlIHdhcm5p
bmdzIGFuZCBodW5rIGNvbXBsYWludC4KSSBzaWxlbmNlZCB0aGUgd2FybmluZ3MgYnV0IHRoZXkg
ZG8gcmVmZXIgdG8gYSByZWFsIHByb2JsZW06IHdlIGRvbid0CmltcG9ydCBzb21lIG9mIGNpcGhl
cnMuIENoYW5nZWQgdG8gVE9ETy4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
