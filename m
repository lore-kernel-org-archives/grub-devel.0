Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26D98D358CE
	for <grub-devel@archiver.kernel.org>; Thu, 29 Jan 2026 08:03:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlMzA-00048k-LX; Thu, 29 Jan 2026 03:02:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vlMz5-000485-92
 for grub-devel@gnu.org; Thu, 29 Jan 2026 03:02:35 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vlMz1-0007os-OC
 for grub-devel@gnu.org; Thu, 29 Jan 2026 03:02:33 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-432d2c96215so565522f8f.3
 for <grub-devel@gnu.org>; Thu, 29 Jan 2026 00:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1769673748; x=1770278548; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=abHm2VlZgCGMtKId+UgR1nQ6DXRYaSKgbbSrTOjMFNw=;
 b=ROZgWxwBeGfPmu5fPbVeEJ40FJ1JSR5lNTFuGr2Mh6kXBXsocJatvrdQFE/EpjIm8E
 NszaoQ5QNpkMeP2XW+weG/lNkcr5522tLkM5KxdY/siegzw7YpWSIN6WgqRf66fr5MQS
 PN+RZIerysfR//HCVc2RYnLfskmfvazwSA0+vY/sW6FB8Vtco1s3FbfaTEhcQeh80kuq
 qXh7mKJIN3tysQmQLNREpqpGFWIJh29joFCF1f4t4ajT1ckIiQgK79L1tJ8/qtjn226V
 Ks8zczgcjw+crDPHS591hVPGga9FiaCHNS5m0N4zTSIWZ5HLBZ4cQ2xLYwysyLT9zd+x
 xhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769673748; x=1770278548;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=abHm2VlZgCGMtKId+UgR1nQ6DXRYaSKgbbSrTOjMFNw=;
 b=Qh6oeB6d4/15H6FARBbu2Sg7ndIz80m8aF5gKQqLMeOyD2H1WxVun9UKhsFxljNSav
 dVyS/fC1f8jqsfh6VQdSppx2ham2XSrvBpUgaR5iU7aL7wgp2ogD9YVJxk6XkTwF2MkV
 i84pN2g3yTYDY+iQ0EghvZi9JjDYEjriLJ+L7mcYfd4gWghe2gEzVmTf7wol3RgXeqHw
 wVAgkeAO1t2Njiv6zxAD5Xfh89GtqbLI6OsrsfJZZuz+XaGbDxP24Nq7kPTvq8ZbsXjJ
 xzs9xzRATrqbDK2ZlrYyQD0AjOInAhl6Ml5jVRpym1ATpSPv4zPxQ/VBNwU+QgC5J9CE
 4DfA==
X-Gm-Message-State: AOJu0YzYGI6Q4cM+tLLkanG9zBKULuUUDP5jOkt8gimjN38efXelnc6Q
 AxSX0Pi1C7CkdYW1NBgd03XrSj1C2Y7qrse3UFVWd3O0G2MfOMuTk1DBz8/JfJwO/T6qMznYhXQ
 uTe7f
X-Gm-Gg: AZuq6aLTTuHSq0w1CRL1pPfSy5wQPHWw5mlxWbHBaJl3dv7wW3BCr9xppt5RS6HKSCv
 px27kUIV5F0veAvxpdfvTHZeZh0IUEKPb1torvAp3GDuEUDWMKGB03OSxv4ymk9Us+CvBCJR1+K
 Fa2DIVs/YnVvdhtQS19KiCZZIfnoL0lq8ErvVAW1q0OENc9MeWjretygIMWoh2hFiuEzEhmSxaC
 dX9gleFKKqy2fdIqg1HpV6XWVMgENdDX6Xu+idAhvX6oLl2yfZ2S7NkcIc9DsqfE56kEZSZaFLY
 H7+Rl2dT1gZDHl6pR4WBB/1+ZjWK1eqNOdbljjF5XikxeUpFItx04lp7JujtmFyL37Lkc54/1jf
 D79vWD99pe6UXIOrN+Ecfb8dnqE0/gYEM1+LHurcyXgav22MtXI1FG4feBvYm3ec3v5xrHkzjn+
 PBwkEiroUjVcOWE1tpn11UW/HZWrLG7ocOxFzbiPVfkEb58OnkkNJZGrBTbIukAAe2Ta7r7zEyO
 YrVAis=
X-Received: by 2002:a05:6000:428a:b0:431:9dd:2cca with SMTP id
 ffacd0b85a97d-435dd023fc5mr9848897f8f.7.1769673747531; 
 Thu, 29 Jan 2026 00:02:27 -0800 (PST)
Received: from localhost
 (2001-b011-300c-fb3c-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:fb3c:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-435e10edfccsm11901646f8f.17.2026.01.29.00.02.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Jan 2026 00:02:27 -0800 (PST)
Date: Thu, 29 Jan 2026 16:02:17 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] 00_header: Omit loading efi_uga on non-x86 EFI platforms
Message-ID: <upyjh4xvlbezhwod3iewvl36htct6lxez4anif6aqzy6jjw3dj@kcmjapfoysov>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 Gerd Hoffmann <kraxel@redhat.com>
References: <20260126081924.271609-1-mchang@suse.com>
 <aXc8h9HUaxSRsq1i@sirius.home.kraxel.org>
 <6j3deqqbfcfzuzcuswydpkshu4vhdd3jlkvf4en3xicgsnfurm@egyxfemxmomt>
 <aXibgdk64My2zcH8@sirius.home.kraxel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aXibgdk64My2zcH8@sirius.home.kraxel.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=mchang@suse.com; helo=mail-wr1-x435.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMjcsIDIwMjYgYXQgMTI6MTM6MjVQTSArMDEwMCwgR2VyZCBIb2ZmbWFubiB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBUdWUsIEphbiAyNywgMjAyNiBhdCAxMDowNToyN0FN
