Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94F05C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 18:16:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAZSS-0003Mf-NF; Fri, 24 May 2024 14:16:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZSK-0003Km-SQ
 for grub-devel@gnu.org; Fri, 24 May 2024 14:15:57 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZSI-0003Aa-1v
 for grub-devel@gnu.org; Fri, 24 May 2024 14:15:51 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2e95a1d5ee2so23733181fa.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:15:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716574548; x=1717179348; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=JYBqQmkDozr5thgxnD6MhNRjheVaWh3f2N4jVUDhaFM=;
 b=Fcg2joWNuhqtYqhq5Z5bRnSjUj4xQ8UM4dsyuiSgUPQxONB2SjIHwf8d8llTwqKINQ
 azT5t7lgj3i4bJvSRM9R3h78PvwAu/wAhXPlQffe8gBaIsDGK5a78MKFCVX1g+tTKL8h
 TwItc7BoVZ69GPGno7m7N73O78xPpA66MTIInJ6N3DtvKERUfIBc4++b3QoXrJVZ0R/6
 LaTeHKt4brNjUSFiYtgEdZ8IIYsSqg8ii2nX9iv+30GjDkSAzJ2EBgJYhrhHZB1M99mK
 lN0sBC2om/ynbWzLxczNybPlpgnQVtaiPuiLaO0xogt11tXIMG9ciik1qqCAktJvnQn6
 8nXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716574548; x=1717179348;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JYBqQmkDozr5thgxnD6MhNRjheVaWh3f2N4jVUDhaFM=;
 b=VZUG44t+mj6cU57C5mv80T+aYUch3ASDUDER15aN3O8mest2/iwl6B0PrPzP+B8qOT
 rd5yUAcW3097lKWRtkUiyncqWLEAelOHzgWV2160PLvCUPxLx0TZ1J0Co1sdxEsYs9B/
 6iY9itluR04DjfXbeDDRisnECgiRgEun1a+dobGRoyeKE5vx6dWBOUSxgo0Nlwv7nUSm
 xIdFUjtmyaaULpU/fVLTia/kKUMFa97d6vUpLem0L6R24P9REybV62OIcxAIuPQaeIIh
 44FBD7hK5egZBa7GZOxD3Tg1bCYCLZnwJ51t+lu1UA9FNL9peBwz6aCtgqLNzjW/8dD9
 gbDQ==
X-Gm-Message-State: AOJu0YwHTgjrJgaKdHb4rQE5xfegrpj24XOgXrxo88hQFCCXQeWx0hkZ
 EmEW8tEb3c+Y+NHfRG4CMsPSraWQRV2Gowvr6KJ9ln0lUZU8/zkjBVGpZeaMv3Z+ox6Ey+qyW7g
 K+UgKouNUS72nw2Uw9pXxj2EbvA/OGBxE/vdmAw==
X-Google-Smtp-Source: AGHT+IFcqQ60Ppoxe0dNN+UIcsNKNRt0NqjN3j7jipmkZZlFOUh6m4wtlE9+JRvWMrGYoaJgX9N6HPMNiz/t9efs5DQ=
X-Received: by 2002:a2e:a304:0:b0:2e1:a504:f9ec with SMTP id
 38308e7fff4ca-2e95b0c1546mr25360341fa.23.1716574547508; Fri, 24 May 2024
 11:15:47 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-10-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-10-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 21:15:05 +0300
Message-ID: <CAEaD8JP_wBLaVBwBXhNOv+k+jCxBKvgY4+F0F2T7D9suTCN5WA@mail.gmail.com>
Subject: Re: [PATCH 09/15] grub_dl_load_segments(): page-align the tramp/GOT
 areas too
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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

PiAtICB0c2l6ZSArPSBBTElHTl9VUCAodHJhbXAsIEdSVUJfQVJDSF9ETF9UUkFNUF9BTElHTik7
Cj4gLSAgaWYgKHRhbGlnbiA8IEdSVUJfQVJDSF9ETF9UUkFNUF9BTElHTikKPiAtICAgIHRhbGln
biA9IEdSVUJfQVJDSF9ETF9UUkFNUF9BTElHTjsKPiAtICB0c2l6ZSArPSBBTElHTl9VUCAoZ290
LCBHUlVCX0FSQ0hfRExfR09UX0FMSUdOKTsKPiAtICBpZiAodGFsaWduIDwgR1JVQl9BUkNIX0RM
X0dPVF9BTElHTikKPiAtICAgIHRhbGlnbiA9IEdSVUJfQVJDSF9ETF9HT1RfQUxJR047Cj4gKyAg
dHJhbXBfYWxpZ24gPSBHUlVCX0FSQ0hfRExfVFJBTVBfQUxJR047Cj4gKyAgaWYgKHRyYW1wX2Fs
aWduIDwgYXJjaF9hZGRyYWxpZ24pCj4gKyAgICB0cmFtcF9hbGlnbiA9IGFyY2hfYWRkcmFsaWdu
Owo+ICsgIHRzaXplICs9IEFMSUdOX1VQICh0cmFtcCwgdHJhbXBfYWxpZ24pOwo+ICsgIGlmICh0
YWxpZ24gPCB0cmFtcF9hbGlnbikKPiArICAgIHRhbGlnbiA9IHRyYW1wX2FsaWduOwo+ICsgIGdv
dF9hbGlnbiA9IEdSVUJfQVJDSF9ETF9HT1RfQUxJR047Cj4gKyAgaWYgKGdvdF9hbGlnbiA8IGFy
Y2hfYWRkcmFsaWduKQo+ICsgICAgZ290X2FsaWduID0gYXJjaF9hZGRyYWxpZ247Cj4gKyAgdHNp
emUgKz0gQUxJR05fVVAgKGdvdCwgZ290X2FsaWduKTsKPiArICBpZiAodGFsaWduIDwgZ290X2Fs
aWduKQo+ICsgICAgdGFsaWduID0gZ290X2FsaWduOwoKV2h5IG5vdCB1c2UgZ3J1Yl9tYXggZm9y
IGJldHRlciByZWFkYWJpbGl0eT8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
