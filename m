Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0F79C369D3
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 11:11:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7BWj-0000SH-Jz; Tue, 22 Apr 2025 07:10:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1u7BWf-0000Re-Mc
 for grub-devel@gnu.org; Tue, 22 Apr 2025 07:10:53 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1u7BWc-0004mL-HG
 for grub-devel@gnu.org; Tue, 22 Apr 2025 07:10:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745320248;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ipBmwOF73xOzFtAd07ZKS4xZpvFmHR/cvGkIxvvbnPE=;
 b=PTpZ1qb74uOi4nS74x0JYN562aFkicqn5Ool1EOrugBdMCZ9fFDw7IHx9+QV4ZMIMppw2D
 nsInkAHjjUq/XsCqlkG/Zn3FTiHvc9oVsCxaWyRjBtqgC1Yx12J+9O2qsMEvbCNTbUUraO
 5qzjlmDGl0U7mPV7POusgz9HCu9FuuE=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-345-SlSUAn_OMMaCBJy7la9SHQ-1; Tue, 22 Apr 2025 07:10:46 -0400
X-MC-Unique: SlSUAn_OMMaCBJy7la9SHQ-1
X-Mimecast-MFC-AGG-ID: SlSUAn_OMMaCBJy7la9SHQ_1745320245
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-6fecdb96e52so68639117b3.2
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 04:10:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745320245; x=1745925045;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ipBmwOF73xOzFtAd07ZKS4xZpvFmHR/cvGkIxvvbnPE=;
 b=U+lHlAc6A9nGWKzVNuTbXJcW5OLAtWQ/cKT7yrYKFDaz8q82rjd1GXKQW3gQbRVaV+
 2ohrC8FD/HI6DUTAGn4+mtie67sjoviF6Dq8p4yhSRXPu2ROGptbVTUH2hJGos5kdIRi
 IXPdg4NA8tAV9oduwLvcMlS1Xrw5+QppAWUafaKzb6bUAsjTt4a+wMltSPaO8RM/DUT8
 EhdkBqjfTAtlaEoDHaijuTXrTw2qjkiQLSsZ+BrUUCzNNIRYmXmBrRCwjd2yzsI3kmcJ
 TQHnrx0KSDjsKzNPoXmOSqazng1niPQldBdke0lqNYAlwKPsAZeDQsZ3HfyYhcqHeLDw
 dRVQ==
X-Gm-Message-State: AOJu0Yxo618XgY7ppZNPoXBdGsJSSM4+AhS6GjYZh2GFpTrGJm8g1Wyo
 unj1kaoMRR5NZx0/bcWUGH8S/KML2jSeeCDMVrNk0oynvqBeS9lqwPHTZnt6uzq1PhfJ17KZBsp
 GrfEYvF6ivmt4dF6oVM4/FmHujeDKy+ioHHwWtmbyzf83M61hQg6x++C8XeDiu3NxVtXeEPWtDV
 ut9e2fCww03StiPaZibcXegRZ2I53ujPkEVw==
X-Gm-Gg: ASbGncuERNa9Str3s5QeY+qnOrtZkVvlIT4ZS5Oyv1VFn/NFh27qWgJ4YjdNKeqyPu8
 Wr2rU+MtowNQVeHsKpuywvIXiouWwAzFJWW7W0i9fFlh5ty+w4NDp1tmSOo+sAdxccIxbnMkfwS
 f3bkQ7EqFb4dbD1KNawcxNmGZR
X-Received: by 2002:a05:6902:3201:b0:e72:bd1c:ce3a with SMTP id
 3f1490d57ef6-e72bd1ccf30mr8618445276.24.1745320245236; 
 Tue, 22 Apr 2025 04:10:45 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEBCsQdk6VCB68ETG+cnmpoVME3Y4uw8tHvQzmRa241Tyuw+SBF95hMpERWtRxRlOX+CVRGUZreX6tiVvVW8sU=
X-Received: by 2002:a05:6902:3201:b0:e72:bd1c:ce3a with SMTP id
 3f1490d57ef6-e72bd1ccf30mr8618416276.24.1745320244972; Tue, 22 Apr 2025
 04:10:44 -0700 (PDT)
MIME-Version: 1.0
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
 <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
 <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
