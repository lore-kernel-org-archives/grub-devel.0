Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0AB4EE49BC
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 15:24:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soP2n-0001cS-HR; Wed, 11 Sep 2024 11:14:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soP1n-0005b2-EV
 for grub-devel@gnu.org; Wed, 11 Sep 2024 11:13:14 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soP1k-0001Mr-Su
 for grub-devel@gnu.org; Wed, 11 Sep 2024 11:13:06 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-42cbc38a997so6821875e9.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 08:13:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726067583; x=1726672383; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jbdT/AMeBoUArXHknm5RJRxEI13UYfeKPQ9njb6p6c8=;
 b=E88cih21PGku1Wvbn7yVZfLM2cL8/lJTYEukqNCFNAHks+Gk85MN1zXwDdJ9oP3wh9
 E2Yzeb70wSX1CGtxY/i7QSe2DU033/rdkEjIBcaJGqoo0RQIAusatufWbAudoguUK3IT
 5l7uW99agoGuXg0IlEdoRpta9nT5UVLxANGz9Mq7yW8rqmODBagkU1yjcot83ORovQdW
 ZtQyCbKlOqyaq6B+ExE3NBA+vJJn49XqKloItJxidiSTtRFA/c14t86CARnKhMLBHnEm
 XvCI/pFZsbBQy3CEXU5x/vjg1V16qYn8bGJifZStWtmlEQAHF23MlDV6+Vz4hSSokVqw
 +wzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726067583; x=1726672383;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jbdT/AMeBoUArXHknm5RJRxEI13UYfeKPQ9njb6p6c8=;
 b=Du7KrvvBe1svs432tj1jo7m8oCcGvf/ei5odRrniZpVD8UruTDX23qANyEvvmkMNDR
 +rfa6OJXxPs5/3Lf+TT+ynccGIPyhB0FFMkjCmbY9SJ7eDdCmIVQqeyQaR+jo0UIsEQ1
 UOqrC8T5hs6WOlG49E3GmpRZMBLhL8ezrGjAaIi/XWexEVRT0v8dO7Ldnnlsf0bmuBL1
 NwNKK7zb3VyrN1GTWfOQUFGDaiH0wezl4clI7kyDBo6CnO8irhT1q3yLMEco9iqPIQ3x
 M1f5OINjEKbWn78l1bDv9huL8J4Um3oDB2jkob06+KRwRGHYsduBoh+4vmSDt+F8nQ3u
 ywYQ==
X-Gm-Message-State: AOJu0YwJsK9zNAj8d5wii0DZgrMQky4HBo49/83BUWkF1uUpa+gcHoOI
 0sUbnRcBIYaD9R+zlTmj7/mMOkkoWxL3exUd6niM4ji4oxwgWMsqMB87dQ==
X-Google-Smtp-Source: AGHT+IGM6Y02jmZYt0T2U/GOvdoxS7o6wEUQzzjYDvMPf/Rd3ZgTY+UXLw3eo7Dk4Iw8awTfu5wnWA==
X-Received: by 2002:a05:600c:3c91:b0:42c:b2a2:af3a with SMTP id
 5b1f17b1804b1-42cbdddf270mr44575065e9.9.1726067582900; 
 Wed, 11 Sep 2024 08:13:02 -0700 (PDT)
Received: from [192.168.1.100] ([109.227.144.188])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378956d3796sm11813630f8f.80.2024.09.11.08.13.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Sep 2024 08:13:02 -0700 (PDT)
Message-ID: <409120d1-be87-4008-1504-bac3ba02a328@gmail.com>
Date: Wed, 11 Sep 2024 17:13:00 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.0
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
 <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
