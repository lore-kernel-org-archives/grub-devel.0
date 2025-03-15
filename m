Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDC74C28B28
	for <grub-devel@archiver.kernel.org>; Sat, 15 Mar 2025 14:13:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttSGJ-0002Gs-Iw; Sat, 15 Mar 2025 10:13:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.valette@gmail.com>)
 id 1ttOE4-0003EO-IW
 for grub-devel@gnu.org; Sat, 15 Mar 2025 05:54:40 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eric.valette@gmail.com>)
 id 1ttOE2-0003lS-O4
 for grub-devel@gnu.org; Sat, 15 Mar 2025 05:54:40 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-39127512371so1783902f8f.0
 for <grub-devel@gnu.org>; Sat, 15 Mar 2025 02:54:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742032476; x=1742637276; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:reply-to:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=jBbzmE/ylDGfrjdbjEhkq63Xbl+SJ0G+65mIodaA9Ms=;
 b=NB/KFO9A8gsYj0zC7ziFJVJVjGax2TrUiT2wPMmtuTECfEpRBzG73vM/2utxOmxviU
 kpehxst/65hmAV7Cpzw1c0JbkycogjnfDEQ1bpbVt1B84yvJWUYjBXxmcyZSzpT64wGs
 PXfc9w1k28ynLIgpkqflstj6aKq31XMwiRDToKcDgcHBdRsOFxIwfe4qbys7TiaPsqi1
 rruJoawYdMPB6Tijb0qK0b6OU5TPhcjYNPECh2KNuU2PI8iiH7jrkHq/34gi1PiK5GmB
 hlcmbWzTUF/zFiQPmoiQ223ZvvXO0iwkZ+Ot2eUcyS5bFHIRtPpbh9BvE0wKUKYkWKA4
 mhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742032476; x=1742637276;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:reply-to:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=jBbzmE/ylDGfrjdbjEhkq63Xbl+SJ0G+65mIodaA9Ms=;
 b=uACjpP0x+LPEXVyQzpwRgu70gDSuTWpqgWjme2Q6HD/L8qxAxnw6fYLnmC3iMtnFCA
 8UYyZX5xGQjULj5mBDuYmhD0P6Pb7EyEP/d6VCSgEqYLlSlgyY1WYkg7jcXhJuyJtQWV
 6R2oeF441722jU8O50NI9NiqC9gRoofcGJskNjIjS9ERBlHsPZJJC9urpOPYRQfuQ7qC
 xMcqdmJopYvDz2LZsxn5C/v7GBgDrk1Wl+Wdry+tWvjl9dULSyWese/qhCGYh5xttbAW
 IEvoBcPl3P+K/dDKHZ0M98QRJxlxUWL35jRjk+nT+9sMYybZZuUKbfAJ0/WeP37ocj4+
 XCTw==
X-Forwarded-Encrypted: i=1;
 AJvYcCU/nGQMFRakjchhSQL3guNJ74MSAYiozDgG/jtc8fyzeceM+DID1MDzh8RyO4z3AhxdwJS2xKaLmZXN@gnu.org
X-Gm-Message-State: AOJu0YxdhmIt8rsYnYyhbX5tvYdinYnegjSculPH4p+C++KZYUuHsVAf
 EMIn8y+l/KgO3+ikl6Tz43EUmkVe1BSXHywK6e9DWIjL2I/euyrF
X-Gm-Gg: ASbGncvilcNiiJgM6w1g8zzIuURoKEVaqPEQFU8V8dvWGMoTCE37DqNSdVAANAA6+ay
 jMgosgNIdfMuNfKWVjeUK2ec8ccOaBvxfWdORsms8kRJKTWpRjNSBhekuh79M2EI4yBfcHpc4HZ
 NEQKOjLwt3uXyKsZSchfZa7L98DGYnk5nZQ9qIp+Yqd7Bn7kAE/vOkm+c+rG+4OCAOKGa28J/T7
 bNYEq5Bovmlixfw+qBEHT/JcgMdBYNwZ2On31mArMnmuER9bzOTB+OK3bkU80aUQK3Tgr40tJv7
 u5qjz3P2gq4uNR7Qx5NFrMSYxWuLmQvYIZgtW4/b8JDLLe8IBqaxXjHqPPpr4wcoOXqT31Xd6FC
 2vM8pIL5MGnU9pKooMKgXgQvvZdUugm3Sh3++HNt9Abz9+HIsxH+s1Nwpc97HbCaBPpahx79SA7
 IvfHD6ViUD
X-Google-Smtp-Source: AGHT+IEdhNLt3vBVUesVYipH2HWvVvCq8FhBuJ/Y6bOFGqih/OVbOGn/02IvTvN10LVzAGnmMplWnQ==
X-Received: by 2002:a05:6000:1f8e:b0:391:3fd2:610f with SMTP id
 ffacd0b85a97d-3971d616c90mr8629405f8f.13.1742032475601; 
 Sat, 15 Mar 2025 02:54:35 -0700 (PDT)
