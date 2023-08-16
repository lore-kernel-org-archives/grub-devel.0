Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 353E8C10F19
	for <grub-devel@archiver.kernel.org>; Wed, 16 Aug 2023 19:34:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWMHJ-0003XQ-Lw; Wed, 16 Aug 2023 15:34:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWMHI-0003X3-5a
 for grub-devel@gnu.org; Wed, 16 Aug 2023 15:34:00 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWMHE-0003Yh-BH
 for grub-devel@gnu.org; Wed, 16 Aug 2023 15:33:59 -0400
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-76d1dc1ebfdso11670885a.0
 for <grub-devel@gnu.org>; Wed, 16 Aug 2023 12:33:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692214435;
 x=1692819235; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rQ6W6BX6o1BhPY1Wr+U1WAAwxjfsbN0zzzwOBNs8mu4=;
 b=ZOWLrJEFXL7pe5OBYA3f2DYgLQatSGf79LNsJuEQebtCejTP7kR3lOWDSPYcSk6QkY
 aRUJMhiLp2cNn8O7KZKHF9R24DvYOWCuNAxZmBU8vRaTw0P2vtF3brLZbhDzL7IxoDxz
 DBE1F2V/Vn8RdbqC1CT3gMijP8HfFu8OGNR2E3eU1kvLQsYFFGFY70dxlBbwmSlxAw2i
 Fe0kMzwWltsW1Qxg7GA2izAa3PeKzc9Vpxr7r2/yPBZcD/+TA/tWzbek4o41tnwPMGMI
 AbvSyFBCUSzuPz1rjwwziP5p6MOPSiT9OlUBFvQ+tI2BEtnBBOMtbGfVy1yhHuKLNnpY
 oAPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692214435; x=1692819235;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rQ6W6BX6o1BhPY1Wr+U1WAAwxjfsbN0zzzwOBNs8mu4=;
 b=TZdeBmHoHbUZdO5RRG+D+RmPHbVBbHpISnjBJmZLq7Mf0Ao5lrguvOD5qqmcuJ0bkL
 LtPyApgM3NS2eOXiTvKOy8ni9zWYhNfDtZ4uK/zF32YzlEK9XjLE+o0aKrTfkdVkFfBC
 UaQew11ku6e++EspdDazPov5q79S9N09CTdIuSlyxjdUBJybNu97gbv/txwwNi7vhkYP
 0z65zvrwfwA4LHjtxyjW5Rpusw7sTpEg2tmEqu8Af1nfxccsTl/6azWF5oQP4U/MS3pY
 XJ2PB44HOEx68k3tcmGT7BXKwEd+hBAD3O/pXpWR8KJP6zyFyDgy6ZgsQrae+er6iwQm
 zu9A==
X-Gm-Message-State: AOJu0Yzw9uzG4+JuNCNMFMUzMSy5+5+PoIQNpr6rFwAKDHFSeQmDOHem
 Av0Ns/Cxg2r9u6JCKj0z1jCK1giG2VuSsBMLctw=
X-Google-Smtp-Source: AGHT+IH/ZTpUoxUG+j0znvp82b9j6LRUFtiH1ExfOZGcF0/VxERGcrx70QVHaG4J/HapRPNOiLB07A==
X-Received: by 2002:a0c:aadb:0:b0:649:68b:6149 with SMTP id
 g27-20020a0caadb000000b00649068b6149mr819382qvb.21.1692214434746; 
 Wed, 16 Aug 2023 12:33:54 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 i4-20020a0cf384000000b006300722883fsm5090200qvk.33.2023.08.16.12.33.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Aug 2023 12:33:54 -0700 (PDT)
Date: Wed, 16 Aug 2023 14:33:43 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Message-ID: <20230816143343.324debe3@crass-HP-ZBook-15-G2>
In-Reply-To: <20230816095501.18368-1-olaf@aepfle.de>
References: <20230816095501.18368-1-olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

