Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B5C6D64078
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 19:08:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9UKu-0007Ns-Es; Fri, 08 Nov 2024 14:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9UKq-0007N7-UK
 for grub-devel@gnu.org; Fri, 08 Nov 2024 14:07:56 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9UKo-00021I-TL
 for grub-devel@gnu.org; Fri, 08 Nov 2024 14:07:56 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6cbe9914487so15367276d6.1
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 11:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1731092873;
 x=1731697673; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=AUZPxEnnRQKTWKo2UqkF4IJp1MOEvKVti0rYf9bh9xk=;
 b=oIs5oKr0f82FvOxCBOP/RwKhWPVuaBe6x9mmgQkADtJvmeFkPeoVUSEvVmOGbJxciI
 RPzoCP/PYCFgGNm3+iHfAU0rCQKcr4ROrDKtuwefinLTfcV/jSrW9DE6ZmVqEovXPtX7
 u70GB9vJDGfkM1Vrc/qrutrbgRK+dwQicHjHO7fkoK/6zcREDTA8F8cnQGt/WyJ0GYKh
 WkVzwdxJaXT1Hyby6I532OFp3Tz9WY83IObePonFV7pnbMSjyrIzR5ZkZljtbCSN/vOz
 v+W6UFXjUnZ30ZNAqXi6q3GL1xFDPBaxXb+cNSpCZ/7rZH4ry8+yJ223xEccJM6r5+F4
 GFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731092873; x=1731697673;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=AUZPxEnnRQKTWKo2UqkF4IJp1MOEvKVti0rYf9bh9xk=;
 b=kLPphGOUJIf59iaDyRuKn/Pvb2O0qBc1KbCN/QGVUP4zCw3gT5rr97T2GS/6DtoRRc
 yzzVl3ox1fi36+dGSRdmcQKhNbbLenw/G+Lg9BANch3k9MBpu1TVrHhu7jBKToLvQJPJ
 DEVEFtjZjeXqvs2RlhEB+nXvH1ATP5qd1CjvtVwsjM4xtXfhy9BYFUNSvPadmQmu/y7k
 Cs9aHvxlSmzXl0mecN5lz8YxkySEZ6gTvMqF9L9KKg1ipPThtVhpFbzCkRURsgyCIQTD
 hj13jltJro2NCPHV/fvz6ekCfCuc7DDjowIyEb604HeornZioKNSAvXrZUyLWjbdr5Ov
 XGtQ==
X-Gm-Message-State: AOJu0YwWaaE9eTflvjqYyJGRarH/1C54/zc0Ilr56nEB9G1RuWo5b1rf
 nfnfX4Aw6CY814v4R1Zi9BS/CfwwPiu5NIJmQ0+JtsdUoiREpi6TsGjHdtW7VUuq4K8QWJbZPJY
 iZg==
X-Google-Smtp-Source: AGHT+IHfWf8slNwEC1hB8WQ4Pk6TDlB+rdkjvAPivM6FEobQgRNCicB3vQk+u8FurKYMfJxPqvPPpg==
X-Received: by 2002:a05:6214:4288:b0:6cb:e6b2:4a84 with SMTP id
 6a1803df08f44-6d39e17e6b6mr52752446d6.14.1731092873282; 
 Fri, 08 Nov 2024 11:07:53 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6d3961ecc6fsm22150166d6.45.2024.11.08.11.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Nov 2024 11:07:53 -0800 (PST)
Date: Fri, 8 Nov 2024 13:07:45 -0600
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Cc: Andrew Hamilton <adhamilt@gmail.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] docs: Fix incorrect and potentially confusing language
 and minor formatting
Message-ID: <20241108130745.38864d88@crass-HP-ZBook-15-G2>
In-Reply-To: <20240906013711.375113-1-development@efficientek.com>
References: <20240906013711.375113-1-development@efficientek.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

