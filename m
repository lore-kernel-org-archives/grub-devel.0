Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81C5FC87FCB
	for <grub-devel@archiver.kernel.org>; Wed, 30 Jul 2025 18:43:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhBl4-0004TQ-DN; Wed, 30 Jul 2025 14:42:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uh9Po-0000J0-JF
 for grub-devel@gnu.org; Wed, 30 Jul 2025 12:12:33 -0400
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uh9Pk-0001Js-Rj
 for grub-devel@gnu.org; Wed, 30 Jul 2025 12:12:26 -0400
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-61568fbed16so3726058a12.3
 for <grub-devel@gnu.org>; Wed, 30 Jul 2025 09:12:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753891943; x=1754496743; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SyKF18e44Jqevuf2b2E2nFBWlaGS5Uzr1RXD4agzZPo=;
 b=X6OHexmvp/WjO85WCb5wCZ0vKou4/6rRuo1LP8qP8G/+1k+p+FRwPMeidtpWKuzfc/
 +nN7brOODSqSaEKq1lukiMTggHd1oszji04yCRsmfEPw6bZEB0YvIy3UFVT+5k0k/AcA
 ljMdUP3Vk2zUVZHg3YOhDF3Dhv58gS1GM9/a2bWau5tTgGRrifSGku/hvJ+AOBrCvuQF
 DUCcGDXTQJnPLbbIx4WZahXLQGUA/ikOgehlQ7ee+G4onBtiaWN6pk04FFZ4fXfZb93C
 91Ae4t3NJ7DA5A8zq75vM/CbdxSiHiyZoe5osCRGVZG+ZHxll2wtYt0e4VjvbUHx4Ter
 uRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753891943; x=1754496743;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SyKF18e44Jqevuf2b2E2nFBWlaGS5Uzr1RXD4agzZPo=;
 b=urEhBrmwslH2hzhkPEAVMNV2gDvfgEnzHEygfxKuH42QP5GWvuoRnsGnlqbi/I0+Ut
 q1uwzYmWnyUsBb5JwgNzsWujgYcP8+b0VV/xCvi2tZyTQGM+X/ItaUE+PH3vKUl0SVKO
 uKk7K1/+rGzh5ruQkXFvXUtgdwXigfK8uVW6ni3xbCm62vICcqq4RuZwxmWetZAk1nVH
 0iC9TlsLjgE/4A7NMloCLnPJmun+CeKWIgsI217pp3Y8giG4ObsqOl1jNynMBhkEYjEC
 3w33tZwj/wbCO7PRWzPXtvqcVH0SX5tgviJm1/BFqXpbzM2Oye4bZSgosKLCmSH7au1z
 xf0Q==
X-Gm-Message-State: AOJu0YwvRKrzL2iJfRsbk2FPFYrRiOGXi2TyfXnx7IZ3HjO4WWj/XWpt
 Ec6l4E2/ux1qCq43GiAW7euKfHFFhK+Mq/7vwqeSq6jfzbGyPRVIdc+5rdcPZyJ87ptGLptGFVr
 lDH1EcvCco93fqZsq+NfHOzam/C+XSf4=
X-Gm-Gg: ASbGnctrEnhaln5goqlEzbrggatQ1Tn9h5EavEW7PDfVuOGJsmGvcZZEAAx5hU5z4vt
 fV1v7/o+eyyYT+4Lo6TH6gA2TQQ6n5uItXyrO2JUktRkkq796orpnXEIj/XpLERF5C92L0deHHe
 6e7B5CuMg5sn4JqAPORNRJ+C4P632g7Y6drSxiirpOBZBW4qvUfhLN5Z6IeEv3TxpIdRA8FxwAm
 Es0WSk=
X-Google-Smtp-Source: AGHT+IFuO4gTlEYZEJjinzP+oTJnK+/wprHpETmZWhdGZA9GdntzPA7W9kP6wfOfReWcBw9YeC0jx751mkt8ouMRuQI=
X-Received: by 2002:aa7:d792:0:b0:612:bd30:d326 with SMTP id
 4fb4d7f45d1cf-615871e533amr3721549a12.22.1753891942427; Wed, 30 Jul 2025
 09:12:22 -0700 (PDT)
