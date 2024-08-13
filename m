Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13820C52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 06:59:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdlUy-00021t-51; Tue, 13 Aug 2024 02:59:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sdlUw-0001zt-29
 for grub-devel@gnu.org; Tue, 13 Aug 2024 02:59:14 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sdlUt-00012u-UE
 for grub-devel@gnu.org; Tue, 13 Aug 2024 02:59:13 -0400
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2DE533F366
 for <grub-devel@gnu.org>; Tue, 13 Aug 2024 06:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723532349;
 bh=7YafCjt+7H+Xp69+/qovbuB9fvMnkGD2rMY9mSBWw9U=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=vhzVbNGKGDFLa7nKT3E7ckzlEMOJD1bNQfPW9yUSNws5wN98AghoGK6SRobmCvD1j
 VMZEKY3zV4xIwHKOojs4XnwpoyjMZudko/zz66b9WsjN3zkWnLY6UN9SAQUXZX9Py8
 zhMzuSnXt1UtBdS/isRqo4IPlWPfCzj+6zmLcAChLMt8QwyRbeeGdoFhY2LsuuxMBF
 N9+sQ/fyYjME3Ikpu4VsKVSyljETSAmQcxhVSumLGlImPlX++pu+Y8An+L4jAex6MQ
 vs6Fugfh6TLb+9SlXf1hwZe48QyU7N2A5v1I2Wn10otNHPAeuw6AX9gwyqLkqBZdiz
 Ra4xDeyXfuw8g==
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-269266d9f42so5974072fac.0
 for <grub-devel@gnu.org>; Mon, 12 Aug 2024 23:59:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723532348; x=1724137148;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7YafCjt+7H+Xp69+/qovbuB9fvMnkGD2rMY9mSBWw9U=;
 b=JkaKYlVuwYV0czAfUtxLa4jIXtUzNYJncYCeUKwDlZfuxQU1EEKhEl1nZl6rB4HTI5
 3PtiWejKmrbDE1MsKITyc46uZ2bEeuO3dU2VTnE5nCasbtxjO0c7FWP9HEY9NoG2SbWh
 n6cUWBZyXShJX73WyJm1XcletDxi8IFo7KqCI/ekePa3G6ha6fi7xo8ebl7HQUjusdG3
 ihJOu/9xf+SmF68/l0UvB4pfmUcf/w3vioKiZ9ODtYfcmbtLqelrm6YJTiGsqgvRZSxJ
 NnUim6dXxsrPgSl+jd+qCZnw6uXCJ7NDOgmFdnEv0jkvLne6ksodT7UyEknK0f5Vh9aG
 vAqA==
X-Gm-Message-State: AOJu0Yxk14e3768hOZ/Aip5twYh4GdqlPLVMSE1BEW6OmdFEVzTAbM6y
 sDakUl0K81GX7vTTHYmf0k4BQqzgnkvIrCPBGDqG4Loa6o7PVgrlD7GAZirzS6nLvkqlys13m6t
 BnLTxXJRet02eoYArT55uva7IwupzQ2yNVWrClsXMOCHYQp3fm6GW0dqkALBQzBqr+1DvpR4yZB
 9QXF+ZDl69MZEz55jLW75QDyagsgvPXNQINYNdpx8=
X-Received: by 2002:a05:6871:b22:b0:260:ffaf:811b with SMTP id
 586e51a60fabf-26fcb676cd2mr3052470fac.11.1723532347913; 
 Mon, 12 Aug 2024 23:59:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE+pLrjtEH6LYwaH6BQKNOG0uiuTQmu0t075+bfYF5//pKlJlVmZPfnYF+IIDRKGettwvrqGILaw2tRFodWBbY=
X-Received: by 2002:a05:6871:b22:b0:260:ffaf:811b with SMTP id
 586e51a60fabf-26fcb676cd2mr3052458fac.11.1723532347625; Mon, 12 Aug 2024
 23:59:07 -0700 (PDT)
MIME-Version: 1.0
References: <20240802105202.51473-1-mate.kukri@canonical.com>
 <6d86ccab-49ff-4c53-8b65-d12b960e7171@canonical.com>
