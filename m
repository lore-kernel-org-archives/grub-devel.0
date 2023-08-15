Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 726ADC0015E
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 08:18:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVpFv-0004rB-Ch; Tue, 15 Aug 2023 04:18:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qVpFr-0004iz-83
 for grub-devel@gnu.org; Tue, 15 Aug 2023 04:18:20 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qVpFo-0003OT-W3
 for grub-devel@gnu.org; Tue, 15 Aug 2023 04:18:18 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id A3B70637A4
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 08:18:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85FFC433C7
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 08:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1692087487;
 bh=eo0UVpHJwfUxFyAGHywQBVKRoUm20pcmTJfeFArom38=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=nViYR0bBJWWHzlTkxPBWb6UvPb6tbeH4mtTInoWjbefRiX3xE4JxFUsqCa3pT98k/
 rWY0VZRsqaR2fHM/kQwAS9W2ilJyD8U9VNfj5IxaqAPMq8LYqsvQhC/m/CvXZ2fOTU
 f2TAKfbObSZ9I3XI2l1D9OXUIQsMBEgXQd/yi5bJppQHZcr7cM7MGH46X/QpZj8qIx
 nc3Gh+pmEoPvQfc0n42QrLu+cp6K/2Jbdtbr92tVUreZooD9CAf1s/yCzhM87eayQR
 kRcyG/sNIUQCfLAY2OumBc5kjm4/2mY0LrS3KI+P/JNAbJNWhfQSam+XKVALNMICBa
 hiJWzg11M+gmQ==
Received: by mail-lf1-f51.google.com with SMTP id
 2adb3069b0e04-4fe11652b64so8005519e87.0
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 01:18:07 -0700 (PDT)
X-Gm-Message-State: AOJu0YxzXSxFIjv2WFU9Oilmz/RkL5NNxaxR4hLOSfv000SDzyhGmsF3
 seeHjffrNwfAuyKrdoVmgRJiNpAElqyy69P++6c=
X-Google-Smtp-Source: AGHT+IG1l3BUyIZpdQp2itKoTcEtqCHSp7N7WUJY4spBg+fxnWeBM2yd0X2zupdisA8zx8Q7KLMtNquBttws8HYxeLk=
X-Received: by 2002:a05:6512:1051:b0:4fb:744e:17db with SMTP id
 c17-20020a056512105100b004fb744e17dbmr10281260lfb.1.1692087485923; Tue, 15
 Aug 2023 01:18:05 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
In-Reply-To: <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Tue, 15 Aug 2023 10:17:54 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
Message-ID: <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Frank Scheiner <frank.scheiner@web.de>,
 Oliver Steffen <osteffen@redhat.com>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>, 
 Pedro Miguel Justo <pmsjt@texair.net>
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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

T24gVHVlLCAxNSBBdWcgMjAyMyBhdCAwNTo0MiwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVu
a28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPj4KPj4gLgo+Pgo+PiBBcmQgdGhpbmtzIHRo
YXQgYSA2NCBiaXQgYWxpZ25tZW50IGZvciBFRkkgR1VJRHMgaXMgYSBtaXN0YWtlIC0gc2VlIFsx
XQo+PiBhbmQgWzJdLiBIZW5jZSBMaW51eCB1c2VzIGBfX2FsaWduZWQoX19hbGlnbm9mX18odTMy
KSlgIGZvciAiZWZpX2d1aWRfdCIKPj4gc2luY2UgMjAxOS4KPgo+Cj4gTXkgcGF0Y2ggcHJlc2Vu
dHMgYSByZWxpYWJpbGl0eSBwYXJhZGlnbTogYWNjZXB0IGFsbCBpbnB1dHMsIHByb2R1Y2Ugb3V0
cHV0cyB0aGF0IGFyZSBhbHdheXMgYWxpZ25lZCB0byA4LWJ5dGUuIEl0IGNhbiBtYWtlIHNlbnNl
IGV2ZW4gdGhvdWdoIEkgYWdyZWUgdGhhdCByZXF1aXJpbmcgOC1ieXRlIGFsaWdubWVudCBmb3Ig
VVVJRCBpcyB3ZWlyZC4gWWV0IGl0J3MgZGlmZmljdWx0IHRvIGtub3cgaWYgc29tZSBvYnNjdXJl
IGZpcm13YXJlIGRvZXMgcmVseSBvbiBpdCBpbiBzb21lIG9uZSBpbiBhIHRob3VzYW5kIGVkZ2Ug
Y2FzZQoKKzEKClRoZSBMaW51eCBzaWRlIGNoYW5nZSBlbnN1cmVzIHRoYXQgdGhlIE9TIGRvZXMg
bm90IHByZXNlbnQgbWlzYWxpZ25lZApHVUlEcyB0byB0aGUgZmlybXdhcmUuCgpUaGUgcHJvYmxl
bSB3aXRoIDgtYnl0ZSBhbGlnbm1lbnQgaXMgdGhhdCBpdCBkZXZpYXRlcyBmcm9tIEVESzIsIGFu
ZApjb3VsZCByZXN1bHQgaW4gc3RydWN0IGxheW91dCBjaGFuZ2VzIGR1ZSB0byBwYWRkaW5nLiBH
aXZlbiB0aGF0IEVESzIKdXNlcyAzMi1iaXQgYWxpZ25tZW50IG9ubHksIHNvbWUgb2YgdGhlIHN0
cnVjdCB0eXBlcyBpdCBkZWZpbmVzIG1pZ2h0CnN1ZGRlbmx5IG5lZWQgdGhlIF9fcGFja2VkIGF0
dHJpYnV0ZSBvbiAzMi1iaXQgYnVpbGRzIGlmIHRoZSBhbGlnbm1lbnQKb2YgdGhlIEdVSUQgdHlw
ZSBpcyBpbmNyZWFzZWQgdG8gNjQgYml0cy4KCkUuZy4sCgpzdHJ1Y3QgewogIHZvaWQgKgogIGd1
aWQKfQoKd2lsbCBoYXZlIG5vIHBhZGRpbmcgaW4gMzItYml0IEVESzIgYmFzZWQgZmlybXdhcmUg
YnVpbGRzLCBldmVuIGlmIHRoZQpzcGVjIGNsYWltcyB0aGF0IEdVSURzIGFyZSA2NC1iaXQgYWxp
Z25lZC4KClNvIHRoZSBsb3dlc3QgcmlzayBjaGFuZ2UgZm9yIExpbnV4IHdhcyB0byBpbmNyZWFz
ZSB0byAzMi1iaXQKYWxpZ25tZW50LCBhcyBpdCBmaXhlcyBhbnkgcG90ZW50aWFsIGlzc3VlcyB3
aXRoIG1pc2FsaWduZWQKbG9hZC1tdWx0aXBsZSBpbnN0cnVjdGlvbnMgb24gQVJNLCBhbmQgb3Ro
ZXIgYXJjaGl0ZWN0dXJlcyBkb24ndCBjYXJlCnRoYXQgbXVjaCBhYm91dCBhbGlnbm1lbnQgYW55
d2F5LgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
