Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4523BEDF04C
	for <grub-devel@archiver.kernel.org>; Thu, 12 Feb 2026 07:53:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqRW7-0005FK-Eg; Thu, 12 Feb 2026 02:53:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vqRW4-0005F5-8e
 for grub-devel@gnu.org; Thu, 12 Feb 2026 02:53:36 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vqRW2-0006A9-Jn
 for grub-devel@gnu.org; Thu, 12 Feb 2026 02:53:35 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-387032e855eso11386041fa.0
 for <grub-devel@gnu.org>; Wed, 11 Feb 2026 23:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1770882811; cv=none;
 d=google.com; s=arc-20240605;
 b=JB6sjtz5KfuiQTKjJgXFNv7vhcLAeEYP5iFzQtSJVf/93UDEcVwALXf+ujzjSZfyoR
 bT/OykJt+j2IG0TFDdn1BpaRiud/6j8Unvvbm0QcndO9oS2z1lxgE5yqaD7H+2M6gtKr
 rk59W0IEEnHtMLNs2fj4uRv7KucjJNszZemI4UdezC86i/doCi1IgMOxKzSp26GuAWwz
 H7nQE1D4kf4JY1NFGT3MZsMygxNg7EvtcwXRlmHkSsvZzkHrQUdsvccB2ziy9zDzIJ8O
 0HkvKcKwaUGr0oII7YHSNC6WSuf157jjsaQXAppp9D+t0CwcKe05VzNMYsf1A8erNFAX
 qXdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=U88SKxqozBQt7OT92Zqq/jluVTGTTsIZbPaZgh8F3LE=;
 fh=r64kEuR8mfsVJN4kLMAS2qVCuAQfbYjX7+WfwX72Hec=;
 b=cr/hiraH5xwg15GsQkGKR7PN0FEoWP81Qw5JyfkLr2ApxYK2SZlnShC5c0SH6Cvd8J
 Pb5tPkoSHGCLU1OJ+48VOaY5UbxnLQ9BZ0ex/AXb0sLUNnsFwYB94cV1MD3P5kbTbAua
 u7kXqhAjBvw6vx/jT54oZ+PhvFtOPAXvZypqFHehunxIBkVhk2M0t/jch7d7p341Jiat
 vMPHZQQRiZ1T6N0y9ZZwta4hPXcuTkJ5nAaFDPTzs5JgnVj3kcyjcnPiiSWfu5m34Lh0
 XijmU/jg0m/+ENtCMVSZ6XU9xkVFf2LdVCTURAVy1hMIK122VQxd/Za/QVVw2C/50ItP
 oz9w==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1770882811; x=1771487611; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=U88SKxqozBQt7OT92Zqq/jluVTGTTsIZbPaZgh8F3LE=;
 b=XVkEiSF3N/FSGQOIJUae9nOqsYZkSdZH8Hn7u6K9ouBBBerw7r4A2Tm4jZXlCg4Xbb
 Rif9ktwrOOMcxXVu5MdnsmFCq9Kv3BF8IWEKV6DLK+YR91IdrjdjqBzEmGiwLORhMUi6
 Vwiz80vqy54a7XfDeTTx/nMR9NGZSseNTssQ7qUh7UwBI/CfxYqgo4rai1zMkRoj04fs
 aXalwPk7obdpiwg9idm9LaRErNgaufN+6ZkyWSCLAindHaA0HJggt0B9V04sqF5bCKk8
 XqyF5vDESpJ/R+49Sy57lRuKySzQ1xBmjdZkS+QM4Xzp1znvaALalIWNfIXhQjtxSs8J
 e+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770882811; x=1771487611;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=U88SKxqozBQt7OT92Zqq/jluVTGTTsIZbPaZgh8F3LE=;
 b=eybORfkiB+aPLk8g/cbng+Rv0IQe3wF6FuhOg10KvP0vVbcSwD3dqvCBm0xb4aGyiQ
 yxt+U6r9LvueNyjAaQ8ekiJSxUetc61nTl8PE9yQyk7CjN6uA/I8b65HiT3vHg3Ut8rF
 jvE5qX1Eev9yEALYzoeXZ89ovrFZrkBLgX86sU9Z5reDfTuCaenJaGsrQ8XW27nILdTR
 4hO0YWxt5u0mSV+JflyLx3ijdh49tFtequ89G8zBbYSfCTTEceBk0mJodX1f1IJ/JETs
 7yEBSme0rK1nr2USlAM6so4Aq1I4DuKqCy6HUAqoYg/xFL/5gL5gAFFRXHegZccwjPgN
 qw/w==