From: adrian15sgd <adrian15sgd@gmail.com>
In-Reply-To: <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=adrian15sgd@gmail.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.499, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RWwgMTEvOS8yNCBhIGxhcyAxMjozOCwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwg
ZXNjcmliacOzOgo+Cj4+IEJhY2sgaW4gdGhlIGRheSBJIGFkZGVkIHRoYXQgY29tbWl0IG9uIHRo
ZSBzdXBlcmdydWIgaGlzdG9yeSBiZWNhdXNlIAo+PiBJIHdhc24ndCBwcm91ZCBlbm91Z2ggb2Yg
dGhlIFNlY3VyZUJvb3QgaW1wbGVtZW50YXRpb24gb3IgSSBtZXNzZWQgdXAgCj4+IGluIHdoaWNo
IGJyYW5jaCBJIHdhcyBwdXNoaW5nIHRob3NlIGNoYW5nZXMuCj4+IFJpZ2h0IG5vdyB0aGUgU2Vj
dXJlQm9vdCBidWlsZCBpcyB0dXJuZWQgb24gb24gdGhlIG1haW4gc3VwZXJncnViIAo+PiBjb2Rl
YmFzZS4KPj4KPj4gSXQgaXMgYmFzZWQgb24gdGhlIERlYmlhbiBiaW5hcmllcyBhbmQsIGlmIEkn
bSBiZWluZyBob25lc3QsIEkgbWlnaHQgCj4+IHJlbW92ZSBpdCAoYW5kIHN1Z2dlc3QgcGVvcGxl
IHRvIGJvb3QgU3VwZXIgR3J1YjIgRGlzayB3aGlsZSAKPj4gU2VjdXJlQm9vdCBpcyBkaXNhYmxl
ZCkgaW4gdGhlIGZ1dHVyZSBiZWNhdXNlIG9mIHR3byBtYWluIHJlYXNvbnM6Cj4+Cj4+IC0gTm90
IGJlaW5nIGFibGUgdG8ga2VlcCB1cCB3aXRoIERlYmlhbiB1cGRhdGVzIGluIG9yZGVyIHRvIGF2
b2lkIAo+PiBwcm9ibGVtcyB3aXRoIHJldm9rZWQgU2VjdXJlQm9vdC1lbmFibGVkIHNoaW1zL2dy
dWJzIC4KPj4gLSBOb2JvZHkgc2VlbSB0byBiZSBhc2tpbmcgZm9yIGFueSBGZWRvcmEgLyBSZWRI
YXQgLyBTdXNFLCAKPj4geW91LW5hbWUtaXQgU2VjdXJlQm9vdCBzdXBwb3J0IGZvciBTdXBlciBH
cnViMiBEaXNrLgo+Pgo+PiBBbHRlcm5hdGl2ZWx5IEkgY291bGQgdHJ5IHRvIGVtYmVkIHN1cGVy
Z3J1YiBzY3JpcHRzIG9udG8gYW4gb2ZmaWNpYWwgCj4+IERlYmlhbiBncnViLXJlbGF0ZWQgcGFj
a2FnZSBhbmQuLi4ganVzdCByZWNvbW1lbmQgdGhhdCB3aGVuIHlvdSAKPj4gY2Fubm90IHR1cm4g
b2ZmIFNlY3VyZUJvb3Qgb24geW91ciBVRUZJIEZpcm13YXJlLgo+PiBZb3Ugd2FudCBTZWN1cmVC
b290J3MgU3VwZXJHcnViIGluIFN1c0UgPyBKdXN0IHBvcnQgdGhhdCBwYWNrYWdlIG9udG8gCj4+
IFN1c0UgeW91cnNlbGYuCj4+Cj4+IE5vdGU6IEluIHRoaXMgbWVzc2FnZTogU3VwZXJHcnViID0g
U3VwZXIgR3J1YiBEaXNrID0gU3VwZXIgR3J1YjIgRGlzayAuCj4+Cj4+IGFkcmlhbjE1Cj4+Cj4+
Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KPiBTb3JyeSB0byBjaGlt
ZSBpbiwgYnV0IGl0IGRvZXMgbm90IG1hdHRlciB3aGljaCBkaXN0cm8geW91IGhhdmUgYXMgYmFz
ZS4KPgo+IFRoZSBzaGltIG5lZWRzIHRvIGJlIHNpZ25lZCBieSBNaWNyb3NvZnQsIGFueSBidWls
dCBncnViIGNhbiB0aGVuIGJlIAo+IHVzZWQgYWZ0ZXJ3YXJkcy4KPgo+IFdpdGggYSBNT0sgc2V0
dXAgeW91IGNhbiBwcmV0dHkgYm9vdCBhbnl0aGluZyB0aGVuLgoKClRoaXMgaXMgd2hhdCBpdCB1
c3VhbGx5IGhhcHBlbnMgaW4gYSBTZWN1cmUgQm9vdCBzY2VuYXJpbzoKCi0gVUVGSSBGaXJtd2Fy
ZSBsb2FkcyB1cCAvQk9PVC9CT09UWDY0LkVGSQotIEJPT1RYNjQuRUZJIChzaGltKSBpcyBsb2Fk
ZWQuIChTaWduZWQgYnkgTWljcm9zb2Z0KQotIEdSVUJYNjQuRUZJIChHcnViKSBpcyBsb2FkZWQu
IChTaWduZWQgYnkgRGViaWFuKQotIEtlcm5lbCBpcyBsb2FkZWQuIChTaWduZWQgYnkgRGViaWFu
KQoKLi4uIGlmIGFueSBvZiB0aGUgcHJldmlvdXMgc2lnbmF0dXJlcyBhcmUgbm90IHZhbGlkLi4u
IFNlY3VyZSBCb290IApyZWZ1c2VzIHRvIGJvb3QgZXZlcnl0aGluZy4KClNvIHdoZW4gSSBzYXkg
dGhhdCBTdXBlckdydWIgU2VjdXJlQm9vdCBzdXBwb3J0IGlzIGJhc2VkIG9uIERlYmlhbiAKYmlu
YXJpZXMgSSdtIGFjdHVhbGx5IHNheWluZyB0aGF0IEknbSB1c2luZyB0aGVpciBzaWduZWQgYmlu
YXJpZXMgZm9yIApzaGltIGFuZCBncnViLgpJJ20gYWxzbyB1c2luZyB0aGUgVWJ1bnR1IG9uZXMu
IFNvLi4uIHdpdGggU0cyRCB5b3UgY2FuIGJvb3QgU2VjdXJlQm9vdCAKc2lnbmVkIERlYmlhbiBr
ZXJuZWxzIGFuZCBTZWN1cmVCb290IHNpZ25lZCBVYnVudHUga2VybmVscyBvbiBhClNlY3VyZUJv
b3QgZW5hYmxlZCBVRUZJIEZpcm13YXJlLiAoQXMgbG9uZyBhcyB0aG9zZSBzaGltIGFuZCBncnVi
IApiaW5hcmllcyBzaWduYXR1cmVzIGFyZSBub3QgcmV2b2tlZCBhY2NvcmRpbmcgdG8gdGhlIFVF
RkkncyBTQkFUKQoKRm9yIG1lIGl0ICoqZG9lcyBtYXR0ZXIqKiB3aGljaCBkaXN0cm8gSSdtIGJh
c2luZyBteSBiaW5hcmllcy4uLgogwqAgWW91IHNlZS4uLiBJJ20gbm90IGNvbmNlcm5lZCBvbiB0
aGUgdmVyeSBmaXJzdCBib290IHBhcnQgd2hlcmUgc2hpbSAKYm9vdHMgaW4gYSBTZWN1cmVCb290
IGVuYWJsZWQgVUVGSSBiZWNhdXNlIERlYmlhbiBoYXMgbWFuYWdlZCB0byBzaWduIAppdHMgc2hp
bSBieSBNaWNyb3NvZnQuCiDCoCBUaGF0IHdvcmtzIHdpdGggbm8gcHJvYmxlbS4KIMKgIEknbSBj
b25jZXJuZWQgYWJvdXQgbm90IGJlaW5nIGFibGUgdG8gYm9vdCBGZWRvcmEga2VybmVscywgU3Vz
ZSAKa2VybmVscyBhbmQgc28gb24gZnJvbSBsZXQncyBzYXkgIkRlYmlhbidzIHNoaW0gKyBEZWJp
YW4ncyBncnViIiB3aGljaCAKaXQncyBsYXRlciBvbiBvbiB0aGUgYm9vdCBwcm9jZXNzLgogwqAg
SSBhY3R1YWxseSBrbm93IHRoYXQgSSBjb3VsZCBib290IHRob3NlIEZlZG9yYSAvIFN1c0Uga2Vy
bmVscyBpZiBJIApzaGlwcGVkOgogwqDCoMKgIC0gRmVkb3JhJ3MgU2VjdXJlQm9vdCBzaWduZWQg
YnkgTWljcm9zb2Z0IHNoaW0gYW5kIGl0cyBhc3NvY2lhdGVkIApncnViIGltYWdlLgogwqDCoMKg
IC0gU3VzRSdzIFNlY3VyZUJvb3Qgc2lnbmVkIGJ5IE1pY3Jvc29mdCBzaGltIGFuZCBpdHMgYXNz
b2NpYXRlZCAKZ3J1YiBpbWFnZS4KIMKgIGJ1dCBpdCdzIHRvbyBtdWNoIHdvcmsgZm9yIHRoZSBs
aXR0bGUgaW50ZXJlc3QgdGhhdCByZWd1bGFyIHVzZXJzIG9mIApTdXBlciBHcnViMiBEaXNrIGFy
ZSBoYXZpbmcgb250byB0aGlzLgoKQWxzby4uLiByZWdhcmRpbmcgdGhlIG9yaWdpbmFsIGVtYWls
IGZyb20gQXNrYXIgYmUgYXdhcmUgdGhhdCBoZSBjb3VsZCAKYmUgaW50ZXJlc3RlZCBpbiBNaWNy
b3NvZnQgc2lnbmluZy1pbiBoaXMgZ3J1YiBiaW5hcnkgKG9yIGluIHNpZ25pbmcgCndpdGggaGlz
IG93biBrZXlzKSBldmVuIGlmIGl0J3Mgbm90IHRoZSBhZHZpc2VkL3VzdWFsIHdheSB0byBnby4K
CmFkcmlhbjE1CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
