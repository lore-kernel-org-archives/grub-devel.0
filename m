Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2EDF0C369C2
	for <grub-devel@archiver.kernel.org>; Fri, 25 Apr 2025 12:27:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8I8k-0005VA-VV; Fri, 25 Apr 2025 08:26:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u8I8g-0005U8-AH
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:26:42 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u8I8e-0004kh-9k
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:26:42 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2CA803F4A6
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 12:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1745583998;
 bh=CbqWEFiVRYhlW8DONmoYPdY8Kb9xRzF2H+zWbk2lZbg=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=faJ8gF7hEsBc0xM617c2bPWNKC+knGFUcbYxcJ9rAjBjJ7JOvZfBYzed8Z3numdqX
 jOJ88dTJHPHMy8urZt4MOGpPByZhZJiHfLy0Y89wFAdhYjGRVrJrdnVAuHHQSiI5ti
 QufoVtTm2lK0MNN+M9/3XJ6yvht+EqWU/Lb/vyhWycSjgDZ7MIItrVJE8fphBkFZtg
 oLmFQIYBWX+VGHV9HZ23W9lQKO5h0rNiR8dJCMAQYZ06r09UO0EH3kCaBdmrUec+V8
 mJHIhhkdN+uclIFe0RaduqcT89JPFg/UgbRsNvuj824XhMWmO1kKe9t+MQqs0aOARS
 wxgi+Q+Q9HgxA==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-ac287f28514so186523866b.0
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 05:26:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745583998; x=1746188798;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CbqWEFiVRYhlW8DONmoYPdY8Kb9xRzF2H+zWbk2lZbg=;
 b=bylC9BFaOlV4Z7iXAZBPzY9hNfqsSCbvPrCLhTuTHK5NU8ucx/rj9yw7JCMLg+kJNT
 GahV/MfkF1Wv++iv5huvcBMFBwhMWAwjtxriely44MS0aOEr03BwC4lHCuuO2y62uiBF
 A+Zpj6sgNLFDTWIGcILggQIx7I1l9dOuVlmqAQBWDE4O8WZI88omw4s+J/BhqVFrIPma
 GQqWz+2szKzeSRWVCgI5TVx4G+W3tRWxhta8unrbh4JwLtYBJKWSRDMEDmBUgLlTAgUh
 KVS+GQNRZRy/Mu/YvQB2P9/bOHuJt7toM9ocShpvBBl5peIiEcokS0rMWOqb6bcYieRY
 1d8w==
X-Gm-Message-State: AOJu0YwkrYERWCoDS7n3bnCp7wDeve5seel6IdBMaoiZpyW7FmNEr2ef
 hCPk7bpMSh1AkrAYk/Qw/1eElppAIhtf9cR4/KwQyJfCiOgsJZ8CAsFBp2JbdabsNR83hipaLZa
 upaWZWy/FG7eCzc4W1FBrBVtg7W6V2L1cXhHy10OCHn4aZ8DL77tq/pDDj7dHFfyLNKo4LWA+Es
 Cz/J17PtorUmK0k2OFATL2mjLsW2wiY1Ze/B82elD/RICGUCA=
X-Gm-Gg: ASbGncsXfN714+eEj/3zh6oP/MoE4E2iNHbCYQlrBqUz59vEfJDUNVYO1FUvzLTRphw
 kxpZWx9WoC2oKFnuQIkA1qoCpM/AzvjU9MvoSILaNx78/q8LP0QX67uBs8cOSRUlqSNwIcpjP5W
 wx
X-Received: by 2002:a17:907:9719:b0:acb:5ec4:e944 with SMTP id
 a640c23a62f3a-ace7106dc80mr205059766b.15.1745583997682; 
 Fri, 25 Apr 2025 05:26:37 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGZ+Si+Nnmno1LwbQ2gvXQ3GjBiJNAvHTiVyDyRVoMqSv7CLQXFf9z4VgHg8gBpuFC8h3KuIJDfFV4pbzjsRFM=
X-Received: by 2002:a17:907:9719:b0:acb:5ec4:e944 with SMTP id
 a640c23a62f3a-ace7106dc80mr205057666b.15.1745583997304; Fri, 25 Apr 2025
 05:26:37 -0700 (PDT)
