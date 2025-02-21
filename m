Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3266C021AA
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 09:20:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlPBx-00007E-5K; Fri, 21 Feb 2025 04:19:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlPBv-00006n-4P
 for grub-devel@gnu.org; Fri, 21 Feb 2025 04:19:27 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlPBt-00060t-49
 for grub-devel@gnu.org; Fri, 21 Feb 2025 04:19:26 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-38f2b7ce2f3so1367104f8f.0
 for <grub-devel@gnu.org>; Fri, 21 Feb 2025 01:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1740129562; x=1740734362; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Lq8iP5bji07LWMqOslvCO9bP6bokyBLKPg1StmU+kWk=;
 b=KZLo1n9szeFR8ZD9LG4o/aaNt0SplQwbZuVlIlY3dBeiA7w/sG2+f344S48hwp1fdP
 Pnr6z0dDWhn1n7caI7Pk3m7ds1e/7fqORsiWMpNN05qL3l3IKdMhiu/f4d69qFLP38jd
 BHLivjqzDslJLr0J+b6G4LTChqew/giGU9SHuHvMnzWhT2TzUANDkebljeQQeLgsoHen
 2WgYI26IrfPnWqWKTvjYluQaOix5CDVCKseOWYaWdDM6dpv+iZNwevQb/35PzGXBMCz7
 70JL+yo/eGOkCE2u4udARnba2BRAJ/4fPyrKYs7sEi+cIHibpjN8xqNoofZNRUWkmSAM
 3b7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740129562; x=1740734362;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Lq8iP5bji07LWMqOslvCO9bP6bokyBLKPg1StmU+kWk=;
 b=j4hE/oxePI0iAAtAU6nLFKRWwljSVNwuzNym+6OMox1HPvyr6tlPqPLmS5iLih93YX
 GYRZwZBBHpIIBQVvQe6hbdfaBqhAJAWCoUHWXnpPmwBIyr1dSPzrUnfUt0027PVm36dB
 f26p7jBft8fzBzZ+w2PpuLhfABu+i7UfKsAeE2V79iM2kKZgmd6hOZ1dL13xXbdL2vr2
 r+HEL0Cz5TPdF/srQBUYwEepLNaOUXRILP/SIfTDhXfw6jSuVLgfR54V6Ou+Jud1y3wC
 D1UQ9KGNqR6j0W4DqwUI8hrm7ZEhbZX80BmpMKaG6g9nxTC6QRM0tONq4PcSADM30bZa
 2/pw==
X-Gm-Message-State: AOJu0YxJGtT9pjPGXsNg45Gs9CdKx97SOE1i0r1Cles1P11t6e+1JZ5b
 Z7+Zt2rLsqWJsYADqiD4wmq+JskbxY7qSwHd8ZIv1H2MLI8XtwCrBknWoI35N306vVwKIiHkGg0
 o
X-Gm-Gg: ASbGncuQawvye/dFVntNnzajmbRayF9oSoI0wj44nA7KQ6OnrFM1e5OT1/xngkdkxme
 eCHOna8U7ToT9KYMFmuxlutRHrbqP1Yf9NkXshFU9U59saEr3iuMdIKJiSzLBvt26GxpNtzV5lB
 CiRIgmYa8sgqStosJ/YxnEmhfso13W9lEshTSCmKd7DmgesGEe8GWlOrKSTfoTmdRfjNRsMzpmS
 eFlB802OhawVeeDn0lgrcdMPmgK1vQ+D5WAH4y6ynl7/IA4sKMGKXhEx3JlyZz4OrbcvdQ1u8XD
 C9+7kCkFmaRQYEha3AhQSJcF5DINDRoZ1RyTSsUoQ2ZHsPiFbtVISpJwk4WUQY8oglvadf5d/8A
 O/qACOsd+sCl7I29tiQ==
X-Google-Smtp-Source: AGHT+IFmrtGZJO//310NeYCNjZdsiYaFtr0c8BIAbEchnHuVGlx0HD8nSTriVXN5LmMHhCNeW3hBgw==
X-Received: by 2002:a5d:6c6d:0:b0:38f:4cdc:5d2a with SMTP id
 ffacd0b85a97d-38f70783feamr1443433f8f.4.1740129562348; 
 Fri, 21 Feb 2025 01:19:22 -0800 (PST)
