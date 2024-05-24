Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D880C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 18:12:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAZOU-0001se-6c; Fri, 24 May 2024 14:11:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZOM-0001r0-26
 for grub-devel@gnu.org; Fri, 24 May 2024 14:11:46 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZOJ-0002HX-TR
 for grub-devel@gnu.org; Fri, 24 May 2024 14:11:45 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2e538a264f7so104636061fa.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:11:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716574301; x=1717179101; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HqxA2pcxUuDMdkn1hDktp8NDbTrHQFN1dzMxKa03N0U=;
 b=lZnJ8gRowJqX37eAe4ATyc5A4DOYYkq4yPUIhKaOHMywoFH/WQZ0kwB0Eh9vMT8Gey
 C2OAgj/Jbtwutw+ZTnj+IKahbs0vp7fH3Fepy2TxZ6RedsOQpXEwhAy6hEaFu1ElcExy
 28bdo1+dqNr/Cm7heMyYs3br2j76XzO7wA1jn0Pow0350GnRsPUpbtJBwHPvNn7Z80EK
 BpGJwBK4cpfMfkZZeJZ0hQ+Gawwxq4M448MffeZUMEWvrGhSdppLYJGhO+zLMZCHBf1e
 GhC4qwEqTQjEtt1xP1Lq7JONuEC9VKFCSjRziod/w977rmE1PVc9/HGwTdf1bBJj1Xzw
 2JQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716574301; x=1717179101;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HqxA2pcxUuDMdkn1hDktp8NDbTrHQFN1dzMxKa03N0U=;
 b=EBrmcK2VJHxKaiX3cWLrphWwarSOwBMrsaZk8q/vi8b9BFWnQ/1tzPpPOTJ62q32k6
 ORXhVEsMLTZqNid9/JNRztlHFGOtp6b2kracHTXRSQCgJ2tA+G/6zCo8FUbJeEusCFEF
 kN17NE9yLDG0mZJnK+20jww4AuHHh0UQA/0gyZ5sFytnXJubD8jzihQ15+6Ib8pRLhpv
 Mr8D4Tvczec8y65yI4+SXoe5ZydB6fJuIwVJMLTXSd5hz02vLmzoxjurbWAUebCW6dh2
 ZmQ1qsBbCFPeDplsdfAjz8OKVzfrK8g1byz8ccrDy5nOHYZyFgFUpHcb9itGSRj2ek9e
 hzGQ==
X-Gm-Message-State: AOJu0Yy5akeKGqBn3GrKZdpAbMIsxw1CAqxeiy7WKFnuY4PALXmfjpJW
 3u80OBiWiVQBkoFRP4vM+XRBW5M/zYz0cCDB16ClSL/w4vGICptkDjQQIGodl95QIUAvO94IsIi
 RMeiHRqCq9DY+6xf9ULEb5R5f0ZbuBZPLGSbvU6d1
X-Google-Smtp-Source: AGHT+IEcXlxymsDdN9v2XUPrwnsVC7FcuqeGEZtUsKDr+TX5OLLFwHucgX/tdRDUA+bA5gWloiO0DWUwNIjDD7Vm/V0=
X-Received: by 2002:a2e:a16b:0:b0:2da:ea02:3655 with SMTP id
 38308e7fff4ca-2e95b096d77mr19477931fa.4.1716574301589; Fri, 24 May 2024
 11:11:41 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-9-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-9-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 21:11:28 +0300
Message-ID: <CAEaD8JP=BHemtiYzdQTCtidnqD4o-Q_S3UhVFFj-V=mf6CaDeA@mail.gmail.com>
Subject: Re: [PATCH 08/15] nx: set the nx compatible flag in EFI grub images
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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

