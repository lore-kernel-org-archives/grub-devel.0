Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5431DC3DA7F
	for <grub-devel@archiver.kernel.org>; Mon, 12 Aug 2024 22:55:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sddwA-0006C6-JK; Mon, 12 Aug 2024 18:54:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1sddw9-0006By-7w
 for grub-devel@gnu.org; Mon, 12 Aug 2024 18:54:49 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1sddw1-0000bO-83
 for grub-devel@gnu.org; Mon, 12 Aug 2024 18:54:49 -0400
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BC21C3F162
 for <grub-devel@gnu.org>; Mon, 12 Aug 2024 22:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723503278;
 bh=n60LPuTJZqgPaxkwImWII3+ONKJ6u7BN5KFueT9xxxo=;
 h=Message-ID:Date:MIME-Version:Subject:To:References:Cc:From:
 In-Reply-To:Content-Type;
 b=rM46vUo0a9qA+xJlLrLeSXrw3T5KYgQ34YJnNF4P2EEKvKujwCnYZsBJL+vUYc5IX
 cd6s2JULZgyrEWY6KPaGch4lRzVYm84OxKdej6Xz3HKP+To2YwilIAL49Qu2aSIj25
 /G0ZBJOR1VyReOAQObkhU+MjKJJbDAOwTWc+F0aKeVLaJ1PbLQY6H/9rXkQxg7l/nW
 ONsYbG2/ON+6PsHPRk1ZDhF/eKalsUFTKgdunEsxWVbzK8wMLzVDjFeXBom3eEgZqk
 /7m3n3fr5+s4ThLmGvCto2OVOxrf7R724QtX0v3bKUu0XFIfQ/0XTnUFem0jZUiokJ
 woHGfwQg/Dcjw==
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-a7bcaa94892so376913666b.0
 for <grub-devel@gnu.org>; Mon, 12 Aug 2024 15:54:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723503278; x=1724108078;
 h=content-transfer-encoding:in-reply-to:from:cc:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=n60LPuTJZqgPaxkwImWII3+ONKJ6u7BN5KFueT9xxxo=;
 b=aFP/XruvxGEi+GnulfY42j2P649BqY1b6cyiOKldA1ukTs6roDKb2y4a9sHXme+P1+
 doop7QzDnKlRyE3EKTeGy/dn1aIys6L9SZPv6Jp5P4fIUgcKujiUsOW7/N0dWBJcsQez
 CLW1MSnY/nBuge5GqzkL2tD05JfF9ioHGSPzpABzhXxiJ2B62/jhThv3taSOjgpth7y3
 wJrl3WsEgUQkhzN6Xt1reqMzNb5fxWlhtHKYtEa0bf7LlfU1l3o91d3CrW70hN/Rp4do
 Tv5FFJWK5EgKMkcZcyPLGrq9uu3m477dejpP+BOe4vxUifMaD4RMNmU7Agp3QxveseZT
 +f4w==
X-Gm-Message-State: AOJu0YxhfasTXWl6PC6niwrgU5PMx5UU6e3axWLfr3E9HrFVM0Z2jPRF
 xICbvV6/N/oX1XzuK+gwrcatgJ9sQsgvQPkhaHEsmW9dSSJq+spd/quUWlnv2ChnbAMM2vfs+NA
 qN2gXtguqpmPNrTGw1g5VpbdnWRcYGuPaTS+enoC2jFKoAtRXzac0sFYfAUnyTMjt
X-Received: by 2002:a17:907:9411:b0:a7a:c106:3640 with SMTP id
 a640c23a62f3a-a80ed2d4853mr103799066b.66.1723503277980; 
 Mon, 12 Aug 2024 15:54:37 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGJQuFX3/HpTfMXP49kTr5AfbzoyjTNQ4bo0PzDtEHiHw/y9L2KXibI4laIIpIwjgop+ATzNA==
X-Received: by 2002:a17:907:9411:b0:a7a:c106:3640 with SMTP id
 a640c23a62f3a-a80ed2d4853mr103797966b.66.1723503277470; 
 Mon, 12 Aug 2024 15:54:37 -0700 (PDT)
Received: from ?IPV6:2a02:3030:6e0:51e2:ad96:b9aa:51ff:fbc0?
 ([2a02:3030:6e0:51e2:ad96:b9aa:51ff:fbc0])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a80f4181a4esm17066466b.193.2024.08.12.15.54.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 12 Aug 2024 15:54:36 -0700 (PDT)
