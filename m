Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 749D3CA5534
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 10:33:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgNBO-00005r-2H; Wed, 13 Sep 2023 06:33:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgNBL-00005I-Vh
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:33:16 -0400
Received: from sin.source.kernel.org ([145.40.73.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qgNBJ-0006og-6Y
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:33:15 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by sin.source.kernel.org (Postfix) with ESMTPS id 30B5CCE2160
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 10:33:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75763C433CB
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 10:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1694601183;
 bh=hi53H907CaUdyNTGZ+5f4uiQrQg89+XPBRxOVCIET3A=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=NaUT7D3zeD680JmktC8HbkNrlif97lFnfVP0RynDE61YCaYQC4H4zZnXQ+R4JJDaR
 GY5efTCJCYdcK2TjoUEK7wGEwNKB1fTh08R+0Y9bPXqoyxX2CGiWdkaIaFa8sS6nNn
 06p4//0FbSLdiYSATrKROe8jYFY7VtFeyeCEghToZ0g9lT7IaoHzPMJDoDMvWQ+Hnn
 6sr42D/3Wmlcez4uI6ErNR/hSOGXmNLbS6cj152dgMIPFkFQgYYCSMA309hJPg187C
 QkMk7k4XzcQ8rA7iLaB7XEQ2gvLQsUGxLW2Wz926+GBpLw5ogk4DVdwftxUcBXYRaM
 DRF7acRt4LCqQ==
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-2b9c907bc68so114355091fa.2
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 03:33:03 -0700 (PDT)
X-Gm-Message-State: AOJu0Yybxt1I05HMNBlAl8rb8oV+UnufGJ61THKYVqC4EAdGhpIJ2ecL
 0IIx6sxKZmPa7PD+CJuB8aVnTuwnFtsmg/mqWq8=
X-Google-Smtp-Source: AGHT+IF7MYaLTwst4s39yEdGSzZycXkXiMLyuBJsjGhWAIPevuX12JHTMzuNO0I1Z01EhJUeNXipak91OnxIjl3lWt4=
X-Received: by 2002:a2e:86d1:0:b0:2b6:df71:cff1 with SMTP id
 n17-20020a2e86d1000000b002b6df71cff1mr1842041ljj.52.1694601181599; Wed, 13
 Sep 2023 03:33:01 -0700 (PDT)
MIME-Version: 1.0
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
 <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
In-Reply-To: <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 13 Sep 2023 12:32:50 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
Message-ID: <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>, 
 Frank Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Received-SPF: pass client-ip=145.40.73.55; envelope-from=ardb@kernel.org;
 helo=sin.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gV2VkLCAxMyBTZXB0IDIwMjMgYXQgMTI6MTgsIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHoK
PGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+IHdyb3RlOgo+Cj4gSGkgT2xpdmVyIQo+Cj4g
T24gV2VkLCAyMDIzLTA5LTEzIGF0IDEyOjE0ICswMjAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToK
PiA+IE9uIFdlZCwgU2VwIDEzLCAyMDIzIGF0IDY6MTDigK9BTSBQZWRybyBNaWd1ZWwgSnVzdG8g
PHBtc2p0QHRleGFpci5uZXQ+IHdyb3RlOgo+ID4gPgo+ID4gPgo+ID4gPiBJIGNhbiBjb25maXJt
IHRoYXQsIHRha2luZyBbMV1bMl0gYW5kIG1ha2luZyBbM10gb24gdG9wIG9mIGl0LCBteSBNb250
dmFsZS1iYXNlZCByeDI2NjAgbWFjaGluZSBzdGlsbCBib290cyBmaW5lLgo+ID4KPiA+IFdvbmRl
cmZ1bCEgVGhhbmtzIGZvciB0ZXN0aW5nIQo+Cj4gQXJlIHlvdSBnb2luZyB0byBzdWJtaXQgYSBw
YXRjaCB0byBmaXggdGhlIGlzc3VlIHdpdGggdGhlIG5ldyBpbmZvcm1hdGlvbj8KPgo+IFdvdWxk
IGJlIGdyZWF0IGlmIHRoZSBidWcgY291bGQgYmUgZml4ZWQgYmVmb3JlIHRoZSAyLjEyIHJlbGVh
c2UuCj4KClllcywgdGhpcyBuZWVkcyB0byBiZSBmaXhlZC4gVGhlIEVGSSBHVUlEIHR5cGUgc2hv
dWxkIG5vdCBoYXZlIHRoZQpwYWNrZWQgYXR0cmlidXRlIGluIHRoZSBnZW5lcmFsIGNhc2UsIG9u
bHkgaW4gcGxhY2VzIHdoZXJlIGl0IGNvdWxkCnJlYWxseSBhcHBlYXIgbWlzYWxpZ25lZCAoZS5n
LiwgaW4gZGV2aWNlIHBhdGggbm9kZXMpLCBhbHRob3VnaCBJCnN1c3BlY3QgdGhhdCBhZGRpbmcg
dGhlIHBhY2tlZCBhdHRyaWJ1dGUgdG8gdGhlIG91dGVyIHN0cnVjdCB3b3VsZCBiZQpzdWZmaWNp
ZW50IHRoZXJlIChnaXZlbiB0aGF0IHRoZSBndWlkIHN0cnVjdCBoYXMgbm8gaW50ZXJuYWwgcGFk
ZGluZwpzbyB0aGUgYXR0cmlidXRlIG9ubHkgYWZmZWN0cyBpdHMgbWluaW11bSBhbGlnbm1lbnQp
CgpFLmcsCgpzdHJ1Y3QgZ3J1Yl9lZmlfdmVuZG9yX2RldmljZV9wYXRoCnsKICBncnViX2VmaV9k
ZXZpY2VfcGF0aF90IGhlYWRlcjsKICBncnViX2d1aWRfdCB2ZW5kb3JfZ3VpZDsKICBncnViX2Vm
aV91aW50OF90IHZlbmRvcl9kZWZpbmVkX2RhdGFbMF07Cn0gR1JVQl9QQUNLRUQ7CgpIZXJlIHRo
ZSBHVUlEIGlzIGFscmVhZHkgMzItYml0IGFsaWduZWQgZHVlIHRvIHRoZSBzaXplIG9mIHRoZSBw
cmVjZWRpbmcgZmllbGQKCkkgdGhpbmsgc2ltcGx5IGRyb3BwaW5nIHRoZSBQQUNLRUQgYXR0cmli
dXRlIGZyb20gZ3J1Yl9ndWlkX3Qgc2hvdWxkCmJlIHN1ZmZpY2llbnQgaGVyZSAtIHRoaXMgd2ls
bCBhZmZlY3QgdGhlIHBsYWNlbWVudCBvZiBhbGwgdGhlCmdydWJfZ3VpZF90IGdsb2JhbCBhbmQg
YXV0b21hdGljIHZhcmlhYmxlcyB0aGF0IGFyZSBwYXNzZWQgdG8gdGhlCmZpcm13YXJlIEFQSXMg
YnkgcmVmZXJlbmNlLiBJZiBuZWVkZWQgd2UgY291bGQgYnJpbmcgYmFjayB0aGUKZWZpX3BhY2tl
ZF9ndWlkX3QgYXMgd2VsbCwgYnV0IEknbSBub3Qgc3VyZSBpdCBpcyBuZWNlc3NhcnkuCgoKTm90
ZSB0aGF0IHRoaXMgYWZmZWN0cyAzMi1iaXQgQVJNIGFzIHdlbGw6IEdSVUIgbWF5IHBhc3MgbWlz
YWxpZ25lZApHVUlEcyB0byBBUElzIHN1Y2ggYXMgR2V0L1NldFZhcmlhYmxlIGFuZCB0aGlzIGNv
dWxkIGNyYXNoIHRoZQpmaXJtd2FyZSBpZiBpdCBhc3N1bWVzIEdVSURzIGFyZSAzMi1iaXQgYWxp
Z25lZC4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
