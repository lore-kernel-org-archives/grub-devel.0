Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCC18C8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 15:19:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXiBf-00062H-Et; Fri, 04 Jul 2025 11:18:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXiBb-00061b-7T
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:18:47 -0400
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uXiBZ-0005oM-Dm
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:18:46 -0400
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-40ba2ad38ddso673748b6e.0
 for <grub-devel@gnu.org>; Fri, 04 Jul 2025 08:18:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751642324; x=1752247124; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YmCJW93rw2i3VfZOtr+AlWg0yxbmYRWkbRSExhuvDb0=;
 b=Gcl+O2li7iHfdHZjZq3S4KxNWq3z0ZR8/l81HJ2NVW6Tw00HqGLcjhkKq8pG7Qloqt
 OGp8NDAUDUnJ8q5r4z3c+2k7HtxE9ecawU1VutY6ebfyCmDLg9wPhVhXsPY77FhgH9mi
 D7KmIbn9DBC2Bj5ZB3VlUKbRdiXiVDv9oQJA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751642324; x=1752247124;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=YmCJW93rw2i3VfZOtr+AlWg0yxbmYRWkbRSExhuvDb0=;
 b=umAsm+8j0YBrdeV/l1dWHZ3hvEmUkJ/r1gDc74u0nTuahYuDObRIfPWk+XshqF5Nxv
 VxSF3SDS4MMFSxs7yhwxu0fLX75mZL4Axcdie/GF0kKZ8hKlk8Uo595NGbpEt4M/1nne
 QASdMR5Zj58UoVI7e+qn+K8A+de1mLINfcVmLAP75pE2mjSoxqOGFun4uIlGmpYMGa/M
 C7kXqUodJVwOEwyBZPl3K+4thAq+sIQg38kU1mpONUzfSZf0xF3vmxW67oEyMqAVUm3o
 sDGL9rkqNDlcIsUQMf8mNcjgG0fTNi2QFiOjK9cT2iagyCWBMMpf1IescxTDx8UVhGbJ
 tHGA==
X-Gm-Message-State: AOJu0Yw3kNUxKwjUSaNVcBWxhrawxZKCtdqSmWHTUi3N3P+cEVq0hdav
 wdr0ccEota7h7DMJSJ1feJVXAKFMvA0DSYcuDGQ2OQBUF0RKWxQMioFb7gwfcPTBVTYlRKJyfTH
 KZ2gT93X7qO+smd049Jryy1jbS1ylslWXBZroiid+7w==
X-Gm-Gg: ASbGncvTZ8t55SgndFy8xK/YRDv05a0+IW61aMwFF18kYetuQQZLovfP+fmllDBxnTY
 +1hFE+rnq5CaHv68mPbu8orIfVPNT0IVg1NLwJj6bMHelRItICdN2YFYHuXYZeM+8I6KxetQUA5
 8DgXd5f4fehnLYFyeyGzhcR2xebkti1jlSOkdxDpMQhufqMdPJEja5
X-Google-Smtp-Source: AGHT+IF3rnJ1HXc1x6VXPjGsl663CbRPZn84Q8Sbf2rHDDmy5wfAZBFdwt+h/39GzSdt4uhigh6OH6CedTFyr+rWWGM=
X-Received: by 2002:a05:6808:6d8d:b0:3fb:57ca:1ea7 with SMTP id
 5614622812f47-40d073f74fbmr1515536b6e.36.1751642323729; Fri, 04 Jul 2025
 08:18:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250704140516.352156-1-frediano.ziglio@cloud.com>
 <0D405704-A52D-41D7-B33A-1CC12FC078F7@linux.ibm.com>