In-Reply-To: <6d86ccab-49ff-4c53-8b65-d12b960e7171@canonical.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Tue, 13 Aug 2024 07:58:57 +0100
Message-ID: <CAAfJHtqh+AfLvW6_Xww=BpiUc434zW+yugFdn_MD4bV04Rroxg@mail.gmail.com>
Subject: Re: [PATCH] efi/chainloader: Do not print device path of chainloaded
 file
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSBkaWRuJ3Qgc2VlIGEgcmVhc29uIHRvIGV2ZXIgc2VlIHRoaXMgZWl0aGVyLCBoZW5jZSBJIGFk
ZGVkIG5vCmRwcmludGYgKGFsc28gaSB0aGluayAibG9hZGVyIiBpc24ndCBhbiBleGlzdGluZyBk
cHJpbnRmIG5hbWUsIGFuZCBJCnRyeSB0byBhdm9pZCBpbnRyb2R1Y2luZyB0aG9zZSBhcyBtdWNo
IGFzIEkgY2FuKS4KCkJ5ICJleHBsaWNpdGx5IGFza2luZyBmb3IiLCBJIHdhcyB0aGlua2luZyBv
ZiB0aGUgYWJpbGl0eSB0byBzaW1wbHkKcHJpbnQgdGhlIHBhdGggaW4gdGhlIGNvbmZpZyAod2hp
Y2ggYWRtaXR0ZWRseSBpc24ndCBleGFjdGx5IHRoZSBzYW1lCnRoaW5nIGFzIGFuIFVFRkkgZGV2
aWNlIHBhdGgpLgoKT24gTW9uLCBBdWcgMTIsIDIwMjQgYXQgMTE6NTTigK9QTSBIZWlucmljaCBT
Y2h1Y2hhcmR0CjxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNhbC5jb20+IHdyb3RlOgo+Cj4g
T24gOC8yLzI0IDEyOjUyLCBNYXRlIEt1a3JpIHdyb3RlOgo+ID4gVXNlcnMgaGF2ZSBubyByZWFz
b24gdG8gc2VlIHRoaXMgd2l0aG91dCBleHBsaWNpdGx5IGFza2luZyBmb3IgaXQsIGFuZAo+ID4g
aXQgY2FuIGJyZWFrIGdyYXBoaWNhbCBib290Lgo+Cj4gSWYgeW91IHdhbnRlZCB1c2VycyB0byBi
ZSBhYmxlIHRvIGV4cGxpY2l0bHkgYXNrIGZvciB0aGUgdGhlIG91dHB1dCwgeW91Cj4gY291bGQg
dXNlOgo+Cj4gICAgICBncnViX2RwcmludGYgKCJsb2FkZXIiLCAuLi4pCj4KPiAnc2V0IGRlYnVn
PWxvYWRlcicgdGhlbiB3b3VsZCBwcm92aWRlIHRoZSBvdXRwdXQuCj4KPiBCdXQgSSBkb24ndCBz
ZWUgZ29vZCByZWFzb24gdG8gcmVxdWlyZSBzdWNoIGRlYnVnIG91dHB1dC4KPgo+IEFja2VkLWJ5
OiBIZWlucmljaCBTY2h1Y2hhcmR0IDxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNhbC5jb20+
Cj4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNh
bC5jb20+Cj4gPiAtLS0KPiA+ICAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8
IDQgLS0tLQo+ID4gICAxIGZpbGUgY2hhbmdlZCwgNCBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyBiL2dydWItY29yZS9s
b2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKPiA+IGluZGV4IGViODMzYjY3OC4uMTFiNjRhYzFiIDEw
MDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+ID4gKysr
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+ID4gQEAgLTE4Myw3ICsxODMs
NiBAQCBtYWtlX2ZpbGVfcGF0aCAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAqZHAsIGNvbnN0IGNo
YXIgKmZpbGVuYW1lKQo+ID4gICAgIC8qIEZpbGwgdGhlIGZpbGUgcGF0aCBmb3IgdGhlIGRpcmVj
dG9yeS4gICovCj4gPiAgICAgZCA9IChncnViX2VmaV9kZXZpY2VfcGF0aF90ICopICgoY2hhciAq
KSBmaWxlX3BhdGgKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKyAoKGNoYXIg
KikgZCAtIChjaGFyICopIGRwKSk7Cj4gPiAtICBncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCAo
ZCk7Cj4gPiAgICAgaWYgKGNvcHlfZmlsZV9wYXRoICgoZ3J1Yl9lZmlfZmlsZV9wYXRoX2Rldmlj
ZV9wYXRoX3QgKikgZCwKPiA+ICAgICAgICAgICAgICAgICAgICAgZGlyX3N0YXJ0LCBkaXJfZW5k
IC0gZGlyX3N0YXJ0KSAhPSBHUlVCX0VSUl9OT05FKQo+ID4gICAgICAgewo+ID4gQEAgLTI3MCw5
ICsyNjksNiBAQCBncnViX2NtZF9jaGFpbmxvYWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwKPiA+ICAgICAgICAgZmlsZV9wYXRoID0gbWFrZV9maWxlX3Bh
dGggKGRwLCBmaWxlbmFtZSk7Cj4gPiAgICAgICAgIGlmIChmaWxlX3BhdGggPT0gTlVMTCkKPiA+
ICAgICAgIGdvdG8gZmFpbDsKPiA+IC0KPiA+IC0gICAgICBncnViX3ByaW50ZiAoImZpbGUgcGF0
aDogIik7Cj4gPiAtICAgICAgZ3J1Yl9lZmlfcHJpbnRfZGV2aWNlX3BhdGggKGZpbGVfcGF0aCk7
Cj4gPiAgICAgICB9Cj4gPgo+ID4gICAgIHNpemUgPSBncnViX2ZpbGVfc2l6ZSAoZmlsZSk7Cj4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
