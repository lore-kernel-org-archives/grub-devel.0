Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5210AC83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:52:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTLr-0004H6-5a; Wed, 09 Jul 2025 07:52:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZTLS-00048E-Uz
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:52:18 -0400
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZTLO-0007Us-CG
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:52:14 -0400
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-40b71debe9aso1659694b6e.2
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 04:52:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752061926; x=1752666726; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BCqFakGIk4vbG0VeZmiBRHS6LkagM1HzUgwJTNqT0t0=;
 b=YqaACsJyMr6Iw2UnytvJA3l15bQUexSaeVvmGKfbfF+3P9VxfeEi0ZyOmk8bPm5UJc
 RdmwNQz8fv43d0xvTcFfqrTMbM20caV1ZtfO2kR+IqWkYb14xO6CQBrjCspB618y+Fap
 9vJK3GSdKyUDfEtHIfbn5qVIjElmVZnzv+yh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752061926; x=1752666726;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BCqFakGIk4vbG0VeZmiBRHS6LkagM1HzUgwJTNqT0t0=;
 b=NFqD7QM0YuAA2E2/w4EmKEb3XNr8U5cdJCYpfdh1XojyIaLufk76hewyibNMOJckxf
 7e/7U+QdU8mwSVn5aiYYqDXGUAOQ3r+GCHSNQYV7DBFy6Rg9uB+ruHgN7SOOkBO0+2L5
 k/uGjuNhGwWmPWGIzG1LB5VRLra4mQTgw5nwUF6rt6qn5oBu/GJAziCEAdaZOggxB1r6
 QY0An4ewHyDjyZfPPakzRUU13p97UFUoSseMbUOZ7KNfEk97fTXZ3xIAVRIxbyUal8CG
 wc5otSd1zeBOA7hbxv8KBIUBgJJ7LcZ8yA//bdlomKtt5zXsZocNoAt3UGFXIoYiTzlo
 E3Xw==
X-Gm-Message-State: AOJu0Ywp4AHaAVKFPDiB9ZkTwbctIGzOrOFQSWBN560Abi7f4+ucYYbo
 9CbamWyB+/iAjtX/HxA3mJmwf9odICj6w9hfhRVZRsAaShWP3kg1WUA34KcmG4oRUWjX4J/hJ+S
 o0Wlpd3B5Qnf6JCL1aqGEeQJqlyYdLhSJkjWxXsETWw==
X-Gm-Gg: ASbGnctC8NA2HUcO0kEIeHi1quDqKehtUaal+x5ZMAEa56pbkVlcFMKGDh6BAzRvqfO
 xH8WINrZ8wlKIG/XV50eWW4qfTsYqfE1i28duBfUoyti4ZGVGQGSnziOrHVWhyh4I4+GjFUnDkP
 6lJPB4cFcwJWSqe/lmsg8AnBQ6rrsTtudjse4+yncmNw==
X-Google-Smtp-Source: AGHT+IEpddCZacVGLNPUAi9c/kF+2AW8JbK6cl3WwqSmT1XPHwMuPj78+yl7AeyEvMgUCKrd+44UgrW6OELcxj5wmZ8=
X-Received: by 2002:a05:6808:189c:b0:406:1e0c:319d with SMTP id
 5614622812f47-412bc1209fbmr1506550b6e.19.1752061926322; Wed, 09 Jul 2025
 04:52:06 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-6-frediano.ziglio@cloud.com>
 <CAG7k0EqSAbJ2yX5gfkF5gKkafFhfvO=_0h8D8H0FFm9dXdqwAg@mail.gmail.com>
In-Reply-To: <CAG7k0EqSAbJ2yX5gfkF5gKkafFhfvO=_0h8D8H0FFm9dXdqwAg@mail.gmail.com>
Date: Wed, 9 Jul 2025 12:51:55 +0100
X-Gm-Features: Ac12FXwg_Z7bl9teZM5oEXD9JB_Xope1ppWtN_pwmpXZCgiVD94gwMTvUAfHOAQ
Message-ID: <CACHz=ZiM+a+k8aiYtNJQERkzLOEZOEhJrUnFYpUUojgF002FSw@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] arm64/xen: Allows to use kernel command line from
 first module
To: Ross Lagerwall <ross.lagerwall@citrix.com>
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