In-Reply-To: <0D405704-A52D-41D7-B33A-1CC12FC078F7@linux.ibm.com>
Date: Fri, 4 Jul 2025 16:18:32 +0100
X-Gm-Features: Ac12FXz4xDz-PDghp0KYZIVnEjZkA0h5pMsaZreot-yGmDlADLYLJ0dSy9VD2eU
Message-ID: <CACHz=ZivQAv6+wZVcAsXAZ8HNxLk+hH0X9-_kNo+SiEUviuNgw@mail.gmail.com>
Subject: Re: [PATCH] arm64/xen: Use bool instead of int
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oi1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdWwgNCwgMjAyNSBhdCA0OjEz4oCvUE0gU3VkaGFrYXIgS3VwcHVzYW15CjxzdWRo
YWthckBsaW51eC5pYm0uY29tPiB3cm90ZToKPgo+Cj4KPiA+IE9uIDQgSnVsIDIwMjUsIGF0IDc6
MzXigK9QTSwgRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5v
cmc+IHdyb3RlOgo+ID4KPiA+IE1vcmUgcmVhZGFibGUsIGNvdWxkIGNvbnN1bWUgbGVzcyBzcGFj
ZS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xp
b0BjbG91ZC5jb20+Cj4gPiAtLS0KPiA+IGdydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3Qu
YyB8IDE0ICsrKysrKystLS0tLS0tCj4gPiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCsp
LCA3IGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2Fy
bTY0L3hlbl9ib290LmMgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMKPiA+IGlu
ZGV4IDczMWYxOTEzYS4uOGRiMWQ5ZGIwIDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRl
ci9hcm02NC94ZW5fYm9vdC5jCj4gPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9i
b290LmMKPiA+IEBAIC02Nyw3ICs2Nyw3IEBAIHN0cnVjdCB4ZW5fYm9vdF9iaW5hcnkKPiA+IHsK
PiA+ICAgc3RydWN0IHhlbl9ib290X2JpbmFyeSAqbmV4dDsKPiA+ICAgc3RydWN0IHhlbl9ib290
X2JpbmFyeSAqKnByZXY7Cj4gPiAtICBpbnQgaXNfaHlwZXJ2aXNvcjsKPiA+ICsgIGJvb2wgaXNf
aHlwZXJ2aXNvcjsKPgo+Cj4gU29tZXRoaW5nIGlzIG9mZiB3aXRoIGluZGVudGlvbiBoZXJlCj4g
Pgo+ID4gICBncnViX2FkZHJfdCBzdGFydDsKPiA+ICAgZ3J1Yl9zaXplX3Qgc2l6ZTsKPiA+IEBA
IC03OSw3ICs3OSw3IEBAIHN0cnVjdCB4ZW5fYm9vdF9iaW5hcnkKPiA+Cj4gPiBzdGF0aWMgZ3J1
Yl9kbF90IG15X21vZDsKPiA+Cj4gPiAtc3RhdGljIGludCBsb2FkZWQ7Cj4gPiArc3RhdGljIGJv
b2wgbG9hZGVkOwo+IFNvbWV0aGluZyBpcyBvZmYgd2l0aCBpbmRlbnRpb24gaGVyZQo+ID4KPiA+
IHN0YXRpYyBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5ICp4ZW5faHlwZXJ2aXNvcjsKPiA+IHN0YXRp
YyBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5ICptb2R1bGVfaGVhZDsKPiA+IEBAIC0zMDYsNyArMzA2
LDcgQEAgYWxsX2JpbmFyaWVzX3VubG9hZCAodm9pZCkKPiA+IHN0YXRpYyBncnViX2Vycl90Cj4g
PiB4ZW5fdW5sb2FkICh2b2lkKQo+ID4gewo+ID4gLSAgbG9hZGVkID0gMDsKPiA+ICsgIGxvYWRl
ZCA9IGZhbHNlOwo+Cj4gU29tZXRoaW5nIGlzIG9mZiB3aXRoIGluZGVudGlvbiBoZXJlCj4KPiA+
ICAgYWxsX2JpbmFyaWVzX3VubG9hZCAoKTsKPiA+ICAgZ3J1Yl9mZHRfdW5sb2FkICgpOwo+ID4g
ICBncnViX2RsX3VucmVmIChteV9tb2QpOwo+ID4gQEAgLTQxMCw3ICs0MTAsNyBAQCBncnViX2Nt
ZF94ZW5fbW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXygodW51c2VkKSks
Cj4gPiAgIGlmICghbW9kdWxlKQo+ID4gICAgIHJldHVybiBncnViX2Vycm5vOwo+ID4KPiA+IC0g
IG1vZHVsZS0+aXNfaHlwZXJ2aXNvciA9IDA7Cj4gPiArICBtb2R1bGUtPmlzX2h5cGVydmlzb3Ig
PSBmYWxzZTsKPiA+ICAgbW9kdWxlLT5hbGlnbiA9IDQwOTY7Cj4gPgo+ID4gICBncnViX2Rwcmlu
dGYgKCJ4ZW5fbG9hZGVyIiwgIkluaXQgbW9kdWxlIGFuZCBub2RlIGluZm9cbiIpOwo+ID4gQEAg
LTQ2Niw3ICs0NjYsNyBAQCBncnViX2NtZF94ZW5faHlwZXJ2aXNvciAoZ3J1Yl9jb21tYW5kX3Qg
Y21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiA+ICAgaWYgKCF4ZW5faHlwZXJ2aXNvcikK
PiA+ICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKPiA+Cj4gPiAtICB4ZW5faHlwZXJ2aXNvci0+aXNf
aHlwZXJ2aXNvciA9IDE7Cj4gPiArICB4ZW5faHlwZXJ2aXNvci0+aXNfaHlwZXJ2aXNvciA9IHRy
dWU7Cj4gU2FtZSBoZXJlLgo+ID4gICB4ZW5faHlwZXJ2aXNvci0+YWxpZ24KPiA+ICAgICA9IChn
cnViX3NpemVfdCkgbGgucGVfaW1hZ2VfaGVhZGVyLm9wdGlvbmFsX2hlYWRlci5zZWN0aW9uX2Fs
aWdubWVudDsKPiA+Cj4gPiBAQCAtNDc0LDcgKzQ3NCw3IEBAIGdydWJfY21kX3hlbl9oeXBlcnZp
c29yIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ID4gICBp
ZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FKQo+ID4gICAgIHsKPiA+ICAgICAgIGdydWJf
bG9hZGVyX3NldCAoeGVuX2Jvb3QsIHhlbl91bmxvYWQsIDApOwo+ID4gLSAgICAgIGxvYWRlZCA9
IDE7Cj4gPiArICAgICAgbG9hZGVkID0gdHJ1ZTsKPiBTYW1lIGhlcmUuCj4gPiAgICAgfQo+ID4K
PiA+IGZhaWw6Cj4gPiBAQCAtNDgyLDcgKzQ4Miw3IEBAIGZhaWw6Cj4gPiAgICAgZ3J1Yl9maWxl
X2Nsb3NlIChmaWxlKTsKPiA+ICAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSkKPiA+
ICAgICB7Cj4gPiAtICAgICAgbG9hZGVkID0gMDsKPiA+ICsgICAgICBsb2FkZWQgPSBmYWxzZTsK
Pgo+IHNhbWUgaGVyZQo+Cj4gVGhhbmtzLAo+IFN1ZGhha2FyCj4gPiAgICAgICBhbGxfYmluYXJp
ZXNfdW5sb2FkICgpOwo+ID4gICAgICAgZ3J1Yl9kbF91bnJlZiAobXlfbW9kKTsKPiA+ICAgICB9
CgpOb25lIG9uIG15IHNpZGUuIEFyZSB5b3Ugc3VyZSBpdCdzIG5vdCBhIHF1ZXN0aW9uIG9mIHlv
dXIgZm9udHM/CgpGcmVkaWFubwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
