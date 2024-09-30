Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7456CDD1A9
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:14:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLqG-0002ap-Aw; Mon, 30 Sep 2024 15:13:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1svLqE-0002ac-Rv
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:13:54 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1svLqD-0007Fo-9A
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:13:54 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-42cbface8d6so58353825e9.3
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:13:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723631; x=1728328431; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+pjbId8RK1yFhJcGTNQZsjFNtAxmtpM2CaMQP1gFG+U=;
 b=nnW0QaLAMHXEgtF8osWdZUhoGlThGjvy01YUDiCGC1BB59l6AOv7y7hmBIJ4PSwzrL
 +Xj5H5nW+t3yxslLy0eztNzngFVyX5u40NHahCTy0Dx+oy8gFYxwFAtblGFxiNbUtQzw
 MjGDvstN1D0LICPUem0ZFtwOoZkoyPiFL/qZ1Nn/YpA6l53t9PBwx5tzpow/P2F1Snts
 w0p9IFG7U6YPOAWR+1DHlpaG5+UvE0ndZIBWa9bl62ijlluUbIy3wHQyxoHso/GyrdJA
 ZntJEkdR2447PDOG6dcwaLsIji9RZvKKyl5orFwVntM6FkML/b7QV13ZKpOeIsrD0N70
 w9BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723631; x=1728328431;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+pjbId8RK1yFhJcGTNQZsjFNtAxmtpM2CaMQP1gFG+U=;
 b=NzMAvaxUZLgq4k2ASaBbhYSe0AAqX04NFn34aQzdCbIfsGkoeK3AJ6JVwzUtsCf2vp
 SzBnHarL7K3K4BAH//gvdPMP0WY2XZaxmTA6lATYtDyBZqK+u2/CNDdk1epwrevH2z32
 DHGlP5aocoCqlPE/bt/EWW6j7CYx4FNFB0zFNmrq8MDpajwhJVwSi5FTvEIzWHImX8yI
 wEyXiBx5smjfy5kkOQL20jXlO8bdxxXSlB5SVaTwb4ajPo9mS6qHyqZQFmkHSQClvF+t
 eI/4wF5q+Krla0sgIS+IAvX+AwrveOs0Y+ji/CifY+EBi+R6Nsi6USF6jjNWPEyI+wgE
 K71g==
X-Gm-Message-State: AOJu0Yzj20Z+2trJXzyaAevhgS+fmEdVFbuPJ+yM01tKljcwEFIA6QSZ
 MZf66qwZYrD32v7WsAlXMlQrsVmzD5Y5UmT5+NRxJtWbsh7Pj5Zr4NWKmByya395ez1atYGOf0x
 xU9+M+Y5s5FfMHjuOT2RnxwYLThNPag==
X-Google-Smtp-Source: AGHT+IHG+2k9jmiolVX+zI51/GTfifczvvXDeC7XRvpdrATFGfGkW9bjjUR/TjjZFbGigwukeXws5vUcLOOpevkjwgc=
X-Received: by 2002:a05:600c:1547:b0:42c:b950:6821 with SMTP id
 5b1f17b1804b1-42f5844c0b7mr121484625e9.19.1727723630342; Mon, 30 Sep 2024
 12:13:50 -0700 (PDT)
MIME-Version: 1.0
References: <20240930190539.1070243-2-scottie.shore@gmail.com>
In-Reply-To: <20240930190539.1070243-2-scottie.shore@gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 30 Sep 2024 15:13:38 -0400
Message-ID: <CAOCpoWdU3veHUOeaJcB2OL-L-O157Y3EDwtmFgSoswjy_f0ybQ@mail.gmail.com>
Subject: Re: [PATCH] LVM cachevol support
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x330.google.com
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

T24gTW9uLCBTZXAgMzAsIDIwMjQgYXQgMzowN+KAr1BNIFNjb3R0aWUgU2hvcmUgPHNjb3R0aWUu
c2hvcmVAZ21haWwuY29tPiB3cm90ZToKPgo+IFRoZSArc3VmZml4IGZvcm1hdCBpcyBkZXNjcmli
ZWQgYXMgYSBzdGF0dXMgZmxhZyBoZXJlOgo+IGh0dHBzOi8vZ2l0bGFiLmNvbS9sdm10ZWFtL2x2
bTIvLS9ibG9iL21haW4vbGliL2Zvcm1hdF90ZXh0L2ZsYWdzLmMjTDIzOAo+Cj4gSSd2ZSBrZXB0
IHRoZSBtYXRjaCBzaW1wbGUgYW5kIGluIHRoZSBzdHlsZSBvZiB0aGUgY29kZSBhcm91bmQgaXQu
IFRoZXJlJ3MgYSBuZWVkIGZvciBkZWRpY2F0ZWQgZnVuY3Rpb25zIHRvIGl0ZXJhdGUgdGhyb3Vn
aCB0aGUgTFZNIE1EQSwgYnV0IHRoYXQncyBhIG11Y2ggbGFyZ2VyIHNjb3BlLgo+Cj4gSSd2ZSBj
b21waWxlZCBhbmQgdGVzdGVkIHRoaXMgY2hhbmdlLiBCZWZvcmUsIGdydWIncyAibHMiIGRvZXMg
bm90IHNob3cgbXkgTFYgd2l0aCBjYWNoZXZvbCwgYW5kIGdydWItcHJvYmUgZGV0ZWN0cyBpdCBh
cyBhbiAidW5rbm93biBMVk0gdHlwZSIuIEFmdGVyLCBJJ20gYWJsZSB0byBib290IHdpdGggZ3J1
YidzIHJvb3Qgb24gYW4gTFYgd2l0aCBjYWNoZXZvbC4KPgo+IEknZCBsaWtlIHRvIGFja25vd2xl
ZGdlIFBhdHJpY2sgUGxlbmVmaXNjaCwgd2hvIHN1Ym1pdHRlZCBhIHNpbWlsYXIgcGF0Y2ggd2l0
aCBhIGJyb2FkZXIgc2NvcGUsIGFuZAoKWWF5ISBJIGhvcGUgdGhhdCBvbmUgb2Ygb3VyIHBhdGNo
ZXMgbWFrZXMgaXQgaW4gc29vbmVyIHJhdGhlciB0aGFuCmxhdGVyLCBzbyB0aGF0IHRoZSBuZXh0
IHZlcnNpb24gb2YgRGViaWFuIEkgd29uJ3QgaGF2ZSB0byBwYXRjaC4gSWYKeW91IHdhbnQgdG8g
am9pbiBmb3JjZXMgdG8gcHVzaCB0aGlzIHRocm91Z2gsIEknbSBvcGVuIHRvIHRoYXQsIGJ1dApn
aXZlbiBpdCdzIHRha2VuIDggbW9udGhzIHNpbmNlIEkgZmlyc3Qgc3VibWl0dGVkIG15IHBhdGNo
LCBJIGhvcGUKdGhhdCBpdCBkb2Vzbid0IHRha2UgdGhhdCBsb25nIHRvIGdldCBhIG5ldyBtZXJn
ZWQgc2VyaWVzIGluCgo+Cj4gaXNzdWVzIHdpdGggZm9ybWF0dGluZyBhbmQgdW5yZWxhdGVkIGVk
aXRzLgoKSSBob25lc3RseSBkb24ndCB1bmRlcnN0YW5kIHdoeSBJIHdhcyByZXF1ZXN0ZWQgdG8g
ZG8gdGhvc2UKCj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