ICswODAwLCBNaWNoYWVsIENoYW5nIHdyb3RlOgo+ID4gT24gTW9uLCBKYW4gMjYsIDIwMjYgYXQg
MTE6MTM6MTZBTSArMDEwMCwgR2VyZCBIb2ZmbWFubiB3cm90ZToKPiA+ID4gICBIaSwKPiA+ID4g
Cj4gPiA+ID4gSG93ZXZlciB0aGUgZWZpX3VnYSBtb2R1bGUgaXMgb25seSBlbmFibGVkIGZvciB4
ODZfNjQtZWZpIGFuZCBpMzg2LWVmaS4KPiA+ID4gPiBUaGUgc2NyaXB0IHNob3VsZCB0aGVyZWZv
cmUgY2hlY2sgdGhlIENQVSB0YXJnZXQgYmVmb3JlIGF0dGVtcHRpbmcgdG8KPiA+ID4gPiBsb2Fk
IGl0Lgo+ID4gPiAKPiA+ID4gT3IganVzdCByZW1vdmUgZWZpX3VnYT8KPiA+ID4gCj4gPiA+IHRp
YW5vY29yZSBoYXMgcmVtb3ZlZCB1Z2Egc3VwcG9ydCBmcm9tIHRoZSBzb3VyY2UgdHJlZSBsYXN0
IHllYXIsIG5vdGluZwo+ID4gPiB0aGF0ICJUaGUgVUdBIEkvTyBhbmQgRHJhdyBwcm90b2NvbHMg
YXJlIGRlcHJlY2F0ZWQgc2luY2UgVUVGSSAyLjAgd2FzCj4gPiA+IGludHJvZHVjZWQiLiAgVUVG
SSAyLjAgc3BlYyB3YXMgcmVsZWFzZWQgaW4gSmFudWFyeSAyMDA2Lgo+ID4gPiAKPiA+ID4gaHR0
cHM6Ly9naXRodWIuY29tL3RpYW5vY29yZS9lZGsyL3B1bGwvMTEyMDAKPiA+IAo+ID4gVGhhbmtz
IGZvciB0aGUgaW5mby4gWWVzLCBpdCBsb29rcyBsaWtlIGEgdmlhYmxlIGRlY2lzaW9uIHRvIHJl
bW92ZSBpdAo+ID4gYXMgd2VsbC4gSG93ZXZlciB0aGUgcGF0Y2ggaXMgaW50ZW5kZWQgYXMgYSBx
dWljayBmaXggZm9yIHRoZSByZWxlYXNlZAo+ID4gMi4xNCBicmFuY2gsIHdoZXJlIGVmaV91Z2Eg
aXMgc3RpbGwgYSBzdXBwb3J0ZWQgbW9kdWxlLgo+ID4gCj4gPiBQZXJoYXBzIGEgc2VwYXJhdGUg
ZHJvcCByZXF1ZXN0IHRvIGRyb3AgaXQgaW4gdGhlIG5leHQgR1JVQiByZWxlYXNlCj4gPiB3b3Vs
ZCBiZSBiZXR0ZXIsIGFuZCB3b3VsZCBhbHNvIGFsbG93IG1vcmUgdGltZSB0byBjb2xsZWN0IGZl
ZWRiYWNrLgo+IAo+IFdlbGwsIHRoZSByZW1vdmFsIGNhbiBiZSBzdGFnZWQgaW4gdHdvIHN0ZXBz
LCBmaXJzdCByZW1vdmUgZnJvbSB0aGUKPiBjb25maWcsIGFuZCBpbiBjYXNlIG5vYm9keSBtaXNz
ZXMgaXQgZm9yIG9uZSByZWxlYXNlIGN5Y2xlIHB1cmdlIGl0Cj4gY29tcGxldGVseSBmcm9tIHRo
ZSBjb2RlIGJhc2UuCj4gCj4gSU1ITyByZW1vdmFsIGZyb20gdGhlIGNvbmZpZyBpcyBmaW5lIGV2
ZW4gZm9yIHRoZSAyLjE0IGJyYW5jaC4KCkkganVzdCBkaWQgYSBxdWljayBjaGVjayBieSByZW1v
dmluZyBhbGwgdGhlIGVmaV8qIG1vZHVsZXMgZnJvbSB0aGUKY29uZmlnIGFuZCB0aGUgdGVybWlu
YWwgZmFsbHMgYmFjayB0byB0ZXh0IG1lbnUgZ3JhY2VmdWxseS4gU28gaXQgc2VlbXMKdG8gbWUg
dGhpcyBpcyBub3QgdG9vIG11Y2ggaGFzc2xlIGZvciB1c2VyczogZXZlbiBpZiB0aGUgZWZpIHZp
ZGVvCmRyaXZlcnMgbWlzc2luZywgdGhlIHN5c3RlbSBzdGlsbCBib290cyBhbmQgdGhleSBjYW4g
YWRkIHRoZSBtb2R1bGVzCmJhY2sgdG8gdGhlIGNvbmZpZyBsYXRlci4KClNvIEknbSBub3QgYWdh
aW5zdCB0aGUgaWRlYSwgYnV0IEknZCBsaWtlIHRvIGhlYXIgbW9yZSBmcm9tIERhbmllbCBpZgpo
ZSdzIE9LIHdpdGggdGhpcy4gOikKClRoYW5rcywKTWljaGFlbAoKPiAKPiB0YWtlIGNhcmUsCj4g
ICBHZXJkCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
