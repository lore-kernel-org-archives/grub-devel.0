Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 331B3D2F349
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 17:31:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfiEE-00071u-7L; Tue, 13 Jan 2026 12:30:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfiDt-0006vr-5Q
 for grub-devel@gnu.org; Tue, 13 Jan 2026 12:30:31 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfiDq-0001qW-3c
 for grub-devel@gnu.org; Tue, 13 Jan 2026 12:30:28 -0500
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id DB8583F29A
 for <grub-devel@gnu.org>; Tue, 13 Jan 2026 17:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1768325422;
 bh=plZr//3nmzv7vrfFO6hRfqJSABC12z/nR42oxGTnN/E=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=httu+p552CVJ3oWJ1MALv407Ss41ShbvP/D2KVOPoWiZT0O4k8eWk+KPNjblyoOzY
 O7cL02k+PhZcJhTsgGOijpFwnR3xSrX27JVNE4iRe0quuM/U8tctDw+AxT+4elEpRe
 f5T+zPPq4P4OloNRpc4Pr2FyF8MCw+cdk3pL9Vq+T6X4oU5Eo3234UqRnoLuxnXBky
 7EMN8ISbgt7mmdwP4Zm1RXNPRG+/q3H6ZhtzbFzfYIrA5DCvCzT0zA1/YuzBgUzpR2
 H57YwkY2Y1CnkYkXShFsP7eNpKTdTkNxxmfUAbKNUdgPLI8//Qmy/wTIhgyqJNRQir
 KhbgICgzCvBMQfCMd/a2y6XCCjfkm4T2xqlsLIfiZX24aDgdMlb3PwfytOEhz49pRk
 vSINuMror7qXTnrDcY+jUCMY5iSLsFMFYoy1dnM0FBN4ig6Pgp6SclcAVJCGmh9wv1
 3UDIJvRZmq8tK47R6GxbX9Ld91+caFaFh9V9BVmNcaylgkW+MNb26reeKO9PFXliFD
 SFA3SO5T8sWj7R4iizFqM5vuRLDPHNbXSrk0ViRA4pdhV295oGHLPTuzLWO+04RtF4
 ONx1S4uUpygfWPWhhTi1zWePkbKQ2BgFAjxkP0VCRcjC9mdfuYhwCp5GqACTg+2FEu
 X1YXrVfjpgynZV/QtBNSuxBg=
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-65cfea2cedeso9891053eaf.0
 for <grub-devel@gnu.org>; Tue, 13 Jan 2026 09:30:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768325422; x=1768930222;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=plZr//3nmzv7vrfFO6hRfqJSABC12z/nR42oxGTnN/E=;
 b=QXacGLAGKRD+xyaNhOI2Ya6sgLmcRdOl9vX6DfnBofPQxLJnQXVseRxfE/19MuJi9m
 bdmQU1qJ3ggE8aZvIhAA1PKyVMVyz1pkMYtzQpJqMof+eLseD/Nj+7XNgROUhDOm562Y
 eQH0MmI4tU/EjK37lfDe8sFyLwpbD8a2tzVYFRaFt8a/ulWZxQntv18PhSImTlCAC9WM
 oYYvx+iQgZW401rtiiY/Z9rOcVs4CuGTMlHBTmRRRxYcGspRsRg4J8GYMsW9q9JE8Jws
 QaOnV3sgXqmevJ4Ab/tvlkA168gAEjESeWYvt1jqrts/Bo9k++lMluPkXY4X3p9wfgBL
 npGQ==
X-Gm-Message-State: AOJu0YxGEs974lAX7sXFbt2Itw82e7ugAarG9y54edu3/9yZwOSNQN9Y
 q5ZJs+x7AbSzZdKRIXKPs+Me2Ktm8TJKwJn/dTsR47vYRaqWabDHtBZAU8+VLSux2Ek2qEwNlgQ
 pUIJkLXcU8c01IiHjRXw6wMNCiLb/OXFCUo2RmiDodJL0FPhGsmqutzC4UFBm8/i1y8g+PIQUl5
 P81YjUHVR9uMHMSGq3HgJavp2Kw4XMU5w0llFH1Md4UjY=
