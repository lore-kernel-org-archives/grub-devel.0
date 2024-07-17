Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF52CC3DA49
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jul 2024 03:24:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sTvGp-0007ak-R2; Tue, 16 Jul 2024 23:23:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTvGo-0007aN-CI
 for grub-devel@gnu.org; Tue, 16 Jul 2024 23:23:58 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTvGm-0004BE-B2
 for grub-devel@gnu.org; Tue, 16 Jul 2024 23:23:58 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-42797289c8bso46900685e9.0
 for <grub-devel@gnu.org>; Tue, 16 Jul 2024 20:23:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1721186632; x=1721791432; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=sJIb9XVC0/ik09gBFa2yMsU3iPoOgRQ5wYLHijyUErE=;
 b=GKZsamaTz5SfJaPdqjjgOF9/1BYek14s4z9m94QKbACVi6TgaH1JhRiCcV5pWtztCp
 ud1fweuLe9qicvAk7zp6bHSwgpTUt7az666qZyf7uQ+RKyyNRxSbop4kSE8rZeKQJkxp
 bH1VlNeBnCzPWDQzxFLmxonxTgNLdvg5NJ2al4NVTHwkdbPutpw9LMMYQ9RTLEmZzO1/
 OexmG3Q9QRY3KnJeIV4dytDutPMH8oELIw8lEQx9e3z1wY3zktOuqnl0s+Ld7K+0tBIW
 9srwWF00qhnBwYcn+cDR1kG86S8lZVGzD9HRLnspWFtCJyYNn9KgAQ2oG25scROVuUQA
 3nrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721186632; x=1721791432;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sJIb9XVC0/ik09gBFa2yMsU3iPoOgRQ5wYLHijyUErE=;
 b=mtxMig4pYT2qBgRPor2WaDwN0V90Qi3JQf0W+AkqV3Fj11wiTCkljMwbVJb0SMtvXQ
 GTXVnt1abURYBZgNCJcaGHM4vDj/msw+USvSmGJYtZ4r8JAPU4bUrovi4Hj1oog3C50z
 eMQ3aGabFKPkfePG9MMG6maaTBj5SEZHYmQ5d/MYpQjfMKfVyw/HF9G/8GEEvHmy5C5G
 e4Iiwkxh/y0JoKp3+716sINuYmF9k3moYrPtpI/JPf9d63hj/rlSCiq+r3b7A5kSNMRF
 g0eyXkRhqQ1bUe0ko/RziZyhQfc4wwUZK29NlBGYjGwiJ7kKfAssXqXZNHNBOGnj4oQW
 4BnA==
X-Gm-Message-State: AOJu0Yy08SZwIpqx5D/JMtqDxlbDwzXRSxK44MzDxZBTQJs13HR5nKG/
 IWGJnJKJtH9QN0npTS2QTWpodV19lUtQ7jchAL7wl8Or7VQbeTODyhR80m8b0nlkqNlfbKB5rjr
 v
X-Google-Smtp-Source: AGHT+IGgmHW1CylMPidH4DBiOQwRzivx8QeffjtXNKteatorD3YIY2NXNT20nVh2Ex2WHMFhron4Bw==
X-Received: by 2002:adf:ed05:0:b0:367:997b:21ed with SMTP id
 ffacd0b85a97d-368316fbf70mr183310f8f.42.1721186632156; 
 Tue, 16 Jul 2024 20:23:52 -0700 (PDT)
Received: from localhost (36-229-168-76.dynamic-ip.hinet.net. [36.229.168.76])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2cb38361fa4sm1755692a91.1.2024.07.16.20.23.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jul 2024 20:23:51 -0700 (PDT)
Date: Wed, 17 Jul 2024 11:23:47 +0800
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: Re: EFI El Torito image on ISO9660 (was: [PATCH] bli: Fix crash in
 get_part_uuid)
Message-ID: <s5qqytm7bkizlyxgjze3osepcvdfxngqxlueyxe4rppbmxgrcf@e4fjhm5gn46r>
References: <20240716065500.17142-1-mchang@suse.com>
 <f343b726-c30f-4199-80d6-9b43a3fd3257@plouf.fr.eu.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f343b726-c30f-4199-80d6-9b43a3fd3257@plouf.fr.eu.org>