Received: from localhost
 (2001-b011-300c-18bf-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:18bf:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-220d5590770sm132472055ad.231.2025.02.21.01.19.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Feb 2025 01:19:21 -0800 (PST)
Date: Fri, 21 Feb 2025 17:19:19 +0800
To: Christian Hesse <list@eworm.de>
Subject: Re: Arch Linux latest git snapshot has too many issues to be a new
 release base
Message-ID: <gk7xs5wkx4u2sn4kxw2aea73yqg3zikacbocw6gvsybuuujduy@rw6zbhojd62a>
Mail-Followup-To: Christian Hesse <list@eworm.de>, 
 Michael Chang via Grub-devel <grub-devel@gnu.org>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
References: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
 <72rffodssuonk4nktl2msx6tl5n6u6aiklh2byudbe4x7d65fg@g37h4ti4bwuz>
 <20250221100111.3554ca2a@leda.eworm.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250221100111.3554ca2a@leda.eworm.net>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42f.google.com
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
Cc: Michael Chang <mchang@suse.com>,
 Michael Chang via Grub-devel <grub-devel@gnu.org>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBGZWIgMjEsIDIwMjUgYXQgMTA6MDE6MTFBTSArMDEwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IE1pY2hhZWwgQ2hhbmcgdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9y
Zz4gb24gRnJpLCAyMDI1LzAyLzIxIDE1OjU1Ogo+ID4gT24gVGh1LCBGZWIgMjAsIDIwMjUgYXQg
MTI6Mjc6MTJQTSArMDEwMCwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwKPiA+IHdy
b3RlOgo+ID4gPiBJdCBmYWlsZWQgZm9yIG15IGNvLW1haW50YWluZXIgaW4gMiBjYXNlczoKPiA+
ID4gCj4gPiA+IC0gbG9vcGJhY2sgZGV2aWNlIHNlZW1zIHRvIGJlIGJyb2tlbiAgCj4gPiAKPiA+
IElzIHRoZSBsb29wYmFjayBmaWxlIHBsYWNlZCBvbiBhbiBleHQyLzMvNCBmaWxlIHN5c3RlbT8K
PiAKPiBJdCBpcy4uLgo+IAo+ID4gSWYgc28sIGl0IG1pZ2h0Cj4gPiBiZSBhZmZlY3RlZCBieSAn
N2UyZjc1MGYwYSBmcy9leHQyOiBGaXggb3V0LW9mLWJvdW5kcyByZWFkIGZvciBpbmxpbmUKPiA+
IGV4dGVudHMnLiBQbGVhc2UgdGVzdCBpZiB0aGlzIG5ldyBwYXRjaCBoZWxwcy4KPiA+IAo+ID4g
aHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDIvbXNn
MDAxMTUuaHRtbAo+IAo+IC4uLiBhbmQgdGhhdCBwYXRjaCBmaXhlcyB0aGUgbG9vcGJhY2sgZnVu
Y3Rpb25hbGl0eSBmb3IgbWUuCj4gCj4gSnVzdCBmb3IgcmVmZXJlbmNlLi4uIFdpdGhvdXQgdGhh
dCBwYXRjaCB0aGUgZmlsZXMgd2VyZSByZWFkIHdpdGggdGhlaXIKPiBjb3JyZWN0IHNpemUsIGJ1
dCBjb250YWluZWQganVzdCBudWxsIGJ5dGVzOgo+IAo+IGdydWI+IGxvb3BiYWNrIGxvb3AgYXJj
aGxpbnV4Lmlzbwo+IGdydWI+IGNhdCAobG9vcCkvYXJjaC92ZXJzaW9uCj4gPDA+PDA+PDA+PDA+
PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+PDA+Cj4gZ3J1Yj4KClllcy4gVGhp
cyBoYXBwZW5zIGJlY2F1c2UgdGhlIGxvb3BiYWNrIGZpbGUgaXMgZnJhZ21lbnRlZCBhbmQgaXRz
IGV4dGVudAptYXBwaW5nIGNhbm5vdCBiZSBmdWxseSBzdG9yZWQgaW4gdGhlIGlub2RlJ3MgaW5s
aW5lIGFyZWEuIENvbnNlcXVlbnRseSwKdGhlIGZpbGVzeXN0ZW0gcHJvbW90ZXMgdGhlIGV4dGVu
dCB0cmVlIHRvIHVzZSBhbiBleHRlcm5hbCBibG9jay4gVGhlCnByZXZpb3VzIHBhdGNoIG1pc3Rh
a2VubHkgcHJvY2Vzc2VkIGV4dGVybmFsIGV4dGVudHMgdXNpbmcgdGhlIGlubGluZQpsYXlvdXQg
YXNzdW1wdGlvbnMsIHdoaWNoIGxlZCB0byByZWFkaW5nIHRvbyBmZXcgZW50cmllcyBmcm9tIHRo
ZQpleHRlcm5hbCBibG9jay4KCj4gCj4gU28gb25lIGZpeGVkLCB0aGFua3MhCgpUaGFua3MgZm9y
IHlvdXIgdGVzdGluZy4gCgpNaWNoYWVsCgo+IC0tIAo+IG1haW4oYSl7Y2hhcipjPS8qICAgIFNj
aG9lbmUgR3J1ZXNzZSAgICAgICAgICAgICAgICAgICAgICAgICAqLyJCP0lKajtNRUgiCj4gIkNY
OjsiLGI7Zm9yKGEvKiAgICBCZXN0IHJlZ2FyZHMgICAgICAgICAgICAgbXkgYWRkcmVzczogICAg
Ki89MDtiPWNbYSsrXTspCj4gcHV0Y2hhcihiLTEvKC8qICAgIENocmlzICAgICAgICAgICAgY2Mg
LW94IC14YyAtICYmIC4veCAgICAqL2IvNDIqMi0zKSo0Mik7fQoKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