X-Gm-Gg: AY/fxX6RC6tBLVmSKU98fP47d00GsQewlVjXDMDig4zTnC6mtchavMMkIklkPYwbUB3
 VEq91QG6YDfkC+xySEaTsHzQMPO8YS5eUFyzxkZwDci4lNSo2pi48GEgNuAhtKYNVWiuDBUaGcP
 EfpZNguty7CzJk3zM8kZRCudrp2aSdAeTVueCFobUf8GGTLzGM5Xdu/8dwg2v4yVTJbFxQViui8
 BGpafd47VJAqS5ziAJEvPbEhmB3
X-Received: by 2002:a05:6820:812:b0:65f:6d25:8e0e with SMTP id
 006d021491bc7-65f6d2593e3mr5848950eaf.34.1768325421709; 
 Tue, 13 Jan 2026 09:30:21 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHoSa+W4VXAcX5eqEo4rYiqBIamjhIJ6zRKin7iFlnYpvXw4GSqsydNWkZ446THIrpNhRxxaTzDvpahC1/8GwU=
X-Received: by 2002:a05:6820:812:b0:65f:6d25:8e0e with SMTP id
 006d021491bc7-65f6d2593e3mr5848938eaf.34.1768325421331; Tue, 13 Jan 2026
 09:30:21 -0800 (PST)
MIME-Version: 1.0
References: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
 <CAEaD8JMoxkaj7mZYJzggqkqeVa4EAiSJ+sLEKND4OHzZBV_C0A@mail.gmail.com>
