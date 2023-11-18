Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 217B9C2BB3F
	for <grub-devel@archiver.kernel.org>; Sat, 18 Nov 2023 21:02:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4SRm-0007OB-Bm; Sat, 18 Nov 2023 16:01:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r4SRj-0007O3-En
 for grub-devel@gnu.org; Sat, 18 Nov 2023 16:01:44 -0500
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r4SRh-0002xq-I8
 for grub-devel@gnu.org; Sat, 18 Nov 2023 16:01:43 -0500
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-4ac0d137835so1135235e0c.2
 for <grub-devel@gnu.org>; Sat, 18 Nov 2023 13:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1700341300;
 x=1700946100; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=VlE8pZSHVtEczme27xNP5Udqke15NoZzlTij1Z+8sjo=;
 b=Icv1IFFkjyFDYVmY4RzqM+HeAIdUPKkc6qCjsa2lgpbE9jOKlVBHfS1msu2/NYMwIs
 N3I1V4pMMB2hLN2xDTgvKFMNV9MHE4o2em6oVilZYfhDh5EPWRiB9JyYtkR2CYkzFZxO
 oVH72jXlonWJnv9840IR4GlT7IdlIdUT4DeBuno5XCygQ9XrUmwrAPca0zqKCVjUzQ5y
 gtFe/+vHbqV8dYBpgsiPVtIhjnyM3kL4XN25JTyI00thpccWB4iuQgP6Cy5eJ0fPD+qW
 +AEOIYlwY1pp85Vtf+sIUZMvZY0442etX9v9d2+SvFEdvwy2OaGFhZ1fg33drwibAeNW
 mAfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700341300; x=1700946100;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VlE8pZSHVtEczme27xNP5Udqke15NoZzlTij1Z+8sjo=;
 b=KxCKf0I+wkUivTeHasFRQWetjf5VgJORy8eKS/5flhb8v3b70hBV1YAeMAUAcF2NH8
 Xbs4IEFxG5NdbeOGRhqx0McaEEUj3NvesdKDoNOF/ajn7pEk8tOUzDc6IzK1yOJ5IiyM
 rMZwCp0QDh6LHLSUmy9qHfpMkf97nlHg2dkcT6VYI6JOveZhBWjtV0PzgRffZOc2QzXy
 WTeapiSk8TNZXFgoN7U2/4YkRXR+1DxdpM8Kv2dgFaSNXPuPZO/Qst4OJg+58k7fOSw5
 nKZ1I6G+vpwGU4CTWtsPRP6XZpSQoZr1rHMc8inW/NhLbZ5E3Jv3WACwSzFz54NY24OW
 Ejkw==
X-Gm-Message-State: AOJu0Yx3YXG0sRwUBynVHR/NGtWDPdPnDB7+22KyFT1I79aa1yh5MnRZ
 5yGYYkjJm5INM07x1T2414wZZd5a2Et1j8ZkNw9YTg==
X-Google-Smtp-Source: AGHT+IGhaZZDfLdl7iUMBBXzmuF4ZRwS0E+sV3/KXQZ1DYK/LhMM4sv2zp9eqH/YLIlocyUmm5MNtQ==
X-Received: by 2002:a1f:6dc2:0:b0:4ab:f89c:a787 with SMTP id
 i185-20020a1f6dc2000000b004abf89ca787mr2260530vkc.9.1700341299975; 
 Sat, 18 Nov 2023 13:01:39 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 fp7-20020a0561223a0700b004a8e99b9f45sm707154vkb.45.2023.11.18.13.01.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 18 Nov 2023 13:01:39 -0800 (PST)
Date: Sat, 18 Nov 2023 15:01:30 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, Chris Coulson
 <chris.coulson@canonical.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
Message-ID: <20231118150130.0cf7075f@crass-HP-ZBook-15-G2>
In-Reply-To: <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
References: <20231112032342.2889770-1-development@efficientek.com>
 <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
 <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2b;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCAxMyBOb3YgMjAyMyAxNzoxODo1MCArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBTdW4sIE5vdiAxMiwgMjAyMyBhdCAwODoyMjo0MkFN