MIME-Version: 1.0
References: <20250711042111.298421-1-mchang@suse.com>
In-Reply-To: <20250711042111.298421-1-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Wed, 30 Jul 2025 09:11:45 -0700
X-Gm-Features: Ac12FXwZdRSM8PdgoPcwXHoSa6BATuUgvM0tcaRvacveBfZ9H_rCoXqrinGDJPM
Message-ID: <CAEg-Je98-=qex3pmO69cu_RkyVhVEYQTh9BDgJHoNL+OvBCYZg@mail.gmail.com>
Subject: Re: [PATCH] Support environment block in btrfs reserved area
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gVGh1LCBKdWwgMTAsIDIwMjUgYXQgOToyMeKAr1BNIE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4gd3JvdGU6Cj4KPiBPbiBCdHJmcywgR1JVQiBjYW5ub3QgdXBkYXRlIHRoZSBlbnZp
cm9ubWVudCBibG9jayAoZ3J1YmVudikgYmVjYXVzZQo+IGZpbGUgYmFzZWQgd3JpdGVzIHZpYSBi
bG9ja2xpc3RzIGFyZSBpbmNvbXBhdGlibGUgd2l0aCBCdHJmcyBDT1cgKENvcHkKPiBPbiBXcml0
ZSkgZGVzaWduLiBBbHRob3VnaCBHUlVC4oCZcyBmaWxlc3lzdGVtIGRyaXZlcnMgYXJlIHJlYWQg
b25seSwKPiBlbnZpcm9ubWVudCB1cGRhdGVzIHJlbHkgb24gcmF3IGJsb2NrIGFjY2VzcyB0byBm
aXhlZCBsb2NhdGlvbnMsIHdoaWNoCj4gaXMgbm90IHNhZmUgb24gQnRyZnMgZHVlIHRvIGl0cyBk
eW5hbWljIGJsb2NrIHJlbG9jYXRpb24uCj4KPiBUbyBhZGRyZXNzIHRoaXMsIHdlIGludHJvZHVj
ZSBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmlyb25tZW50Cj4gYmxvY2sgaW4gYSBm
aXhlZCBibG9jayB3aXRoaW4gQnRyZnMgcmVzZXJ2ZWQgYm9vdGxvYWRlciBhcmVhLCBhbiB1bnVz
ZWQKPiByZWdpb24gaW4gdGhlIGRldmljZSBoZWFkZXIgaW50ZW5kZWQgZm9yIGJvb3Rsb2FkZXIg
dXNlLgo+Cj4gVGhpcyBwYXRjaCBhZGRzIGZzX2VudmJsayBoZWxwZXJzIHRvIGdydWItZWRpdGVu
diBmb3IgYWNjZXNzaW5nIHRoZQo+IHJlc2VydmVkIGFyZWEgZGlyZWN0bHkuIFZhcmlhYmxlcyB0
aGF0IHJlcXVpcmUgcnVudGltZSB3cml0ZSBhY2Nlc3MKPiBkdXJpbmcgYm9vdCwgc3VjaCBhcyBu
ZXh0X2VudHJ5LCB3aWxsIGJlIG1pcnJvcmVkIGludG8gdGhpcyBleHRlcm5hbAo+IGJsb2NrLiBP
dGhlciB2YXJpYWJsZXMgd2lsbCByZW1haW4gc3RvcmVkIGluIHRoZSBmaWxlIGJhc2VkIGdydWJl
bnYgc28KPiB0aGV5IGNhbiBrZWVwIHBlciBzbmFwc2hvdC4KPgo+IFRoZSBlbWJlZGRpbmcgbG9n
aWMgaXMgYWxzbyB1cGRhdGVkIHRvIG1hcmsgdGhlIHJlc2VydmVkIGFyZWEgYXMgdXNlZCB0bwo+
IGF2b2lkIGNvbmZsaWN0cyB3aXRoIGVtYmVkZGVkIGNvcmUgaW1hZ2VzLgo+Cj4gVGhpcyBlbmFi
bGVzIHN1cHBvcnQgZm9yIHJ1bnRpbWUgZW52aXJvbm1lbnQgdXBkYXRlcyBvbiBCdHJmcyByb290
Cj4gdm9sdW1lcywgYWxsb3dpbmcgdG9vbHMgbGlrZSBncnViLXJlYm9vdCB0byBib290IGFuIGVu
dHJ5IG9uY2UuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5j
b20+Cj4gLS0tCgpMb29rcyBnb29kIHRvIG1lIGFuZCBzZWVtcyB0byB3b3JrLgoKUmV2aWV3ZWQt
Ynk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KCgotLSAK55yf5a6f44Gv44GE44Gk
44KC5LiA44Gk77yBLyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