In-Reply-To: <CAEaD8JMoxkaj7mZYJzggqkqeVa4EAiSJ+sLEKND4OHzZBV_C0A@mail.gmail.com>
Date: Tue, 13 Jan 2026 11:30:10 -0600
X-Gm-Features: AZwV_Qhq7wuh2I2-3pdStdMdBDQGhjCTSVYNNYDHpOJI3cD7npTjisOkbf3UkmE
Message-ID: <CAHTA-uZgSa7vqCVj_3i5GN_cqCi=+7n0JASw_tCXHM965HyOsg@mail.gmail.com>
Subject: Re: [RFC] Feature proposal: EFI variable check to enter grub menu
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mitchell.augustin@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Mitchell Augustin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mitchell Augustin <mitchell.augustin@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Scott Fudally <sfudally@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgVmxhZGltaXIsCgpUaGFua3MgZm9yIHRoZSBxdWljayBmZWVkYmFjayEgV2UnbGwgdGFrZSBh
IGxvb2sgYXQgdGhlIGdydWIgc2NyaXB0IG9wdGlvbiBoZXJlLgoKLU1pdGNoZWxsIEF1Z3VzdGlu
CgotTWl0Y2hlbGwgQXVndXN0aW4KCk9uIFR1ZSwgSmFuIDEzLCAyMDI2IGF0IDY6NDfigK9BTSBW
bGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbwo8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOgo+
Cj4gSSBkb24ndCBzZWUgYW55IG5lZWQgZm9yIHRoZSBjaGFuZ2UgaW4gbWVudSBtb2R1bGUuIFlv
dSBjYW4gZG8gdGhlIHNhbWUgYnkgZ3J1YiBzY3JpcHRpbmcuIFlvdSBqdXN0IG5lZWQgYSB3YXkg
dG8gYWNjZXNzIEVGSSB2YXJpYWJsZXMgZnJvbSBncnViIHNoZWxsIGFuZCB0aGVyZSBpcyBhbHJl
YWR5IGEgcGF0Y2ggZm9yIGl0Cj4KPiBSZWdhcmRzCj4KPiBMZSBtYXIuIDEzIGphbnYuIDIwMjYs
IDAwOjAyLCBNaXRjaGVsbCBBdWd1c3RpbiB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUu
b3JnPiBhIMOpY3JpdCA6Cj4+Cj4+IEhpIGFsbCEKPj4KPj4gV2UncmUgaW50ZXJlc3RlZCBpbiBp
bXBsZW1lbnRpbmcgYSBzbWFsbCBmZWF0dXJlIHRoYXQgd291bGQgZHJvcCBpbnRvCj4+IHRoZSBn
cnViIG1lbnUgKHNhbWUgYXMgd2hlbiB3ZSBwcmVzcyBzaGlmdCBvciBmNCkgaWYgc29tZSBuZXcg
RUZJCj4+IHZhcmlhYmxlIGlzIHNldCBieSB0aGUgZmlybXdhcmUuIFRoZSBtb3RpdmF0aW9uIGhl
cmUgaXMgdG8gZW5hYmxlCj4+IGZpcm13YXJlIHZlbmRvcnMgdG8gYWRkIG1lbnUgZW50cmllcyB0
aGF0IHdpbGwgc2V0IHRoaXMgbmV3IEVGSQo+PiB2YXJpYWJsZSBiZWZvcmUgYm9vdGluZyBpbnRv
IHRoZSBkZXZpY2Ugd2l0aCBHUlVCLCBlbmFibGluZyBhbm90aGVyCj4+IG1ldGhvZCB0aHJvdWdo
IHdoaWNoIHdlIGNhbiBhY2Nlc3MgdGhlIGdydWIgbWVudSBvbiBzeXN0ZW1zIHdoZXJlIGl0Cj4+
IGlzIGhpZGRlbiAvIHNraXBwZWQgYnkgZGVmYXVsdC4KPj4KPj4gSSBoYXZlIG5vdCBwcmV2aW91
c2x5IGRvbmUgYW55IHVwc3RyZWFtIGdydWIgZGV2ZWxvcG1lbnQsIHNvIEknbQo+PiBpbnRlcmVz
dGVkIGluIGhlYXJpbmcgd2hldGhlciB0aGlzIGlzIHNvbWV0aGluZyB0aGUgZ3J1YiB0ZWFtIHdv
dWxkCj4+IGNvbnNpZGVyLCBvciBpZiB0aGVyZSBhcmUgYW55IHRlY2huaWNhbCBjb25jZXJucy4K
Pj4KPj4gTXkgdGhvdWdodCBpcyB0aGF0IHRoaXMgY291bGQgYmUgaW1wbGVtZW50ZWQgd2l0aGlu
IG5vcm1hbC9tZW51LmMgaWYKPj4geW91J2QgYmUgd2lsbGluZyB0byBhZGQgRUZJLXNwZWNpZmlj
IGNvZGUgdGhlcmUsIHBlcmhhcHMgYWxvbmcgdGhlc2UKPj4gbGluZXMgKGp1c3QgYW4gZXhhbXBs
ZSwgaGF2ZW4ndCBiZWVuIGFibGUgdG8gdGVzdCB5ZXQgc2luY2Ugbm8KPj4gZmlybXdhcmUgaW1w
bGVtZW50cyB0aGlzIGZlYXR1cmUpOgo+Pgo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1h
bC9tZW51LmMgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwo+PiBpbmRleCBiOTQ2YzgzNGQuLjdm
NDZkNzUxNCAxMDA2NDQKPj4gLS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMKPj4gKysrIGIv
Z3J1Yi1jb3JlL25vcm1hbC9tZW51LmMKPj4gQEAgLTMzLDYgKzMzLDkgQEAKPj4gICNpbmNsdWRl
IDxncnViL2dmeHRlcm0uaD4KPj4gICNpbmNsdWRlIDxncnViL2RsLmg+Cj4+ICAjaW5jbHVkZSA8
Z3J1Yi9zYWZlbWF0aC5oPgo+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPj4gKyNpbmNsdWRl
IDxncnViL2VmaS9lZmkuaD4KPj4gKyNlbmRpZgo+Pgo+PiAgLyogVGltZSB0byBkZWxheSBhZnRl
ciBkaXNwbGF5aW5nIGFuIGVycm9yIG1lc3NhZ2UgYWJvdXQgYSBkZWZhdWx0L2ZhbGxiYWNrCj4+
ICAgICBlbnRyeSBmYWlsaW5nIHRvIGJvb3QuICAqLwo+PiBAQCAtNjE1LDYgKzYxOCwxNCBAQCBy
dW5fbWVudSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50IG5lc3RlZCwgaW50Cj4+ICphdXRvX2Jvb3Qs
IGludCAqbm90aWZ5X2Jvb3QpCj4+ICAgICAgICAvKiBFbnRlciBpbnRlcnJ1cHRpYmxlIHNsZWVw
IHVudGlsIEVzY2FwZSBvciBhIG1lbnUgaG90a2V5IGlzIHByZXNzZWQsCj4+ICAgICAgICAgICBv
ciB0aGUgdGltZW91dCBleHBpcmVzLiAgKi8KPj4gICAgICAgIHNhdmVkX3RpbWUgPSBncnViX2dl
dF90aW1lX21zICgpOwo+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPj4gKyAgICAgIHN0YXRp
YyBncnViX2d1aWRfdCBlZmlfdmFyaWFibGVfZ3VpZCA9IEdSVUJfRUZJX0dMT0JBTF9WQVJJQUJM
RV9HVUlEOwo+PiArICAgICAgZ3J1Yl9zaXplX3Qgc2l6ZSA9IDA7Cj4+ICsgICAgICBncnViX2Vm
aV9zdGF0dXNfdCBzdGF0dXM7Cj4+ICsgICAgICBncnViX3VpbnQ4X3QgKmVudGVyX2dydWJfbWVu
dSA9IE5VTEw7Cj4+ICsgICAgICBzdGF0dXMgPSBncnViX2VmaV9nZXRfdmFyaWFibGUgKCJFbnRl
ckdydWJNZW51IiwgJmVmaV92YXJpYWJsZV9ndWlkLAo+PiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICZzaXplLCAodm9pZCAqKikgJmVudGVyX2dydWJfbWVudSk7Cj4+ICsjZW5k
aWYKPj4gICAgICAgIHdoaWxlICgxKQo+PiAgIHsKPj4gICAgIGludCBrZXk7Cj4+IEBAIC02MzIs
NiArNjQzLDE0IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51LCBpbnQgbmVzdGVkLCBpbnQK
Pj4gKmF1dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKPj4gICAgICAgICBicmVhazsKPj4gICAg
ICAgfQo+Pgo+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPj4gKyAgIGlmIChlbnRlcl9ncnVi
X21lbnUpCj4+ICsgICAgIHsKPj4gKyAgICAgICB0aW1lb3V0ID0gLTE7Cj4+ICsgICAgICAgYnJl
YWs7Cj4+ICsgICAgIH0KPj4gKyNlbmRpZgo+PiArCj4+ICAgICBpZiAodGltZW91dCA+IDAgJiYg
aGFzX3NlY29uZF9lbGFwc2VkICgmc2F2ZWRfdGltZSkpCj4+ICAgICAgIHsKPj4gICAgICAgICB0
aW1lb3V0LS07Cj4+IC0tCj4+IDIuNDMuMAo+Pgo+PiBUaGFua3MgaW4gYWR2YW5jZSBmb3IgeW91
ciBjb21tZW50cywKPj4gLS0KPj4gTWl0Y2hlbGwgQXVndXN0aW4KPj4gU29mdHdhcmUgRW5naW5l
ZXIgLSBVYnVudHUgUGFydG5lciBFbmdpbmVlcmluZwo+Pgo+PiBfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAoKCgotLQpNaXRjaGVsbCBBdWd1c3RpbgpTb2Z0d2FyZSBFbmdpbmVl
ciAtIFVidW50dSBQYXJ0bmVyIEVuZ2luZWVyaW5nCkVtYWlsOm1pdGNoZWxsLmF1Z3VzdGluQGNh
bm9uaWNhbC5jb20KTG9jYXRpb246VW5pdGVkIFN0YXRlcyBvZiBBbWVyaWNhIChDZW50cmFsIFRp
bWUpCgoKY2Fub25pY2FsLmNvbQp1YnVudHUuY29tCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