UmV2aWV3ZWQgQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KCk9uIEZyaSwgTWF5IDI0LCAyMDI0IGF0
IDI6MDbigK9QTSBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+IHdyb3RlOgo+
Cj4gRnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+Cj4gRm9yIE5YLCB3ZSBu
ZWVkIHRoZSBncnViIGJpbmFyeSB0byBhbm5vdW5jZSB0aGF0IGl0IGlzIGNvbXBhdGlibGUgd2l0
aAo+IHRoZSBOWCBmZWF0dXJlLiAgVGhpcyBpbXBsaWVzIHRoYXQgd2hlbiBsb2FkaW5nIHRoZSBl
eGVjdXRhYmxlIGdydWIKPiBpbWFnZSwgc2V2ZXJhbCBhdHRyaWJ1dGVzIGFyZSB0cnVlOgo+Cj4g
LSB0aGUgYmluYXJ5IGRvZXNuJ3QgbmVlZCBhbiBleGVjdXRhYmxlIHN0YWNrCj4gLSB0aGUgYmlu
YXJ5IGRvZXNuJ3QgbmVlZCBzZWN0aW9ucyB0byBiZSBib3RoIGV4ZWN1dGFibGUgYW5kIHdyaXRh
YmxlCj4gLSB0aGUgYmluYXJ5IGtub3dzIGhvdyB0byB1c2UgdGhlIEVGSSBNZW1vcnkgQXR0cmli
dXRlcyBwcm90b2NvbCBvbiBjb2RlCj4gICBpdCBpcyBsb2FkaW5nLgo+Cj4gVGhpcyBwYXRjaCBh
ZGRzIGEgZGVmaW5pdGlvbiBmb3IgdGhlIFBFIERMTCBDaGFyYWN0ZXJpc3RpY3MgZmxhZwo+IEdS
VUJfUEUzMl9OWF9DT01QQVQsIGFuZCBjaGFuZ2VzIGdydWItbWtpbWFnZSB0byBzZXQgdGhhdCBm
bGFnLgo+Cj4gU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+
IChjaGVycnkgcGlja2VkIGZyb20gY29tbWl0IGE5ZWM4NThiZDYyYjAwNGMzMzFjYWQ5YjViMDAw
NzFkMzA4MWI2MjYpCj4gU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGpl
ZWlsZXJzQG9yYWNsZS5jb20+Cj4KPiAgQ29uZmxpY3RzOgo+ICAgICAgICAgdXRpbC9ta2ltYWdl
LmMKPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNv
bT4KPiAtLS0KPiAgdXRpbC9ta2ltYWdlLmMgfCAxICsKPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspCj4KPiBkaWZmIC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2Uu
Ywo+IGluZGV4IDQyMzczODNhYy4uOWI0NzIwZTIxIDEwMDY0NAo+IC0tLSBhL3V0aWwvbWtpbWFn
ZS5jCj4gKysrIGIvdXRpbC9ta2ltYWdlLmMKPiBAQCAtMTQwMyw2ICsxNDAzLDcgQEAgZ3J1Yl9p
bnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZp
eCwKPiAgI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBwdXNoCj4gICNwcmFnbWEgR0NDIGRpYWdub3N0
aWMgaWdub3JlZCAiLVdkYW5nbGluZy1wb2ludGVyIgo+ICAjZW5kaWYKPiArICAgICAgIFBFX09I
RFIgKG8zMiwgbzY0LCBkbGxfY2hhcmFjdGVyaXN0aWNzKSA9IGdydWJfaG9zdF90b190YXJnZXQx
NiAoR1JVQl9QRTMyX05YX0NPTVBBVCk7Cj4gICAgICAgICBQRV9PSERSIChvMzIsIG82NCwgaGVh
ZGVyX3NpemUpID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChoZWFkZXJfc2l6ZSk7Cj4gICAgICAg
ICBQRV9PSERSIChvMzIsIG82NCwgZW50cnlfYWRkcikgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIg
KGxheW91dC5zdGFydF9hZGRyZXNzKTsKPiAgICAgICAgIFBFX09IRFIgKG8zMiwgbzY0LCBpbWFn
ZV9iYXNlKSA9IDA7Cj4gLS0KPiAyLjM5LjIKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWIt
ZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwKCgoKLS0gClJlZ2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
