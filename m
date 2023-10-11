Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0BE9CD6E64
	for <grub-devel@archiver.kernel.org>; Wed, 11 Oct 2023 12:42:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqYXv-0005iY-R9; Wed, 11 Oct 2023 08:42:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qqYXu-0005hg-2y
 for grub-devel@gnu.org; Wed, 11 Oct 2023 08:42:38 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qqYXs-0002uY-7P
 for grub-devel@gnu.org; Wed, 11 Oct 2023 08:42:37 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-5384975e34cso12124315a12.0
 for <grub-devel@gnu.org>; Wed, 11 Oct 2023 05:42:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1697028154; x=1697632954; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZjRS2G3k3MreoJTgEFSNPHs0khpvnwd5Kw4neIn9CWE=;
 b=EicM6MdeT0BF3N0AQlWUH1FO9ggIEHMCiW1sCaRZv3dyW+9GNFzJro396U1/uvzbq2
 lp4XtGVjjkHQaYb5lRC+8J55PBGvjuBgcTbmVwuIGmvygSrESlSEQ0wKHKGqc9TRDK43
 YSZ+R1vjPVtbFlEllDkVC0eQAGZAhVnMSKFmh7z/gZk1D0O5hUkUFv4FzwKQcz5AcAwv
 2yG+B/Kyk3o7zX+WRZKQk00O+wzQZXgrxfxp9rpuKCUBz5uHOhctqPz3/Qdr2jH6qbuV
 LKpYoFuNYtaUoNbCs0Y+HqhZWnKsRJ0gYm6714eKDx36eedLt+RMmXmI9oz2FUuQVwlj
 7YMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1697028154; x=1697632954;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZjRS2G3k3MreoJTgEFSNPHs0khpvnwd5Kw4neIn9CWE=;
 b=WHcOs4HVmd6LZ1GtoseaKq0TqhJYgbjAgGHuhYrFT0286RdVyfzVm39GAH4thxkFSH
 NkXiT/y9iUxtoXVqsaaqFSLv8szoTOh1VO079Bq/1qW/x3hO53w5IOuiPJfJUe5S47Xq
 zi2mRd00cU3QxfCj2xg0EHdyN50RAhJumJ/J5jHebKEeRltJ2hmw4F1E9zIz9/Gyhxqo
 gir3YElNHB1KJdgdOd/uKVhSE6RB8NoMhZuFASvcYofrQ+kHQOVWsbGnzJxSt1x6PuCg
 4vvkoJ7OmP0ul3Z5emGPo6/rxSuCmewHhIs9a7SyQXONR7HIlAg5xcPYu7VfE42dlE6y
 xZYQ==
X-Gm-Message-State: AOJu0YwEQ4vcVkVEDXSx7Ufvan+MzXJuyBqvXBtu2Zas27PfhrFcWJgf
 1PhsL7EHc/FtkMzN+AOFZIo7pcLQFmV9t24Yl+g=
X-Google-Smtp-Source: AGHT+IEoeNUKJ5IbwwlfBsNKePoa2UhQbWV8bgseiQYOOo8+6PaEIvyiH2lksu4UjL7p7jTgGuUI7Ez1i2xoZKa1Mic=
X-Received: by 2002:aa7:d155:0:b0:530:d6e5:9229 with SMTP id
 r21-20020aa7d155000000b00530d6e59229mr18865764edo.10.1697028154242; Wed, 11
 Oct 2023 05:42:34 -0700 (PDT)
MIME-Version: 1.0
References: <20231010162424.35854-1-jandryuk@gmail.com>
 <20231010132346.192392f9@crass-HP-ZBook-15-G2>
In-Reply-To: <20231010132346.192392f9@crass-HP-ZBook-15-G2>
From: Jason Andryuk <jandryuk@gmail.com>
Date: Wed, 11 Oct 2023 08:42:20 -0400
Message-ID: <CAKf6xpuZeEVkAb+26e5oY8c7d4c6dT3d1+fbxgVHDSSh-8uL3w@mail.gmail.com>
Subject: Re: [PATCH] gzio: Avoid spurious failures
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=jandryuk@gmail.com; helo=mail-ed1-x530.google.com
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