MIME-Version: 1.0
References: <CADnyKV99HhPTb-6OEa07pU4ogJ=smOAmfcOskBt2SOULtEeZBA@mail.gmail.com>
In-Reply-To: <CADnyKV99HhPTb-6OEa07pU4ogJ=smOAmfcOskBt2SOULtEeZBA@mail.gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Fri, 25 Apr 2025 13:26:26 +0100
X-Gm-Features: ATxdqUES-N9ga6JsoWWMQiaMnEP_t7fR6S3vGdm206JaJNqxTwI5hY_E7VNQXgU
Message-ID: <CAAfJHtoKdi-k4zQrGur5U9xO2nwwzA2JY-JjW77Pgw5PqqFpDw@mail.gmail.com>
Subject: Re: [PATCH 0/1] loader/efi/chainloader: Enhance error message of
 chainloader command
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.314,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SSB0aGluayBpdCB3b3VsZCBiZSBiZXR0ZXIgaWYgd2UgaGFkIGEgdGFibGUgb2Ygc3RyaW5ncyB3
aXRoIHRoZQp0ZXh0dWFsIHJlcHJlc2VudGF0aW9uIG9mIGFsbCBVRUZJIHN0YXR1cyBjb2RlcyBh
bmQgaGF2ZSB0aGF0IHByaW50ZWQKaW5zdGVhZCBvZiB1bnJlYWRhYmxlIGhleCBzYWxhZC4KCk1h
dGUKCk9uIEZyaSwgQXByIDI1LCAyMDI1IGF0IDE6MTjigK9QTSBraGFsaWlkIGNhbGl5IDxraGFs
aWlkY2FsaXlAZ21haWwuY29tPiB3cm90ZToKPgo+IFRoaXMgcGF0Y2ggYWRkcmVzc2VzIHNvbWUg
dW5kZXNjcmlwdGl2ZSBlcnJvciBtZXNzYWdlcyB0aGF0IGdydWIKPiBjaGFpbmxvYWRlciBjb21t
YW5kIHJldHVybnMgd2hlbiBpc3N1ZSBlbmNvdW50ZXJlZCwgc3BlY2lmaWNhbGx5Cj4gZHVyaW5n
IHRoZSBsb2FkaW5nIG9mIHRoZSB1ZWZpIGltYWdlIG9yIHN0YXJ0aW5nIHRoZSBpbWFnZS4KPgo+
IEFzIHBlciB1ZWZpIFVFRkkgc3BlY2lmaWNhdGlvbiAoMi4xMSkgYm9vdCBzZXJ2aWNlIGZ1bmN0
aW9ucwo+IGBTdGFydEltYWdlKClgIGFuZCBgTG9hZEltYWdlYCByZXR1cm4gZXJyb3IgY29kZXMg
dGhhdCBkZXNjcmliZSB0aGUKPiBpc3N1ZSBoYXBwZW5lZCwgd2hpY2ggdGhlIGNvbW1hbmQgZGlk
bid0IGNoZWNrIGFuZCBzdXBwcmVzc2VkIGl0LiBUaGUKPiBjdXJyZW50IGltcGxlbWVudGF0aW9u
IG9mIHRoZSBjb21tYW5kIHByaW50cyBzb21lIGdlbmVyaWMgZXJyb3IKPiBtZXNzYWdlcyBsaWtl
ICJ1bmtub3duIGVycm9yIiwgImNhbm5vdCBsb2FkIGltYWdlIi4gV2hpY2ggZG9lc24ndCB0ZWxs
Cj4gbXVjaCBvZiB0aGUgbmF0dXJlIG9mIHRoZSBpc3N1ZSBhbmQgd2hhdCBoYXBwZW5lZC4KPgo+
IFNvIG15IHBhdGNoIGFkZHJlc3NlcyB0aGUgY29tbWFuZCBlcnJvciBtZXNzYWdlIGFuZCBwcmlu
dHMgdGhlIGVycm9yCj4gYmFzZWQgb24gdGhlIHJldHVybiB2YWx1ZSBvZiB0aGUgZnVuY3Rpb25z
IG9yIGVsc2UgcHJpbnRzIHRoZSBzdGF0dXMKPiBjb2RlIHJldHVybmVkIGJ5IHRoZSBmdW5jdGlv
bnMuCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+IGluZGV4IDg2OTMwN2JmMy4u
YzBlZjM3NDg5IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVy
LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCj4gQEAgLTkxLDcg
KzkxLDcgQEAgZ3J1Yl9jaGFpbmxvYWRlcl9ib290ICh2b2lkICpjb250ZXh0KQo+ICAgICAgICAg
ICAgfQo+ICAgICAgICB9Cj4gICAgICAgZWxzZQo+IC0gICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX09TLCAidW5rbm93biBlcnJvciIpOwo+ICsgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX09TLCAiY2Fubm90IHN0YXJ0IGltYWdlIDB4JSIKPiBQUkl4R1JVQl9FRklfVUlOVE5f
VCwgc3RhdHVzKTsKPiAgICAgfQo+Cj4gICBpZiAoZXhpdF9kYXRhKQo+IEBAIC0zNDYsOCArMzQ2
LDEyIEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChncnViX2NvbW1hbmRfdCBjbWQKPiBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCj4gICAgIHsKPiAgICAgICBpZiAoc3RhdHVzID09IEdSVUJfRUZJ
X09VVF9PRl9SRVNPVVJDRVMpCj4gICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9N
RU1PUlksICJvdXQgb2YgcmVzb3VyY2VzIik7Cj4gKyAgICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBH
UlVCX0VGSV9VTlNVUFBPUlRFRCkKPiArICAgICAgIGdydWJfZXJyb3IoR1JVQl9FUlJfQkFEX09T
LCAiaW1hZ2UgaXMgbm90IHN1cHBvcnRlZCIpOwo+ICsgICAgICBlbHNlIGlmIChzdGF0dXMgPT0g
R1JVQl9FRklfSU5WQUxJRF9QQVJBTUVURVIpCj4gKyAgICAgICBncnViX2Vycm9yKEdSVUJfRVJS
X0JBRF9BUkdVTUVOVCwgImludmFsaWQgYXJndW1lbnQiKTsKPiAgICAgICBlbHNlCj4gLSAgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFnZSIpOwo+ICsg
ICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UgMHgl
Igo+IFBSSXhHUlVCX0VGSV9VSU5UTl9ULCBzdGF0dXMpOwo+Cj4gICAgICAgZ290byBmYWlsOwo+
ICAgICB9Cj4KPiBDaGVja2luZyBlcnJvciBtZXNzYWdlcyBpcyBpbXBvcnRhbnQgYW5kIG1heSBz
YXZlIHRpbWUgZm9yIHVzZXJzIG9yCj4gcHJvZmVzc2lvbmFscy4gU28gcGxlYXNlIGxldCBtZSBr
bm93IGZvciBhbnkgaW1wcm92ZW1lbnQsIGFkanVzdG1lbnQKPiBvciBhbnkgb3RoZXIgZmVlZGJh
Y2suCj4KPiBUaGFua3MgYmVzdCByZWdhcmRzIGtoYWFsaWQKPgo+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
PiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
