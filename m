Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73CE0C5AD4C
	for <grub-devel@archiver.kernel.org>; Thu, 23 Nov 2023 21:29:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6HGU-00060S-Lb; Thu, 23 Nov 2023 16:29:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r6HGR-0005zo-UF
 for grub-devel@gnu.org; Thu, 23 Nov 2023 16:29:36 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r6HGQ-0003ZH-3r
 for grub-devel@gnu.org; Thu, 23 Nov 2023 16:29:35 -0500
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 144A740C59
 for <grub-devel@gnu.org>; Thu, 23 Nov 2023 21:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700774971;
 bh=hYy7+B2r/KhrNZ9+v2uAcNOI0MExNZGD/cfOGgytcJ8=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=E/tdkrh4mVkZKAenJ4k8lflFnXIJdk2JZubKAhmjTE1DNWfeWAf0jFQzUQ4es3JU5
 pcZ8oQ4V7vylHOa7RuijDbsSDwhNl2+2I9DuYVuJnskoCJEykIl18+jaTiEsEFowEc
 gL1Q43rCUu+6bwgMN332bSB8SjJGF61fjqcMt0J5wfYrI8X/axeIF49PW97f2Z1I6a
 P/NNPJZLfz6eK1NAeDVnIX0QZbKw5YWGLDnxvoBxXYTI18e6Idrea6BPLYOJaugGjO
 lH8VOjmsoBWq2DIiVSyn+leFaKu+3Krkiamv20aH8P+IcWNha8MuBwUGOSK3XnFwlv
 H88ICivjEBddg==
Received: by mail-oa1-f70.google.com with SMTP id
 586e51a60fabf-1f5d366b498so1347459fac.1
 for <grub-devel@gnu.org>; Thu, 23 Nov 2023 13:29:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700774969; x=1701379769;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hYy7+B2r/KhrNZ9+v2uAcNOI0MExNZGD/cfOGgytcJ8=;
 b=nT8zrjo//O0ndFEWr4up7nL2/Q37k8eirzOKcX+UHbZDKugvdAvbDy3ryLJvQJr2TX
 6DzY7q2+BFyI0maw6WlHYhrRrrwc66abdUrypkuyqjVSqQd5bxwEGG8qDwVo3R09ixST
 uxA4DjyxauryuQXLHzJhZPBBtYr2Qaphw3foI25/0/z4mp0/vgGz5VxlujVyzUQuid4e
 5msgbtPcZNx+sxcmlgTl8yn1VKD0o3VF2fGyB0v4v6JrWPlLi34mY28ShFeLwRwNteUD
 JFPJ5ZHRwTmJ4uAeklZk9qjcbneBeif6aVTpVp7KFug321GgnOYsZMwnqa1lv0ueE33i
 6Epg==
X-Gm-Message-State: AOJu0YyKpYx+1gEyIvNbLC8768ooiJZXum8Tc44T84LDeE44B5BEuMc5
 sepy9zdMIoFad3FN2reNf4e5QeIpiGkpCs+VcXFoh3QqazrgidTc3PB0/lDNApCSxQhvFUnTbLu
 d3llJrTy/iMHvh3/FnztpjVi/LJ6wLMYqYp4eRejRqequgJfpKKTy
X-Received: by 2002:a05:6870:b4ac:b0:1f9:4aee:6ef6 with SMTP id
 y44-20020a056870b4ac00b001f94aee6ef6mr630585oap.53.1700774969612; 
 Thu, 23 Nov 2023 13:29:29 -0800 (PST)
X-Google-Smtp-Source: AGHT+IH+gWMzWn5ONqqfWpgVd3KYlL9k5sPcdm/IpV0l1JFYwyPbwGDQqwgcsDH41p/wsQBF79mBhfl5go70+C4dTCI=
X-Received: by 2002:a05:6870:b4ac:b0:1f9:4aee:6ef6 with SMTP id
 y44-20020a056870b4ac00b001f94aee6ef6mr630570oap.53.1700774969379; Thu, 23 Nov
 2023 13:29:29 -0800 (PST)
MIME-Version: 1.0
References: <20231122115312.386730-1-mate.kukri@canonical.com>
 <20231123183622.jllet5m2kizmt7gl@tomti.i.net-space.pl>