ICswMTAwLCBIZWlucmljaCBTY2h1Y2hhcmR0IHdyb3RlOgo+ID4gT24gMTEvMTIvMjMgMDQ6MjMs
IEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gPiBUaGUgY2FuYXJ5LCBfX3N0YWNrX2Noa19ndWFy
ZCwgaXMgaW4gdGhlIEJTUyBhbmQgc28gd2lsbCBnZXQgaW5pdGlhbGl6ZWQgdG8KPiA+ID4gemVy
byBpZiBpdCBpcyBub3QgZXhwbGljaXRseSBpbml0aWFsaXplZC4gSWYgdGhlIFVFRkkgZmlybXdh
cmUgZG9lcyBub3QKPiA+ID4gc3VwcG9ydCB0aGUgUk5HIHByb3RvY29sLCB0aGVuIHRoZSBjYW5h
cnkgd2lsbCBub3QgYmUgcmFuZG9taXplZCBhbmQgd2lsbAo+ID4gPiBiZSB1c2VkIGFzIHplcm8u
IFRoaXMgc2VlbXMgbGlrZSBhIHBvc3NpYmx5IGVhc2llciB2YWx1ZSB0byB3cml0ZSBieSBhbgo+
ID4gPiBhdHRhY2tlci4gSW5pdGlhbGl6ZSBjYW5hcnkgdG8gc3RhdGljIHJhbmRvbSBieXRlcywg
c28gdGhhdCBpdCBpcyBzdGlsbAo+ID4gPiByYW5kb20gd2hlbiB0aGVyZSBpcyBub3QgUk5HIHBy
b3RvY29sLgo+ID4gPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+ID4KPiA+IFJldmlld2VkLWJ5OiBIZWlucmljaCBTY2h1
Y2hhcmR0IDx4eXByb24uZ2xwa0BnbXguZGU+Cj4gCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gCj4gPiA+IC0tLQo+ID4gPiAgIGdydWItY29y
ZS9rZXJuL2VmaS9pbml0LmMgfCAyICstCj4gPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9lZmkvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYwo+ID4gPiBpbmRleCAw
ZTI4YmVhMTdhNzYuLmI4NWQ5OGNhNDdmZCAxMDA2NDQKPiA+ID4gLS0tIGEvZ3J1Yi1jb3JlL2tl
cm4vZWZpL2luaXQuYwo+ID4gPiArKysgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jCj4gPiA+
IEBAIC00MSw3ICs0MSw3IEBAIHN0YXRpYyBncnViX2d1aWRfdCBybmdfcHJvdG9jb2xfZ3VpZCA9
IEdSVUJfRUZJX1JOR19QUk9UT0NPTF9HVUlEOwo+ID4gPgo+ID4gPiAgIHN0YXRpYyBncnViX2Vm
aV91aW50OF90IHN0YWNrX2Noa19ndWFyZF9idWZbMzJdOwo+ID4gPgo+ID4gPiAtZ3J1Yl9hZGRy
X3QgX19zdGFja19jaGtfZ3VhcmQ7Cj4gPiA+ICtncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFy
ZCA9IChncnViX2FkZHJfdCkgMHg5MmYyYjdlMmYxOTNiMjVjOwoKSSd2ZSBjb21lIGFjcm9zcyBt
b3JlIGluZm9ybWF0aW9uWzFdIG9uIHRoaXMgc3ViamVjdCB0aGF0IGxlYWRzIG1lIHRvCmJlbGll
dmUgdGhhdCBhdCBsZWFzdCB0aGUgYnl0ZSB3aXRoIHRoZSBsb3dlc3QgbWVtb3J5IGFkZHJlc3Mg
c2hvdWxkIGJlCmEgTlVMTCBieXRlIChlZy4gZ3J1Yl9jcHVfdG9fYmU2NF9jb21waWxlX3RpbWUo
MHgwMGYyYjdlMmYxOTNiMjVjKSkgdG8KbWFrZSB0aGUgY29tbW9uIGNhc2Ugb2Ygc3RyaW5nIGJ1
ZmZlciBvdmVyZmxvd3Mgbm9uLWJ5cGFzc2FibGUuIEFuZCBpbgp0aGUgYWJzZW5jZSBvZiByYW5k
b20gYnl0ZXMgYXQgcnVudGltZSwgaXQgbWlnaHQgYmUgYSBnb29kIGlkZWEgdG8geG9yCndpdGgg
dGhlIGN1cnJlbnQgdGltZSBhbmQgcGVyaGFwcyB0aGUgRUZJIGFwcCBiYXNlIGxvYWQgYWRkcmVz
cy4gU28gSQpzdWdnZXN0IG5vdCBtZXJnaW5nIHRoaXMgeWV0IGFuZCBJJ2xsIGhhdmUgYSB2MiBj
b21pbmcgc29vbi4KCkdsZW5uCgpbMV0KaHR0cHM6Ly93d3cuc2Fucy5vcmcvYmxvZy9zdGFjay1j
YW5hcmllcy1naW5nZXJseS1zaWRlc3RlcHBpbmctdGhlLWNhZ2UvCgo+IAo+IEkgd291bGQgYWRk
IGxhc3Qgc2VudGVuY2UgZnJvbSB0aGUgY29tbWl0IG1lc3NhZ2UgYmVmb3JlIHRoaXMgbGluZS4K
PiBJIGNhbiBkbyBpdCBmb3IgeW91IGJlZm9yZSBwdXNoLi4uCj4gCj4gPiA+Cj4gPiA+ICAgdm9p
ZCBfX2F0dHJpYnV0ZV9fICgobm9yZXR1cm4pKQo+ID4gPiAgIF9fc3RhY2tfY2hrX2ZhaWwgKHZv
aWQpCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