In-Reply-To: <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
Date: Tue, 22 Apr 2025 13:10:33 +0200
X-Gm-Features: ATxdqUEH2JRziLFwS_0fOg1nPWHNSyD_XWneACxfzILyL0d0NPWshnDOwuCkGHU
Message-ID: <CA+bRGFoQ+Jnc4qzcPn_PSae9HaVPHr-pXdRPBFYQn3M7m93S6g@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Cn2dEhK_D2PoewUDw3zzUa3VbTbJg7roQL-gxDjMCHE_1745320245
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.411,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Oliver Steffen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Oliver Steffen <osteffen@redhat.com>, Alec Brown <alec.r.brown@oracle.com>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBcHIgMSwgMjAyNSBhdCAxMjozNuKAr1BNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4gTGUgamV1LiAyNyBtYXJz
IDIwMjUsIDIzOjQ0LCBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4gYSDDqWNy
aXQgOgo+Pgo+PiBPbiBXZWQsIE1hciAyNiwgMjAyNSBhdCA1OjQzIEFNLCBWbGFkaW1pciAncGhj
b2RlcicgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOgo+PiA+Pgo+PiA+Pgo+
PiA+Pgo+PiA+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPj4gPj4gKyNpbmNsdWRlIDxncnVi
L2VmaS9lZmkuaD4KPj4gPj4gKyNpbmNsdWRlIDxncnViL2VmaS9kaXNrLmg+Cj4+ID4+ICsjaW5j
bHVkZSA8Z3J1Yi9lZmkvcGUzMi5oPgo+PiA+PiArI2VuZGlmCj4+ID4+ICsKPj4gPj4KPj4gPiBD
YW4gVUtJIHdvcmsgd2l0aG91dCBFRkk/IEkgdGhpbmsgb2Ygc2NlbmFyaW8gb2YgcHV0dGluZyBl
LmcuIEVGSSBkaXNrIGludG8KPj4gPiBjb3JlYm9vdCBvciBCSU9TIG1hY2hpbmUuCj4+Cj4+IE5v
IFVLSSBvbmx5IHdvcmtzIEVGSSBzeXN0ZW1zLgo+Cj4KPiBDYW4gR1JVQiBwYXJzZSBpbWFnZSBh
bmQgZ2V0IGtlcm5lbCBhbmQgaW5pdHJkIG91dCBvZiBpdCBhbmQgbG9hZCBsaWtlIExpbnV4PyBX
aGF0IHByZXZlbnRzIGFkZCBkb2luZyBzby4gVGhpcyBpcyBub3QgYSBwcm9ibGVtIGZvciB0aGlz
IHBhdGNoIHBlciBzZSBidXQgSSB3YW50IHRvIHVuZGVyc3RhbmQKCkkgaGFja2VkIHRoYXQgdG9n
ZXRoZXIgZm9yIG15IG93biB0ZXN0cyBhIHdoaWxlIGJhY2sgYW5kIHdhcyBhYmxlIHRvIGJvb3Qg
YSBVS0kKdXNpbmcgdGhlIGNvbnRhaW5lZCBsaW51eCwgaW5pdHJkLCBjbWRsaW5lIGluIEJJT1Mg
bW9kZS4KCj4+Cj4+Cj4+ID4+Cj4+ID4gV2hhdCdzIHRoZSBwdXJwb3NlIG9mIGZhbGxiYWNrPyBJ
dCdzIG5vdCB3aGF0IHVzZXIvc2NyaXB0IGhhcyByZXF1ZXN0ZWQuIEl0Cj4+ID4gbmVlZHMgdG8g
YmUgYXQgdmVyeSBsZWFzdCBkaXNhYmxlYWJsZQo+Pgo+PiBUaGUgZmFsbGJhY2sgY29kZSB3YXMg
ZnJvbSBzb21lIG9mIHRoZSBvbGQgYmxzY2ZnIGNvZGUgSSB3YXMgd29ya2luZyB3aXRoIGFuZAo+
PiBJIGFkZGVkIHRoZSBVS0kgZGVmYXVsdCBkaXJlY3RvcnkuIEknbGwgYWRkIGFuIG9wdGlvbiBp
biBjYXNlIHRoZSB1c2VyIHdhbnRzCj4+IHRoaXMgYmVoYXZpb3IuCj4+Cj4+ID4KPj4gPj4KPj4g
Pj4KPj4gPj4gKyAgICAgICB9Cj4+ID4+ICsgICAgICBlbHNlIGlmIChjbWRfdHlwZSA9PSBHUlVC
X1VLSV9DTUQpCj4+ID4+ICsgICAgICAgewo+PiA+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkK
Pj4gPj4gKyAgICAgICAgIGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICppbWFnZTsKPj4gPj4gKyAg
ICAgICAgIGltYWdlID0gZ3J1Yl9lZmlfZ2V0X2xvYWRlZF9pbWFnZSAoZ3J1Yl9lZmlfaW1hZ2Vf
aGFuZGxlKTsKPj4gPj4gKyAgICAgICAgIGRldmlkID0gZ3J1Yl9lZmlkaXNrX2dldF9kZXZpY2Vf
bmFtZSAoaW1hZ2UtPmRldmljZV9oYW5kbGUpOwo+PiA+PiArI2VuZGlmCj4+ID4+Cj4+ID4gVGhp
cyB1c2VzIGdydWIgaW1hZ2UgbG9jYXRpb24uIFdoYXQgYWJvdXQgYSBzY2VuYXJpbyB3aGVuIGJv
b3RlZCBmcm9tCj4+ID4gZXh0ZXJuYWwgZHJpdmUgYW5kIEkgd2FudCB0byBib290IGludG8gaW5z
dGFsbCBvbiBwcmltYXJ5IGRpc2s/Cj4+Cj4+IE1heWJlIEkgbWlnaHQgbm90IHVuZGVyc3RhbmQg
dGhpcyBzY2VuYXJpbyB2ZXJ5IHdlbGwsIGJ1dCB3b3VsZCBpdCBiZSBiZXR0ZXIKPj4gdG8gbG9h
ZCB0aGUgVUtJIGRpcmVjdG9yeSB1c2luZyB0aGUgIi0tcGF0aCIgb3B0aW9uPyBUaGlzIGJpdCBv
ZiBjb2RlIGlzCj4+IHRyeWluZyB0byBsb2NhdGUgdGhlIEVGSSBzeXN0ZW0gcGFydGl0aW9uIG9m
IHRoZSBkZWZhdWx0IGRpcmVjdG9yeS4gSSdtIG5vdAo+PiBlbnRpcmVseSBzdXJlIHRoZSBiZXN0
IHdheSB0byBmaW5kIHRoZSBkZWZhdWx0IGRpcmVjdG9yeSBpZiBpdCB3ZXJlIHRvIGJlIG9uCj4+
IGEgZGlmZmVyZW50IGRyaXZlLgo+Cj4gRG9lcyAtLXBhdGggZGlzYWJsZSBkZWZhdWx0IHBhdGgg
c2Nhbm5pbmc/Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