Received: from ?IPV6:2a01:cb08:8b81:9c00:f010:973c:e68e:6ae8?
 (2a01cb088b819c00f010973ce68e6ae8.ipv6.abo.wanadoo.fr.
 [2a01:cb08:8b81:9c00:f010:973c:e68e:6ae8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-395c83b6e87sm8750402f8f.32.2025.03.15.02.54.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 15 Mar 2025 02:54:35 -0700 (PDT)
Message-ID: <892ee859-c01e-42c5-9404-5b1540203ad4@gmail.com>
Date: Sat, 15 Mar 2025 10:54:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Segfault with NTFS CVE fixes
To: Felix Zielcke <fzielcke@z-51.de>,
 The development of GRUB 2 <grub-devel@gnu.org>
Cc: 1100470@bugs.debian.org, 1100470-forwarded@bugs.debian.org
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
Content-Language: fr, en-US
From: Eric Valette <eric.valette@gmail.com>
In-Reply-To: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=eric.valette@gmail.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 15 Mar 2025 10:13:11 -0400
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

T24gMTUvMDMvMjAyNSAwODo1NCwgRmVsaXggWmllbGNrZSB3cm90ZToKPiBIaSwKPgo+IG9uIERl
YmlhbiB3ZSBnb3QgYSBidWcgcmVwb3J0IHdpdGggYSBzZWdmYXVsdCBpbiBncnViLW1vdW50IHdo
ZW4gd2UKPiBhZGRlZCB0aGUgQ1ZFIGZpeGVzIHRvIGl0Ogo+Cj4gaHR0cHM6Ly9idWdzLmRlYmlh
bi5vcmcvY2dpLWJpbi9idWdyZXBvcnQuY2dpP2J1Zz0xMTAwNDcwCj4KPiBJdCBjcmFzaGVzIG9u
IGFsbCAzIFdpbmRvd3MgTlRGUyBQYXJ0aXRpb25zIHdpdGggdGhpczoKPgo+IFByb2dyYW0gcmVj
ZWl2ZWQgc2lnbmFsIFNJR1NFR1YsIFNlZ21lbnRhdGlvbiBmYXVsdC4KPiBEb3dubG9hZCBmYWls
ZWQ6IEludmFsaWQgYXJndW1lbnQuICBDb250aW51aW5nIHdpdGhvdXQgc291cmNlIGZpbGUKPiAu
L29iai9ncnViLXBjLy4uLy4uL2dydWItY29yZS9mcy9udGZzLmMuCj4gMHgwMDAwNTU1NTU1NTdk
ZTM0IGluIGZpbmRfYXR0ciAoYXQ9YXRAZW50cnk9MHg1NTU1NTU2OTRlYTAsCj4gICAgICAgYXR0
cj1hdHRyQGVudHJ5PTEyOCAnXDIwMCcpIGF0IC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6Mzkw
Cj4gd2FybmluZzogMzkwICAgIC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6IE5vIHN1Y2ggZmls
ZSBvciBkaXJlY3RvcnkKPgo+IExpbmUgMzkwIGlzIHRoZSBzYW1lIEFGQUlDUyBvbiB1cHN0cmVh
bSBncnViLmdpdCBhbmQgRGViaWFuIHBhY2thZ2luZzoKPgo+IHdoaWxlIChhdC0+YXR0cl9jdXIg
PCBtZnRfZW5kICYmICphdC0+YXR0cl9jdXIgIT0gMHhGRikKPgo+IEkgZG9uJ3Qga25vdyB3aGF0
IGlzIHNwZWNpYWwgb24gdGhlaXIgTlRGUyBwYXJ0aXRpb25zLiBJIGNhbid0Cj4gcmVwcm9kdWNl
IHRoaXMgd2l0aCBteSBvd24gZHVhbC1ib290IHN5c3RlbS4KPgpKdXN0IGZvciB0aGUgcmVjb3Jk
IDoKCiDCoMKgwqAgMSkgTlRGUyBmcyBoYXZlIGJlZW4gY3JlYXRlZCB1c2luZyBXMTAgb3IgVzEx
IHRvb2xzLAoKIMKgwqDCoCAyKSBJIGRpZCBydW4gZnJvbSB3aW5kb3dzIGNtZCBsaW5lwqAgY2hr
ZHNrIC9yIC94IC9mIG9uIG9uZSBvZiB0aGUgCnRocmVlIE5URlMgZnMgdHJpZ2dlcmluZyB0aGUg
cHJvYmxlbSwKCiDCoMKgwqAgMykgbm8gZXJyb3IgZm91bmQKCiDCoMKgwqAgNCkgQnV0IGl0IHN0
aWxsIHNlZ2ZhdWx0LAoKLS0gCkVyaWMgVmFsZXR0ZQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