T24gV2VkLCBKdWwgOSwgMjAyNSBhdCAxMTo0N+KAr0FNIFJvc3MgTGFnZXJ3YWxsCjxyb3NzLmxh
Z2Vyd2FsbEBjaXRyaXguY29tPiB3cm90ZToKPgo+IE9uIFR1ZSwgSnVsIDgsIDIwMjUgYXQgODoy
NuKAr1BNIEZyZWRpYW5vIFppZ2xpbyB2aWEgR3J1Yi1kZXZlbAo+IDxncnViLWRldmVsQGdudS5v
cmc+IHdyb3RlOgo+ID4KPiA+IEZvciBBUk02NCBjb21tYW5kIGxpbmVzIGFyZSBwYXNzZWQgdXNp
bmcgZGV2aWNlIHRyZWUsIGZvcgo+ID4geDg2XzY0IHdlIG5lZWQgdG8gdXNlIExvYWRPcHRpb25z
IHB1dHRpbmcgYm90aCBYZW4gYW5kIGtlcm5lbAo+ID4gYXJndW1lbnRzLgo+ID4gT24geDg2XzY0
IHRoZSBMb2FkT3B0aW9ucyBpcyBjb21wb3NlZCBieSAyIHBhcnRzLCBFRkkgb3B0aW9ucwo+ID4g
YW5kIFhlbiBvcHRpb25zLiBUaGUgWGVuIG9wdGlvbnMgaXMgY29tcG9zZWQgYnkgWGVuIG9wdGlv
bnMgYW5kLAo+ID4gb3B0aW9uYWxseSwga2VybmVsIG9wdGlvbnMuCj4gPiBJbiBvcmRlciB0byBo
YXZlIG9wdGlvbnMgZm9yIGJvdGggWGVuICh4ZW5faHlwZXJ2aXNvcikgYW5kIGtlcm5lbAo+ID4g
KGZpcnN0IHhlbl9tb2R1bGUpIGNvbXBvc2UgdGhlIGNvbW1hbmQgbGluZXMuCj4gPgo+ID4gU2ln
bmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgo+
ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIHwgMjUgKysrKysr
KysrKysrKysrKysrKysrKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvYXJt
NjQveGVuX2Jvb3QuYyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYwo+ID4gaW5k
ZXggNjRmNjg1ZGU2Li5iZjY2ZGIzZWIgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVy
L2FybTY0L3hlbl9ib290LmMKPiA+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jv
b3QuYwo+ID4gQEAgLTMwMiw2ICszMDIsMjkgQEAgZmFpbDoKPiA+Cj4gPiAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfSU8sICJmYWlsZWQgdG8gaW5zdGFsbC91cGRhdGUgRkRUIik7Cj4g
PiAgI2Vsc2UKPiA+ICsgIGNvbnN0IGNoYXIgKnhlbl9jbWRsaW5lLCAqc3RhcnQgPSAicGxhY2Vo
b2xkZXIgLS0gIjsKPiA+ICsgIGNoYXIgKm5ld19jbWRsaW5lOwo+ID4gKwo+ID4gKyAgLyogQ29u
Y2F0ZW5hdGUgWGVuIGNvbW1hbmQgbGluZSB3aXRoIGtlcm5lbCBjb21tYW5kIGxpbmUgKi8KPiA+
ICsgIGlmICghbW9kdWxlX2hlYWQgfHwgIW1vZHVsZV9oZWFkLT5jbWRsaW5lIHx8ICFtb2R1bGVf
aGVhZC0+Y21kbGluZV9zaXplKQo+ID4gKyAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiA+ICsK
PiA+ICsgIHhlbl9jbWRsaW5lID0geGVuX2h5cGVydmlzb3ItPmNtZGxpbmUgPyB4ZW5faHlwZXJ2
aXNvci0+Y21kbGluZSA6ICIiOwo+ID4gKyAgaWYgKGdydWJfc3RybmNtcCh4ZW5fY21kbGluZSwg
Ii0tICIsIDMpID09IDAgfHwKPiA+ICsgICAgICBncnViX3N0cnN0cih4ZW5fY21kbGluZSwgIiAt
LSAiKSAhPSBOVUxMKQo+ID4gKyAgICBzdGFydCA9ICIiOwo+ID4gKyAgbmV3X2NtZGxpbmUgPQo+
ID4gKyAgICBncnViX3hhc3ByaW50ZiAoIiVzJXMgLS0gJXMiLCBzdGFydCwgeGVuX2NtZGxpbmUs
IG1vZHVsZV9oZWFkLT5jbWRsaW5lKTsKPiA+ICsgIGlmICghbmV3X2NtZGxpbmUpCj4gPiArICAg
IHJldHVybiBncnViX2Vycm5vOwo+ID4gKwo+ID4gKyAgZ3J1Yl9mcmVlICh4ZW5faHlwZXJ2aXNv
ci0+Y21kbGluZSk7Cj4gPiArICBncnViX2ZyZWUgKG1vZHVsZV9oZWFkLT5jbWRsaW5lKTsKPiA+
ICsgIHhlbl9oeXBlcnZpc29yLT5jbWRsaW5lID0gbmV3X2NtZGxpbmU7Cj4gPiArICB4ZW5faHlw
ZXJ2aXNvci0+Y21kbGluZV9zaXplID0gZ3J1Yl9zdHJsZW4gKG5ld19jbWRsaW5lKTsKPgo+IEkg
dGhpbmsgdGhpcyBpcyBzdXBwb3NlZCB0byBpbmNsdWRlIHRoZSBOVUwgdGVybWluYXRvci4KPgoK
WWVzLCBjaGFuZ2luZy4KCj4gUm9zcwoKVGhhbmtzLAogIEZyZWRpYW5vCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