Received-SPF: permerror client-ip=2a00:1450:4864:20::332;
 envelope-from=mchang@suse.com; helo=mail-wm1-x332.google.com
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
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgMTYsIDIwMjQgYXQgMTA6NDc6NTdBTSBHTVQsIFBhc2NhbCBIYW1ib3VyZyB3
cm90ZToKPiBPbiAxNi8wNy8yMDI0IGF0IDA4OjU1LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRl
dmVsIHdyb3RlOgo+ID4gCj4gPiA0LiBXaGVuIGJvb3RpbmcgZnJvbSBhbiBJU08sIHRoZSBFU1Ag
aXMgdHJlYXRlZCBhcyBhbiBFbCBUb3JpdG8gaW1hZ2UgaW4KPiA+ICAgICB0aGUgYm9vdCBjYXRh
bG9nLiBJdCBpcyB0aGVyZWZvcmUgcHJlc2VudGVkIGJ5IGZpcm13YXJlIGFuZAo+ID4gICAgIGlu
dGVycHJldGVkIGJ5IGdydWIgYXMgYSBkaXNrIChjZDApLgo+IAo+IEluIG15IGxpbWl0ZWQgZXhw
ZXJpZW5jZSwgKGNkMCkgaXMgdGhlIHdob2xlIENEL0RWRC9CRCBhbmQgR1JVQiBkb2VzIG5vdAo+
IHNob3cgdGhlIEVGSSBFbCBUb3JpdG8gaW1hZ2UgYXMgc3VjaC4KPiAKPiBUZXN0ZWQgd2l0aCBk
ZWJpYW4tMTIuNi4wLWFtZDY0LW5ldGluc3QuaXNvIG9uIFFFTVUrT1ZNRiBhbmQgcmVhbCBoYXJk
d2FyZToKPiAKPiBncnViPiBlY2hvICRjbWRwYXRoCj4gKGNkMCkvRUZJL0JPT1QKPiAKPiBncnVi
PiBscwo+IChwcm9jKSAobWVtZGlzaykgKGNkMCkgKGNkMCxhcHBsZTIpIChjZDAsYXBwbGUxKSAo
Y2QwLG1zZG9zMikKPiAKPiBncnViPiBscyAoY2QwKQo+IERldmljZSBjZDA6IEZpbGVzeXN0ZW0g
dHlwZSBpc285NjYwIC0gTGFiZWwgJ0RlYmlhbiAxMi42LjAgYW1kNjQgbicgLi4uCj4gCj4gZ3J1
Yj4gbHMgKGNkMCkvCj4gL2Jvb3QgL2NzcyAvZGViaWFuIC9kaXN0cyAvZG9jIC9FRkkgLi4uCj4g
Cj4gVGhlIC9FRkkgZGlyZWN0b3J5IGluIHRoZSBJU085NjYwIGZpbGVzeXN0ZW0gY29udGFpbnMg
YSBjb3B5IG9mIHRoZSBFRkkgRWwKPiBUb3JpdG8gaW1hZ2UgY29udGVudHMgc28gdGhhdCBHUlVC
IGNhbiBmaW5kIGl0cyBjb25maWcgZmlsZQo+IChjZDApL0VGSS9kZWJpYW4vZ3J1Yi5jZmcuCgpU
aGFuayB5b3UgZm9yIHBvaW50aW5nIHRoaXMgb3V0LiBZb3UncmUgcmlnaHQsIChjZDApIGlzIGFj
dHVhbGx5IHRoZQp3aG9sZSBjZHJvbSBpbWFnZSBtb3VudGVkIGJ5IHRoZSBpc285NjYwIGZpbGVz
eXN0ZW0gaW4gZ3J1Yiwgbm90IHRoZQp2ZmF0IEVGSSBpbWFnZS4gSSdsbCBmaXggdGhlIGNvbW1p
dCBtZXNzYWdlIGluIHRoZSBuZXh0IHJldmlzaW9uLgoKPiAKPiBUaGUgQXBwbGUgYW5kIE1TRE9T
IHBhcnRpdGlvbnMgYXJlIGNhdXNlZCBieSB0aGUgaHlicmlkIHN0cnVjdHVyZSBvZiB0aGUKPiBE
ZWJpYW4gaW5zdGFsbGF0aW9uIGltYWdlLiBQYXJ0aXRpb24gKGNkMCxhcHBsZTIpIG1hdGNoZXMg
dGhlIHBvc2l0aW9uIG9mCj4gdGhlIEVGSSBFbCBUb3JpdG8gaW1hZ2UgYnV0IHdvdWxkIG5vdCBl
eGlzdCBvbiBhICJwdXJlIiBJU085NjYwIGltYWdlLgoKSXQgc2VlbXMgdGhhdCBzYXlpbmcgIldo
ZW4gYm9vdGluZyBmcm9tIGFuIElTTy4uLiIgaXMgYW1iaWd1b3VzIGJlY2F1c2UKaXQgYWxzbyBp
bmNsdWRlcyBib290aW5nIGh5YnJpZCBkaXNrIElTTyBpbWFnZXMuIEluIHRoaXMgY29udGV4dCwg
YmxpCndvdWxkbid0IGNyYXNoIHNpbmNlICRjbWRwYXRoLCB0aGUgc291cmNlIG9mIHRoZSBib290
IGxvY2F0aW9uLCBwb2ludHMKdG8gYSBwYXJ0aXRpb24gZGV2aWNlLiBUbyBiZSBtb3JlIHByZWNp
c2UsIEknbGwgcmVwaHJhc2UgaXQgdG8gIldoZW4KYm9vdGluZyBmcm9tIGEgY2Ryb20uLi4iLgoK
VGhhbmtzLApNaWNoYWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