Message-ID: <6d86ccab-49ff-4c53-8b65-d12b960e7171@canonical.com>
Date: Tue, 13 Aug 2024 00:54:34 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] efi/chainloader: Do not print device path of chainloaded
 file
To: Mate Kukri <mate.kukri@canonical.com>
References: <20240802105202.51473-1-mate.kukri@canonical.com>
Content-Language: en-US
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20240802105202.51473-1-mate.kukri@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.126,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOC8yLzI0IDEyOjUyLCBNYXRlIEt1a3JpIHdyb3RlOgo+IFVzZXJzIGhhdmUgbm8gcmVhc29u
IHRvIHNlZSB0aGlzIHdpdGhvdXQgZXhwbGljaXRseSBhc2tpbmcgZm9yIGl0LCBhbmQKPiBpdCBj
YW4gYnJlYWsgZ3JhcGhpY2FsIGJvb3QuCgpJZiB5b3Ugd2FudGVkIHVzZXJzIHRvIGJlIGFibGUg
dG8gZXhwbGljaXRseSBhc2sgZm9yIHRoZSB0aGUgb3V0cHV0LCB5b3UgCmNvdWxkIHVzZToKCiAg
ICAgZ3J1Yl9kcHJpbnRmICgibG9hZGVyIiwgLi4uKQoKJ3NldCBkZWJ1Zz1sb2FkZXInIHRoZW4g
d291bGQgcHJvdmlkZSB0aGUgb3V0cHV0LgoKQnV0IEkgZG9uJ3Qgc2VlIGdvb2QgcmVhc29uIHRv
IHJlcXVpcmUgc3VjaCBkZWJ1ZyBvdXRwdXQuCgpBY2tlZC1ieTogSGVpbnJpY2ggU2NodWNoYXJk
dCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgoKPiAKPiBTaWduZWQtb2ZmLWJ5
OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gLS0tCj4gICBncnViLWNv
cmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jIHwgNCAtLS0tCj4gICAxIGZpbGUgY2hhbmdlZCwg
NCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hh
aW5sb2FkZXIuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKPiBpbmRleCBl
YjgzM2I2NzguLjExYjY0YWMxYiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9j
aGFpbmxvYWRlci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+
IEBAIC0xODMsNyArMTgzLDYgQEAgbWFrZV9maWxlX3BhdGggKGdydWJfZWZpX2RldmljZV9wYXRo
X3QgKmRwLCBjb25zdCBjaGFyICpmaWxlbmFtZSkKPiAgICAgLyogRmlsbCB0aGUgZmlsZSBwYXRo
IGZvciB0aGUgZGlyZWN0b3J5LiAgKi8KPiAgICAgZCA9IChncnViX2VmaV9kZXZpY2VfcGF0aF90
ICopICgoY2hhciAqKSBmaWxlX3BhdGgKPiAgIAkJCQkgICsgKChjaGFyICopIGQgLSAoY2hhciAq
KSBkcCkpOwo+IC0gIGdydWJfZWZpX3ByaW50X2RldmljZV9wYXRoIChkKTsKPiAgICAgaWYgKGNv
cHlfZmlsZV9wYXRoICgoZ3J1Yl9lZmlfZmlsZV9wYXRoX2RldmljZV9wYXRoX3QgKikgZCwKPiAg
IAkJICAgICAgZGlyX3N0YXJ0LCBkaXJfZW5kIC0gZGlyX3N0YXJ0KSAhPSBHUlVCX0VSUl9OT05F
KQo+ICAgICAgIHsKPiBAQCAtMjcwLDkgKzI2OSw2IEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChn
cnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ICAgICAgICAgZmls
ZV9wYXRoID0gbWFrZV9maWxlX3BhdGggKGRwLCBmaWxlbmFtZSk7Cj4gICAgICAgICBpZiAoZmls
ZV9wYXRoID09IE5VTEwpCj4gICAJZ290byBmYWlsOwo+IC0KPiAtICAgICAgZ3J1Yl9wcmludGYg
KCJmaWxlIHBhdGg6ICIpOwo+IC0gICAgICBncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCAoZmls
ZV9wYXRoKTsKPiAgICAgICB9Cj4gICAKPiAgICAgc2l6ZSA9IGdydWJfZmlsZV9zaXplIChmaWxl
KTsKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