UGluZy4gV29uZGVyaW5nIHdoYXQgbWlnaHQgYmUgaG9sZGluZyB0aGlzIHVwIGZyb20gYmVpbmcg
bWVyZ2VkPwoKR2xlbm4KCk9uIFRodSwgIDUgU2VwIDIwMjQgMjA6Mzc6MTEgLTA1MDAKR2xlbm4g
V2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4gd3JvdGU6Cgo+IFNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gLS0t
Cj4gIGRvY3MvZ3J1Yi50ZXhpIHwgMTUgKysrKysrKy0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2Vk
LCA3IGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3Mv
Z3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBpbmRleCA2M2U3OTZhM2E3MzguLmU2ZTVlZmEw
NWU2YyAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIudGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhp
Cj4gQEAgLTQ1MzgsMTEgKzQ1MzgsMTIgQEAgZmlsZXMuCj4gIAo+ICBAbm9kZSBlbXVuZXRfbW9k
dWxlCj4gIEBzZWN0aW9uIGVtdW5ldAo+IC1UaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZv
ciBhbiBlbXVsYXRlZCBuZXR3b3JrIGNhcmQgaW4gR1JVQi4KPiArVGhpcyBtb2R1bGUgcHJvdmlk
ZXMgc3VwcG9ydCBmb3IgbmV0d29ya2luZyBpbiBHUlVCIG9uIHRoZSBlbXUgcGxhdGZvcm0uCj4g
IAo+ICBAbm9kZSBlbXVwY2lfbW9kdWxlCj4gIEBzZWN0aW9uIGVtdXBjaQo+IC1UaGlzIG1vZHVs
ZSBwcm92aWRlcyBzdXBwb3J0IGZvciBhbiBlbXVsYXRlZCBQQ0kgYnVzIGluIEdSVUIuCj4gK1Ro
aXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIGFjY2Vzc2luZyB0aGUgUENJIGJ1cyBpbiBH
UlVCIG9uIHRoZSBlbXUKPiArcGxhdGZvcm0uCj4gIAo+ICBAbm9kZSBlcm9mc19tb2R1bGUKPiAg
QHNlY3Rpb24gZXJvZnMKPiBAQCAtNDc4NCw4ICs0Nzg1LDggQEAgaW1hZ2Ugc3VwcG9ydCwgYW5k
IGljb24gc3VwcG9ydC4KPiAgCj4gIEBub2RlIGdmeHRlcm1fbW9kdWxlCj4gIEBzZWN0aW9uIGdm
eHRlcm0KPiAtVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgZGlzcGxheWluZyBhIGdy
YXBoaWNhbCB0ZXJtaW5hbCBpbnRlcmZhY2UgZnJvbQo+IC1HUlVCLgo+ICtUaGlzIG1vZHVsZSBw
cm92aWRlcyBzdXBwb3J0IGZvciBkaXNwbGF5aW5nIGEgdGVybWluYWwgYW5kIG1lbnUgaW50ZXJm
YWNlIGZyb20KPiArR1JVQiB1c2luZyBncmFwaGljcyBtb2RlLgo+ICAKPiAgQG5vZGUgZ2Z4dGVy
bV9iYWNrZ3JvdW5kX21vZHVsZQo+ICBAc2VjdGlvbiBnZnh0ZXJtX2JhY2tncm91bmQKPiBAQCAt
NTEwNSw4ICs1MTA2LDcgQEAgYXQgdGhlIHRpbWUgb2Ygd3JpdGluZy4KPiAgQG5vZGUgbWVtZGlz
a19tb2R1bGUKPiAgQHNlY3Rpb24gbWVtZGlzawo+ICBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBw
b3J0IGZvciBhIG1lbWRpc2sgZGV2aWNlLiBBIG1lbWRpc2sgaXMgYSBtZW1vcnkgbWFwcGVkCj4g
LWVtdWxhdGVkIGRpc2sgbGlrZWx5IG9ubHkgcG9zc2libGUgaW4gbGVnYWN5IGVudmlyb25tZW50
IHN1Y2ggYXMgd2l0aCBhIGxlZ2FjeQo+IC1CSU9TIG9wZXJhdGluZyBpbiAxNi1iaXQgbW9kZS4K
PiArZW11bGF0ZWQgZGlzay4KPiAgCj4gIEBub2RlIG1lbXJ3X21vZHVsZQo+ICBAc2VjdGlvbiBt
ZW1ydwo+IEBAIC01NDc1LDggKzU0NzUsNyBAQCBsaWtlIGludGVyZmFjZSB0byBzb21lIEdSVUIg
aW50ZXJuYWwgZGF0YS4KPiAgCj4gIEBub2RlIHByb2dyZXNzX21vZHVsZQo+ICBAc2VjdGlvbiBw
cm9ncmVzcwo+IC1UaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciBzaG93aW5nIGZpbGUg
bG9hZGluZyBwcm9ncmVzcyB0byB0aGUKPiAtdGVybWluYWwuCj4gK1RoaXMgbW9kdWxlIHByb3Zp
ZGVzIHN1cHBvcnQgZm9yIHNob3dpbmcgZmlsZSBsb2FkaW5nIHByb2dyZXNzIHRvIHRoZSB0ZXJt
aW5hbC4KPiAgCj4gIEBub2RlIHB4ZV9tb2R1bGUKPiAgQHNlY3Rpb24gcHhlCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