SGkgT2xhZiwKClRoZXJlJ3MgYW4gZXh0cmEgJ2QnIGluIHJlYWQgaW4gdGhlIHN1YmplY3QgbGlu
ZS4KCk9uIFdlZCwgMTYgQXVnIDIwMjMgMTE6NTU6MDEgKzAyMDAKT2xhZiBIZXJpbmcgPG9sYWZA
YWVwZmxlLmRlPiB3cm90ZToKCj4gc3RhcnR1cF9yYXcuUyBpbmNsdWRlcyBhIGdlbmVyYXRlZCBm
aWxlLCBhbmQgdXNlZCB0byBoYXZlIGEgZGVwZW5kZW5jeQo+IGluIHRoZSBNYWtlZmlsZSB0byBt
YWtlIHN1cmUgdGhlIGdlbmVyYXRlZCBmaWxlIGV4aXN0cyBwcmlvcgo+IGNvbXBpbGF0aW9uLiBU
aGlzIGRlcGVuZGVuY3kgd2FzIHJlbW92ZWQsIGFuZCBhcyBhIHJlc3VsdCBidWlsZGluZwo+IHN0
YXJ0dXBfcmF3LlMgcmFuZG9tbHkgZmFpbHM6Cj4gCj4gLi4vLi4vMjAyMzA4MTRUMTgxMjQ5LjRm
ZGNiMzM5Yi9ncnViLWNvcmUvYm9vdC9pMzg2L3BjL3N0YXJ0dXBfcmF3LlM6MTI5OjEwOiBmYXRh
bCBlcnJvcjogcnNfZGVjb2Rlci5oOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5Cj4gICAxMjkg
fCAjaW5jbHVkZSA8cnNfZGVjb2Rlci5oPgo+ICAgICAgIHwgICAgICAgICAgXn5+fn5+fn5+fn5+
fn4KPiBjb21waWxhdGlvbiB0ZXJtaW5hdGVkLgo+IG1ha2U6ICoqKiBbTWFrZWZpbGU6MzQ2NTQ6
Cj4gYm9vdC9pMzg2L3BjL2x6bWFfZGVjb21wcmVzc19pbWFnZS1zdGFydHVwX3Jhdy5vXSBFcnJv
ciAxCgpJIGRvbid0IHNlZSB0aGlzIGVycm9yIHdoZW4gYnVpbGRpbmcgYW55IG9mIHRoZSB0YXJn
ZXRzIHRoYXQgSSB0ZXN0LgpUaGlzIGluY2x1ZGVzIGkzODYtcGMsIHdoaWNoIEknbSBhc3N1bWlu
ZyB0aGlzIGVycm9yIGNvbWVzIGZyb20gKGlmIG5vdAp3aGljaD8pLiBBcmUgeW91IHJ1bm5pbmcg
bWFrZSBpZiAtak4gd2hlcmUgTiA+IDE/IERvZXMgcnNfZGVjb2Rlci5oCmV4aXN0IGluIHRoZSBm
YWlsIGJ1aWxkIGRpcmVjdG9yeT8gKGl0cyBhIGdlbmVyYXRlZCBmaWxlKSBXaGF0IGNvbXBpbGVy
CmFuZCB2ZXJzaW9uIGFyZSB5b3UgdXNpbmc/CgpXaGVuIEkgbG9vayBhdCB0aGUgY29udGVudHMg
b2YKLi9ncnViLWNvcmUvYm9vdC9pMzg2L3BjLy5kZXBzLWNvcmUvbHptYV9kZWNvbXByZXNzX2lt
YWdlLXN0YXJ0dXBfcmF3LlBvCmluIGEgc3VjY2Vzc2Z1bCBidWlsZCBkaXJlY3RvcnksIEkgc2Vl
IHRoYXQgR0NDIGZpZ3VyZWQgb3V0IHRoYXQKcnNfZGVjb2Rlci5oIGlzIGEgZGVwZW5kZW5jeS4g
U28gSSdtIG5vdCBzZWVpbmcgeWV0IHdoeSB5b3VyIGJ1aWxkIGlzCmZhaWxpbmcsIGJ1dCB0aGUg
YmVsb3cgY2hhbmdlICpzaG91bGQqIGJlIHVubmVjZXNzYXJ5LgoKR2xlbm4KCj4gCj4gRml4ZXMg
Y2MyODQxMTI5NjUyICgiRml4IG1ha2UgZGlzdCBvbiBub24tcGMuIikKPiAKPiBTaWduZWQtb2Zm
LWJ5OiBPbGFmIEhlcmluZyA8b2xhZkBhZXBmbGUuZGU+Cj4gLS0tCj4gCj4gVGhlIHJlZmVyZW5j
ZWQgY29tbWl0IHJlbW92ZWQgYWxzbyBhIGRlcGVuZGVuY3kgZm9yIG1pcHMuCj4gSSBjYW4gbm90
IHRlc3QgbWlwcywgc28gSSBsZWZ0IG1pcHMgYXMgaXQgaXMuCj4gCj4gIGdydWItY29yZS9NYWtl
ZmlsZS5hbSB8IDIgKysKPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+IAo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0K
PiBpbmRleCBmMGNiMmYyY2MuLmE1MDIwYzQzMiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvTWFr
ZWZpbGUuYW0KPiArKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KPiBAQCAtNjIsNiArNjIsOCBA
QCBncnViX3NjcmlwdC55eS5jOiBncnViX3NjcmlwdC55eS5oCj4gIHJzX2RlY29kZXIuaDogJChz
cmNkaXIpL2xpYi9yZWVkX3NvbG9tb24uYwo+ICAJJChUQVJHRVRfQ0MpICQoVEFSR0VUX0NQUEZM
QUdTKSAkKFRBUkdFVF9DRkxBR1MpIC1PcyAtSSQodG9wX2J1aWxkZGlyKSAtUyAtRFNUQU5EQUxP
TkUgLW8gJEAgJDwgLWcwIC1tcmVncGFybT0zIC1mZnJlZXN0YW5kaW5nCj4gIAo+ICtib290L2kz
ODYvcGMvc3RhcnR1cF9yYXcuUzogJChidWlsZGRpcikvcnNfZGVjb2Rlci5oCj4gKwo+ICBDTEVB
TkZJTEVTICs9IGdydWJfc2NyaXB0Lnl5LmMgZ3J1Yl9zY3JpcHQueXkuaAo+ICAKPiAgaW5jbHVk
ZSAkKHNyY2RpcikvTWFrZWZpbGUuY29yZS5hbQo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBH
cnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