X-Forwarded-Encrypted: i=1;
 AJvYcCXzZp3l4pWdd/kfgEMqamsTMad0+AzDM21lJgO5JxrrwjjDdTzILKRC4f40JfoXQI7OrhurXpHOsOpD@gnu.org
X-Gm-Message-State: AOJu0YwyWjRhP/ENd3eQUPi4jBk0JzJDWQZy6Oz2KHuQvu6QIkjoUoIB
 nLLq+VTchemKOA0SIbb2wtJCV7LWMYcVeFZ0Hz+h/hvlqnuTwToPuL36fXc8YE9RnYx/PqxvAh1
 qte8f3CFjjPbbbSIQShGHrCpgZ6IfsW9BzaQDYy0wHw==
X-Gm-Gg: AZuq6aLaXMcJUOEaXLNnKmknmUCiN3LiEzc9kJ3g+qVsW402gnPgRmGOKjepK+Bi4Rm
 ZO90J4lqDMgUE1wpQ3JWNi09L2otyZXMyxmzqAFKPcO/W9RvQK2G7PgKLlNQguWQCcwq8KPMAnC
 HoHTxjBWnwdYFEDnWLxjNTzlu8ee3YKoYkjoCDq2gA4y8Kz6OgS8kYwGo1AoukvZ8d2zcb1MLvE
 qdHaEHbeV/AAqjRcePSu0aP83UhPJceXsrnoANEEMoVJqiJHkx704AorxEpHOI1LPvtQxSG0/At
 t78ILOS3
X-Received: by 2002:a2e:ab0f:0:b0:383:1d66:c204 with SMTP id
 38308e7fff4ca-38711133c85mr5407961fa.38.1770882811202; Wed, 11 Feb 2026
 23:53:31 -0800 (PST)
MIME-Version: 1.0
References: <cover.1770683931.git.nvinson234@gmail.com>
 <20260210154741.6zzavjzf3pr3qw2h@tomti.i.net-space.pl>
 <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
In-Reply-To: <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
Date: Thu, 12 Feb 2026 09:53:19 +0200
X-Gm-Features: AZwV_QjyF9qKTSi96fjuQWyfOpTxRQrBblUFesCRvScnEYMJ84GNc_KRZ21xThQ
Message-ID: <CAPZ8gQtfcmCKaTmC99z0wF_M0jByOih4O7qaKuB2LrJuLZhoCA@mail.gmail.com>
Subject: Re: [PATCH v2 0/8] Improve ld.lld-21+ compatibility when building
 i386-pc target
To: nvinson234@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=radoslav.kolev@suse.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, floppym@gentoo.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBGZWIgMTEsIDIwMjYgYXQgMToyOOKAr0FNIE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNv
IGluIGEgbGlua2VyCmVycm9yLiBGdXJ0aGVybW9yZSwKPiBUaGUgY2hhbmdlcyBmb3Igb2ZwYXRo
LmMgYXJlIGEgYml0IG1vcmUgaW52b2x2ZWQgYmVjYXVzZSB0aGUgb3JpZ2luYWwKPiBjb2RlIHdv
dWxkIG1vZGlmeSB0aGUgc3RyaW5nICdlZCcgcG9pbnRlZCB0by4gV2l0aCBDMjMsIGVkIG5lZWRz
IHRvIGJlIGEKPiAnY29uc3QgY2hhciAqJyBiZWNhdXNlIHN5c2ZzX3BhdGggaXMgYSAnY29uc3Qg
Y2hhciAqJy4gVGhpcyBhbHNvIG1lYW5zCj4gdGhhdCB0aGUgbGluZSAiKnEgPSAnXDAnIiBpcyBu
byBsb25nZXIgdmFsaWQgYmVjYXVzZSB5b3UgY2Fubm90IHNhZmVseQo+IG1vZGlmeSBhIGNvbnN0
IGNoYXIgc3RyaW5nLgoKSSBtYXkgYmUgY29tcGxldGVseSBtaXNzaW5nIHNvbWV0aGluZyBpbXBv
cnRhbnQgaGVyZSwgYnV0IEkgcnVuIGludG8KdGhlIHNhbWUgaXNzdWUgdHJ5aW5nIHRvIGJ1aWxk
IGFnYWluc3QgZ2xpYmMgMi40MyBhbmQgbXkgZml4IGZvcgpvZnBhdGguYyB3YXMgbGVzcyBpbnZh
c2l2ZS4gSSdtIHNlbmRpbmcgbXkgcGF0Y2ggaW4gYSByZXBseSwgcGxlYXNlCmhhdmUgYSBsb29r
LgoKUmVnYXJkcywKUmFkbwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
