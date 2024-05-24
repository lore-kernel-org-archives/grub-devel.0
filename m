Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C67BBC25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 17:43:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAYwe-0005Hu-Vf; Fri, 24 May 2024 13:43:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYwX-0005Ex-39
 for grub-devel@gnu.org; Fri, 24 May 2024 13:43:04 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYwV-0005DL-C9
 for grub-devel@gnu.org; Fri, 24 May 2024 13:43:00 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2e73441edf7so59072141fa.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 10:42:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716572577; x=1717177377; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JqCvJIm1K+AXlr4wfzc2+wpl+qt84pOGndWfIAz1iUE=;
 b=GIb8FUXxoaOQFSn3XaWAaLcRE3wUsurRj2rGVOoLYMT4tw58+MIhWQT9mPVknHVi+e
 dpJLv5KthNZEjfa3dnG46r0ocQBEBEBfBTHH3yH5vecC1+5/SANMM5IvWNe37tNPcSq1
 8sgLZQVS60DXxAiDEnhksdo+FllTrk/Cy3eGdEBisd11HXx/pmYCZUgIsYfNhE4ILtUa
 atLab0+ak9kd21ps6LP4mJtu01Yp6gB3FoQQ+eVImzFm4nP6SBv1sgMXguNK0yVp56bi
 uQSu0iEj+imm4blIwR8Gx5GN5vhhCdU6fHUE24ul9l1YBt20HNbV0lYJyyfemiej4bo8
 RNiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716572577; x=1717177377;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JqCvJIm1K+AXlr4wfzc2+wpl+qt84pOGndWfIAz1iUE=;
 b=kRjFXgcZTGkaoa5JdopqOMeC9L7U67Ja4PI7nQHKHF//IpITx1AIvtP9E7iDqAV0H3
 IbppTT7+aNzKmWTaUBpas8IeRtwt4FIxy4Sh+YLhWunDgaHyogdVL3PaYVUo2D5XzJc4
 8YneIihnbQQ3lEFaic79NN7afYUA1TARjfO+wfR9IsPLZ3azGy+wvh8ulPDKJcim+Zz7
 UGC6WLgs+Zp4UF1GJgk2st+lzeLk85Ct9nzfLSkg6B+IZ6CfBbqg3eGW204NMIhg+Q+V
 189bBDwrwMDshdXu2YPCg8u5pBxIzOiC9vnAVsjKTCOakMYZ7oNTuGtwmCnHHQHfA+WL
 CzFQ==
X-Gm-Message-State: AOJu0YxiV5C/Z2TUXVtdzknUzs6pAArpC30Zux4gChKVOF8CkF0U9ymx
 D3Y3ikaGJLY+5BUtAtY29AEKvkx4VoNOJSQpTrid2TLk/mP87b3Qe+Jlx504hb1Rem2FTVQIzUo
 bgUvpRSyKmsbRAJp+JmIfxqQEeZJlLP1Mz4xkON0e
X-Google-Smtp-Source: AGHT+IFjcWJjdOO17ijrkNggRXA0kwMAI1a6qZjXZ5I5clTZXI6utGOUUG+zOTzfI8PGHXn1C120RmswYw+1W2LII+k=
X-Received: by 2002:a2e:3a14:0:b0:2e1:bd06:51b0 with SMTP id
 38308e7fff4ca-2e95b261ad1mr21121951fa.35.1716572577124; Fri, 24 May 2024
 10:42:57 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-3-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-3-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 20:42:44 +0300
Message-ID: <CAEaD8JPxw-V4noAP0q0JZp5EpxRh+A23BawpoZn+zMn80ZtgLA@mail.gmail.com>
Subject: Re: [PATCH 02/15] modules: strip .llvm_addrsig sections and similar.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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

UmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KCk9uIEZyaSwgTWF5IDI0LCAyMDI0IGF0
IDI6MDbigK9QTSBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+IHdyb3RlOgo+
Cj4gRnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+Cj4gQ3VycmVudGx5IGdy
dWIgbW9kdWxlcyBidWlsdCB3aXRoIGNsYW5nIG9yIGdjYyBoYXZlIHNldmVyYWwgc2VjdGlvbnMK
PiB3aGljaCB3ZSBkb24ndCBhY3R1YWxseSBuZWVkIG9yIHN1cHBvcnQuCj4KPiBXZSBhbHJlYWR5
IGhhdmUgYSBsaXN0IG9mIHNlY3Rpb24gdG8gc2tpcCBpbiBnZW5tb2Quc2gsIGFuZCB0aGlzIHBh
dGNoCj4gYWRkcyB0aGUgZm9sbG93aW5nIHNlY3Rpb25zIHRvIHRoYXQgbGlzdCAoYXMgd2VsbCBh
cyBhIGZldyBuZXdsaW5lcyk6Cj4KPiAubm90ZS5nbnUucHJvcGVydHkKPiAubGx2bSoKPgo+IE5v
dGUgdGhhdCB0aGUgZ2xvYiB0aGVyZSB3b24ndCB3b3JrIHdpdGhvdXQgYSBuZXcgZW5vdWdoIGxp
bmtlciwgYnV0IHRoZQo+IGZhaWx1cmUgaXMganVzdCByZXZlcnNpb24gdG8gdGhlIHN0YXR1cyBx
dW8sIHNvIHRoYXQncyBub3QgYSBiaWcgcHJvYmxlbS4KPgo+IFNpZ25lZC1vZmYtYnk6IFBldGVy
IEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiAoY2hlcnJ5IHBpY2tlZCBmcm9tIGNvbW1pdCAw
ZjY2NTI0ZTk0ZDNjNGY0ZDY2OWQ3NWMyMTIyYjBmMTAzNjc3NmVhKQo+IFNpZ25lZC1vZmYtYnk6
IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiAtLS0KPiAgZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiB8IDUgKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZW5tb2Qu
c2guaW4gYi9ncnViLWNvcmUvZ2VubW9kLnNoLmluCj4gaW5kZXggZTU3YzRkOTIwLi4zMzc3NTNj
NTcgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgo+ICsrKyBiL2dydWItY29y
ZS9nZW5tb2Quc2guaW4KPiBAQCAtNTcsOCArNTcsMTEgQEAgaWYgdGVzdCB4QFRBUkdFVF9BUFBM
RV9MSU5LRVJAICE9IHgxOyB0aGVuCj4gICAgICAgICAgICAgQFRBUkdFVF9TVFJJUEAgLS1zdHJp
cC11bm5lZWRlZCBcCj4gICAgICAgICAgICAgICAgIC1LIGdydWJfbW9kX2luaXQgLUsgZ3J1Yl9t
b2RfZmluaSBcCj4gICAgICAgICAgICAgICAgIC1LIF9ncnViX21vZF9pbml0IC1LIF9ncnViX21v
ZF9maW5pIFwKPiAtICAgICAgICAgICAgICAgLVIgLm5vdGUuZ251LmdvbGQtdmVyc2lvbiAtUiAu
bm90ZS5HTlUtc3RhY2sgXAo+ICsgICAgICAgICAgICAgICAtUiAubm90ZS5HTlUtc3RhY2sgXAo+
ICsgICAgICAgICAgICAgICAtUiAubm90ZS5nbnUuZ29sZC12ZXJzaW9uIFwKPiArICAgICAgICAg
ICAgICAgLVIgLm5vdGUuZ251LnByb3BlcnR5IFwKPiAgICAgICAgICAgICAgICAgLVIgLmdudS5i
dWlsZC5hdHRyaWJ1dGVzIFwKPiArICAgICAgICAgICAgICAgLVIgJy5sbHZtKicgXAo+ICAgICAg
ICAgICAgICAgICAtUiAucmVsLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwKPiAgICAgICAgICAgICAg
ICAgLVIgLnJlbGEuZ251LmJ1aWxkLmF0dHJpYnV0ZXMgXAo+ICAgICAgICAgICAgICAgICAtUiAu
ZWhfZnJhbWUgLVIgLnJlbGEuZWhfZnJhbWUgLVIgLnJlbC5laF9mcmFtZSBcCj4gLS0KPiAyLjM5
LjIKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgoKLS0gClJlZ2FyZHMK
VmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