In-Reply-To: <20231123183622.jllet5m2kizmt7gl@tomti.i.net-space.pl>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 23 Nov 2023 21:29:18 +0000
Message-ID: <CAAfJHtobqWyKBokWuxdYiuQLc2Y+VJ59tnMv+k1f_8YjdQYkdw@mail.gmail.com>
Subject: Re: [PATCH v3] grub-install: Delay copying files to {grubdir,
 platdir} after install_device was validated.
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Julian Andres Klode <julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.058,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSBiZWxpZXZlIHRoaXMgdG8gYmUgYWNjaWRlbnRhbCwgYXMgdGhlIHBhdGNoIHdhcyBkZXZlbG9w
ZWQgaW4gdHdvCnN0ZXBzIHdpdGggb25lIGh1bmsgYWRkZWQgbGF0ZXIuIEkgYmVsaWV2ZSBpdCBz
aG91bGRuJ3QgbWFrZSBhCmRpZmZlcmVuY2UgaW4gZnVuY3Rpb25hbGl0eSwgYnV0IGl0IGlzIHVu
bmVjZXNzYXJ5IGFuZCBJIHdpbGwgc2VuZApwYXRjaCB2NCB0b21vcnJvdyB3aXRoIHRoZSBodW5r
cyBpbiB0aGUgb3JpZ2luYWwgb3JkZXIuCgpPbiBUaHUsIE5vdiAyMywgMjAyMyBhdCA2OjM24oCv
UE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPgo+IE9uIFdlZCwg
Tm92IDIyLCAyMDIzIGF0IDExOjUzOjEzQU0gKzAwMDAsIE1hdGUgS3Vrcmkgd3JvdGU6Cj4gPiBQ
cmV2aW91c2x5IGdydWItaW5zdGFsbCBjb3BpZWQgbW9kdWxlcyB0byBncnViZGlyIGJlZm9yZSBk
b2luZyBhbnkgdmFsaWRhdGlvbiBvbgo+ID4gdGhlIGluc3RhbGxfZGV2aWNlLgo+ID4KPiA+IFdo
ZW4gZ3J1Yi1pbnN0YWxsIHdhcyBjYWxsZWQgd2l0aCBhbiBpbnZhbGlkIGluc3RhbGxfZGV2aWNl
LCBtb2R1bGVzCj4gPiB3ZXJlIGFscmVhZHkgY29waWVkIHRvIC9ib290IGJlZm9yZSBpdCBmb3Vu
ZCBvdXQgYW5kIHdhcyBmb3JjZWQgdG8gcmVseQo+ID4gb24gYXRleGl0IHJvbGxiYWNrLgo+ID4K
PiA+IFRoaXMgcGF0Y2ggZGVsYXlzIGNvcHlpbmcgdGhlIG1vZHVsZXMgYWZ0ZXIgYXQgbGVhc3Qg
c29tZSBpbnN0YWxsX2RldmljZQo+ID4gdmFsaWRhdGlvbiB3YXMgZG9uZSwgYW5kIHRodXMgcmVk
dWNlcyByZWxpYW5jZSBvbiBzdWNjZXNzZnVsIHJvbGxiYWNrLgo+ID4KPiA+IFNpZ25lZC1vZmYt
Ynk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiA+IFJldmlld2VkLWJ5
OiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KPiA+IC0t
LQo+ID4gIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAzOCArKysrKysrKysrKysrKysrKysrKy0tLS0t
LS0tLS0tLS0tLS0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxOCBk
ZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0
aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+IGluZGV4IDFhZDA0ZGIzNi4uODgzOGZiNjc3IDEwMDY0NAo+
ID4gLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYwo+ID4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwu
Ywo+ID4gQEAgLTEyOTEsMTMgKzEyOTEsNiBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltd
KQo+ID4gICAgICAgfQo+ID4gICAgICB9Cj4gPgo+ID4gLSAgZ3J1Yl9pbnN0YWxsX2NvcHlfZmls
ZXMgKGdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5LAo+ID4gLSAgICAgICAgICAgICAgICAg
ICAgICAgIGdydWJkaXIsIHBsYXRmb3JtKTsKPiA+IC0KPiA+IC0gIGNoYXIgKmVudmZpbGUgPSBn
cnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJncnViZW52Iik7Cj4gPiAtICBpZiAo
IWdydWJfdXRpbF9pc19yZWd1bGFyIChlbnZmaWxlKSkKPiA+IC0gICAgZ3J1Yl91dGlsX2NyZWF0
ZV9lbnZibGtfZmlsZSAoZW52ZmlsZSk7Cj4gPiAtCj4gPiAgICBzaXplX3QgbmRldiA9IDA7Cj4g
Pgo+ID4gICAgLyogV3JpdGUgZGV2aWNlIHRvIGEgdmFyaWFibGUgc28gd2UgZG9uJ3QgaGF2ZSB0
byB0cmF2ZXJzZSAvZGV2IGV2ZXJ5IHRpbWUuICAqLwo+ID4gQEAgLTEzODQsMTggKzEzNzcsNyBA
QCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQo+ID4gICAgICAgICAgICAgICAgICAgICAg
dCk7Cj4gPiAgICAgIGZyZWUgKHQpOwo+ID4gICAgfQo+ID4gLSAgbG9hZF9jZmcgPSBncnViX3V0
aWxfcGF0aF9jb25jYXQgKDIsIHBsYXRkaXIsCj4gPiAtICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICJsb2FkLmNmZyIpOwo+ID4gLQo+ID4gLSAgZ3J1Yl91dGlsX3VubGluayAobG9hZF9j
ZmcpOwo+ID4KPiA+IC0gIGlmIChkZWJ1Z19pbWFnZSAmJiBkZWJ1Z19pbWFnZVswXSkKPiA+IC0g
ICAgewo+ID4gLSAgICAgIGxvYWRfY2ZnX2YgPSBncnViX3V0aWxfZm9wZW4gKGxvYWRfY2ZnLCAi
d2IiKTsKPiA+IC0gICAgICBoYXZlX2xvYWRfY2ZnID0gMTsKPiA+IC0gICAgICBmcHJpbnRmIChs
b2FkX2NmZ19mLCAic2V0IGRlYnVnPSclcydcbiIsCj4gPiAtICAgICAgICAgICBkZWJ1Z19pbWFn
ZSk7Cj4gPiAtICAgIH0KPiA+ICAgIGNoYXIgKnByZWZpeF9kcml2ZSA9IE5VTEw7Cj4gPiAgICBj
aGFyICppbnN0YWxsX2RyaXZlID0gTlVMTDsKPiA+Cj4gPiBAQCAtMTQxOSw2ICsxNDAxLDI2IEBA
IG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gPiAgICAgICB9Cj4gPiAgICAgIH0KPiA+
Cj4gPiArICBsb2FkX2NmZyA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgcGxhdGRpciwKPiA+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImxvYWQuY2ZnIik7Cj4gPiArCj4g
PiArICBncnViX3V0aWxfdW5saW5rIChsb2FkX2NmZyk7Cj4gPiArCj4gPiArICBpZiAoZGVidWdf
aW1hZ2UgJiYgZGVidWdfaW1hZ2VbMF0pCj4gPiArICAgIHsKPiA+ICsgICAgICBsb2FkX2NmZ19m
ID0gZ3J1Yl91dGlsX2ZvcGVuIChsb2FkX2NmZywgIndiIik7Cj4gPiArICAgICAgaGF2ZV9sb2Fk
X2NmZyA9IDE7Cj4gPiArICAgICAgZnByaW50ZiAobG9hZF9jZmdfZiwgInNldCBkZWJ1Zz0nJXMn
XG4iLAo+ID4gKyAgICAgICAgICAgICAgZGVidWdfaW1hZ2UpOwo+ID4gKyAgICB9Cj4gPiArCj4g
PiArICBncnViX2luc3RhbGxfY29weV9maWxlcyAoZ3J1Yl9pbnN0YWxsX3NvdXJjZV9kaXJlY3Rv
cnksCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1YmRpciwgcGxhdGZvcm0pOwo+
ID4gKwo+ID4gKyAgY2hhciAqZW52ZmlsZSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgZ3J1
YmRpciwgImdydWJlbnYiKTsKPiA+ICsgIGlmICghZ3J1Yl91dGlsX2lzX3JlZ3VsYXIgKGVudmZp
bGUpKQo+ID4gKyAgICBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChlbnZmaWxlKTsKPiA+
ICsKPgo+IEkgdGhpbmsgY2hhbmdlZCBvcmRlciBvZiBodW5rcyBpbiB0aGlzIHBhdGNoIHJlcXVp
cmVzIGF0IGxlYXN0IHNob3J0Cj4gZXhwbGFuYXRpb24gaW4gdGhlIGNvbW1pdCBtZXNzYWdlLgo+
Cj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