SGksIEdsZW5uLAoKT24gVHVlLCBPY3QgMTAsIDIwMjMgYXQgMjoyM+KAr1BNIEdsZW5uIFdhc2hi
dXJuCjxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+Cj4gT24gVHVlLCAxMCBP
Y3QgMjAyMyAxMjoyNDoyNCAtMDQwMAo+IEphc29uIEFuZHJ5dWsgPGphbmRyeXVrQGdtYWlsLmNv
bT4gd3JvdGU6Cj4KPiA+IGdydWJfZ3ppb19yZWFkX3JlYWwoKSB1c2VzIGdydWJfZXJybm8gdG8g
aWRlbnRpZnkgZGVjb21wcmVzc2lvbiBmYWlsdXJlcwo+ID4gd2hlbiB0aGUgZnVuY3Rpb24gY29t
cGxldGVzLiAgSXRzIGNhbGxlZXMgaW4gZ3ppby5jIGFyZSB2b2lkLXJldHVybmluZwo+ID4gZnVu
Y3Rpb25zIHRoYXQgc2V0IGdydWJfZXJybm8gb24gdGhlaXIgZXhpdCBwYXRocy4KPiA+Cj4gPiBB
IEZlZG9yYSAzOCBtYWNoaW5lIHdhcyBvYnNlcnZlZCB0byBmYWlsIGBtdWx0aWJvb3QyIC94ZW4u
Z3pgIHdpdGgKPiA+ICJwcmVtYXR1cmUgZW5kIG9mIGZpbGUiLiAgeGVuLmd6IHdhcyB3ZWxsIGZv
cm1lZCBhbmQgY291bGQgYmUKPiA+IHN1Y2Nlc3NmdWxseSBndW56aXAtZWQgaW4gTGludXguCj4g
Pgo+ID4gVGhlIFRQTSBpcyBmbGFreSBhbmQgcHJvZHVjZXMgZXJyb3JzIHdoZW4gdGhlIHZlcmlm
aWVyIHRyaWVzIHRvIGV4dGVuZAo+ID4gUENScyB3aXRoIG1lYXN1cmVtZW50cy4gIExvZ3Mgc2hv
dyAiVW5rb3duIFRQTSBlcnJvciIgYW5kIGdydWJfZXJybm8gaXMKPiA+IHNldCB0byBHUlVCX0VS
Ul9VTktOT1dOX0RFVklDRS4gIFRoaXMgcHJlLWV4aXN0aW5nIGdydWJfZXJybm8gY2F1c2VzIGFu
Cj4gPiBvdGhlcndpc2Ugc3VjY2Vzc2Z1bCBncnViX2d6aW9fcmVhZF9yZWFsKCkgY2FsbCB0byBy
ZXR1cm4gZXJyb3IuCj4gPgo+ID4gQ2xlYXIgZ3J1Yl9lcnJubyBhdCB0aGUgc3RhcnQgb2YgdGhl
IGZ1bmN0aW9uIHRvIGF2b2lkIHN1Y2ggZXJyb3JzLgo+Cj4gVGhpcyBzZWVtcyB0byBiZSBhIHNv
bWV3aGF0IGNvbW1vbiB0aGVtZS4gVGhpcyBpcyBzaW1pbGFyIHRvIHRoZSBpc3N1ZQo+IHRoYXQg
SSBoYXZlIHNlZW4gaW4gZ3J1Yl9kaXNrX3JlYWQoKSAoc2VlIHRoZSBmaXJzdCBwYXRjaCBpbiB0
aGUgIk1vcmUKPiBscyBpbXByb3ZlbWVudHMiIHNlcmllcykuIEkgdGhpbmsgR1JVQiBzaG91bGQg
aGF2ZSBhbiBleHBsaWNpdCBwb2xpY3kKPiBhYm91dCBncnViX2Vycm5vIHVzYWdlLiBWbGFkaW1p
ciBoYXMgc3RhdGVkICJXZSBnZW5lcmFsbHkgcHJlZmVyIHRvIGhhdmUKPiBncnViX3ByaW50X2Vy
cm9yKCkgKGJldHRlcikgb3IgcmVzZXR0aW5nIGdyaWJfZXJybm8gYWZ0ZXIgdGhlIGVycm9yIGlz
Cj4gcHJvZHVjZWQgcmF0aGVyIHRoYW4gYmxhbmtldGx5IHJlc2V0IGdydWJfZXJybm8gYXQgdGhl
IGJlZ2lubmluZyIuIFRoYXQKPiB0aGVuIHN1Z2dlc3RzIHRoYXQgaXRzIHRoZSBjYWxsZXJzIHJl
c3BvbnNpYmlsaXR5IHRvIGVuc3VyZSB0aGF0Cj4gZ3J1Yl9lcnJubyBpcyBjbGVhcmVkIGJlZm9y
ZSB0aGUgY2FsbC4gSSBkb24ndCBwYXJ0aWN1bGFybHkgbGlrZSB0aGF0LAo+IGFzIGl0IHNlZW1z
IG1vcmUgZWNvbm9taWNhbCBmb3IgZ3J1Yl9lcnJubyB0byBiZSBjbGVhcmVkIGluIHRoZSBjYWxs
ZWUuCj4gU2luY2UgR1JVQiBzZWVtcyB0byB0cnkgdG8gYWJpZGUgYnkgc29tZSBQT1NJWC9HTlUg
bGliYyBzZW1hbnRpY3MsIGl0Cj4gc2VlbXMgcmVhc29uYWJsZSB0byBtZSB0byB0cnkgdG8gb2Zm
ZXIgdGhlIHNhbWUgYmVoYXZpb3IgYXMgbGliYydzCj4gZXJybm8uIFNvIGNhbGxlcidzIGNhbiBu
b3QgZXhwZWN0IGdydWJfZXJybm8gdG8gYmUgcHJlc2VydmVkIGFjcm9zcwo+IGxpYnJhcnkgY2Fs
bHMgKGllIGFsbCBleHBvcnRlZCBmdW5jdGlvbnMpLiBBbmQgdGhlIGNhbGxlZSBpcyBmcmVlIHRv
Cj4gbW9kaWZ5IGdydWJfZXJybm8gYXQgd2lsbC4gSWYgdGhlIGNhbGxlciB3YW50cyB0byBwcmVz
ZXJ2ZSBncnViX2Vycm5vCj4gYWNyb3NzIGV4cG9ydGVkIGZ1bmN0aW9uIGNhbGxzLCB0aGVuIHRo
ZSBjYWxsZXIgc2hvdWxkIHNhdmUgZ3J1Yl9lcnJubwo+IGluIGEgbG9jYWwuCj4KPiBTbyBJJ20g
Zm9yIHRoaXMgYXBwcm9hY2ggaW4gcHJpbmNpcGxlLgo+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBKYXNv
biBBbmRyeXVrIDxqYW5kcnl1a0BnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBncnViLWNvcmUvaW8v
Z3ppby5jIHwgOCArKysrKysrKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykK
PiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2lvL2d6aW8uYyBiL2dydWItY29yZS9pby9n
emlvLmMKPiA+IGluZGV4IGNhOTM1NTc1MS4uMWUzMWE4MjU1IDEwMDY0NAo+ID4gLS0tIGEvZ3J1
Yi1jb3JlL2lvL2d6aW8uYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2lvL2d6aW8uYwo+ID4gQEAgLTEy
OTQsNiArMTI5NCwxNCBAQCBncnViX2d6aW9fcmVhZF9yZWFsIChncnViX2d6aW9fdCBnemlvLCBn
cnViX29mZl90IG9mZnNldCwKPiA+ICB7Cj4gPiAgICBncnViX3NzaXplX3QgcmV0ID0gMDsKPiA+
Cj4gPiArICAvKiBBdm9pZCBzcHVyaW91cyBmYWlsdXJlcyBvbiBleGl0IHdoZW4gZ3J1Yl9lcnJu
byBpcyBhbHJlYWR5IHNldC4gKi8KPiA+ICsgIGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJSX05P
TkUpCj4gPiArICAgIHsKPiA+ICsgICAgICBncnViX2RwcmludGYgKCJnemlvIiwgIiVzOiBjbGVh
cmluZyBwcmUtZXhpc2luZyBlcnJtc2cgJXNcbiIsCj4gPiArICAgICAgICAgICAgICAgICAgX19m
dW5jX18sIGdydWJfZXJybXNnKTsKPiA+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9O
RTsKPiA+ICsgICAgfQo+Cj4gSSB0aGluayBpdCBtYWtlcyBzZW5zZSB0byBtYWtlIHRoaXMgYW4g
aW5saW5lIGNhbGxlZAo+ICJncnViX3ByaW50X3VuY2xlYXJlZF9lcnJvciIgb3Igc29tZXRoaW5n
IG9mIHRoZSBsaWtlIHRvIGJlIHVzZWQgaW4KPiBvdGhlciBwbGFjZXMgd2hlcmUgdGhpcyBpcyBh
cHByb3ByaWF0ZS4gQW5kIHRoZSBkZWJ1ZyBjb25kaXRpb25hbAo+IHNob3VsZCBiZSAiZXJybm8i
IHNvIHdlIGNhbiBzZWUgd2hlcmUgdGhpcyBpcyBoYXBwZW5pbmcgaW4gb3RoZXIgYXJlYXMKPiBs
aWtlIGdydWJfZGlza19yZWFkKCkgdG8gaGVscCBpbiBkZWJ1Z2dpbmcuIEkgc3VzcGVjdCB0aGlz
IHR5cGUgb2YKPiBpc3N1ZSBoYXMgY2F1c2VkIHNvbWUgc3RyYW5nZSBiZWhhdmlvciBJJ3ZlIHNl
ZW4gaW4gdGhlIHBhc3QuIEFsc28KPiB1c2luZyBhIGRpZmZlcmVudCBkZWJ1ZyBjb25kaXRpb25h
bCBhbGxvd3MgdGhhdCB0eXBlIG9mIGlzc3VlIHRvIGJlCj4gaWdub3JlZCB3aXRob3V0IGlnbm9y
aW5nIG90aGVyIGRlYnVnIG1lc3NhZ2VzIGZyb20sIGluIHRoaXMgY2FzZSwgZ3ppby4KPgo+IEFu
ZCwgSSB3b3VsZCBoYXZlIHRoZSAiZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7IiBvdXRzaWRl
IHRoZSBpZgo+IGJsb2NrLCB3aGljaCBzaWduYWxzIHRoZSBleHBlY3RhdGlvbiB0aGF0IGdydWJf
ZXJybm8gaXMgY2xlYXJlZAo+IHVuY29uZGl0aW9uYWxseSBtb3JlIGNsZWFybHkgKGlmIG9ubHkg
c2xpZ2h0bHkpLiBJJ20ga2luZGEgYW1iaXZhbGVudAo+IGFib3V0IHRoaXMgdGhvdWdoLgoKSSB0
aGluayB0aGlzIGFsbCBzb3VuZHMgZ29vZC4gIEhvd2V2ZXIsIEkgdGhpbmsgYGdydWJfY2xlYXJf
ZXJybm9gIGlzCmEgYmV0dGVyIG5hbWUgc2luY2UgdGhhdCBpcyB0aGUgbWFpbiBwdXJwb3NlIG9m
IHRoZSBmdW5jdGlvbi4gIE1heWJlCmBncnViX3Jlc2V0X2Vycm5vYC4gIFRoZSBkcHJpbnRmIGNh
bGwgSSBtYWlubHkgYWRkZWQgYXMgYSBkZWJ1Z2dpbmcKYWlkIGFuZCBpc24ndCB0aGUgcHVycG9z
ZSBvZiB0aGUgZnVuY3Rpb24uICBJbiB0aGUgKGhvcGVmdWxseSBzbWFsbCkKY2hhbmNlIHRoYXQg
dGhlcmUgd2FzIGEgc3RhbGUsIHVucHJpbnRlZCB2YWx1ZSBpbiBncnViX2Vycm5vLCBpdCBzZWVt
cwpiZXR0ZXIgdG8gcHJpbnQgaXQgb3V0IGJlZm9yZSBjbGVhcmluZy4KClJlZ2FyZHMsCkphc29u
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
