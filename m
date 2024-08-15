Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB6E9C52D7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 06:25:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seTuz-0006ck-00; Thu, 15 Aug 2024 02:25:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seTux-0006cO-Em
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:25:03 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seTuv-0002mr-MU
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:25:03 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2f15e48f35bso6332301fa.0
 for <grub-devel@gnu.org>; Wed, 14 Aug 2024 23:25:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1723703099; x=1724307899; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=bTtymVuhilp6DYPWi13qekwKBpWKYEAfTUFwnAJQgD8=;
 b=HoilAppWJXVCmoXATTw79TcyfOJXFyqRXNZfD0jqcKgqi3W+qH7RD/eZ0E6ponazsU
 iGUFwCC802G4M59ICwBOqitJlGadUQ/7u0xODr75T+IZ773xBI7Rk+cMuukfS3UWNKu/
 3jkX6z2ESExfyS3AITyKwdRSEbCVG2iYuDjTRWKLBFdWCOnTt6a1SUgh+1Kk/A5lAU2y
 xrHbqIupvjvNH9hazOWy7qYFlrupY/0Nj5J/Vr24jFMT/UwPTY+yG87G38DInDLaxebh
 jb9fHd+opjPa4gB1utqt3zjr4VYGnmZjwbrcbw+SS8UOLVYU1YuU9y+WEqL04zMjrJ7P
 nAFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723703099; x=1724307899;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bTtymVuhilp6DYPWi13qekwKBpWKYEAfTUFwnAJQgD8=;
 b=qfVgFH9N4LOZGVLLZCmTdkW8Q4lVZByEftQPzcodTaD/6orn/Ur4epiC2ocjw/vxcU
 AsBqrXyHR44ctmVBPUzxVQmFPHo3KjHvhJ5RLMs42Y/3WQ6CA+r8ftGsqkimtSWeRhQO
 OSwoLtfhTNFsXAkWxmWSM3eOrH7FoE5Z+dwfNQZ7G/JIX5fHJeO09ZRNZuJhdVf0hiv+
 M70XO32o3Kaie2QcrjAiKgPgKxKlB3+bfNMf5ITQ5R6KhQsabl39Sx4kipxoCeRzLJ/o
 yohiWJpzaH1sx9U6FOPI03f37oaepVKu7WYLs9smTyT5acXX0jtNGkSqfM6i0uvOzvAn
 glpQ==
X-Gm-Message-State: AOJu0YwV+FwUDvsMFgKm/lKpzG4ZP4ZrSzWZMrzpUa9+UhqKrfHJyw7e
 ddD9CGSsPBNH41ewF9SEimc8K4nRTC9cQBShLi7rZvh84cteOcq8GIjTiafor+8=
X-Google-Smtp-Source: AGHT+IEbtLZyGTbQPZKZRjSM75BqtZISWZYqobTNn1YuB2DMmx+yMeszGnnjgU6rj2vOwd863Y5O1A==
X-Received: by 2002:a2e:9b11:0:b0:2ef:3292:4bdf with SMTP id
 38308e7fff4ca-2f3aa1bdb0cmr29067421fa.17.1723703098534; 
 Wed, 14 Aug 2024 23:24:58 -0700 (PDT)
Received: from GaryLaptop (111-240-141-84.dynamic-ip.hinet.net.
 [111.240.141.84]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-201f031c456sm5193415ad.102.2024.08.14.23.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Aug 2024 23:24:57 -0700 (PDT)
Date: Thu, 15 Aug 2024 14:24:52 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 06/25] libtasn1: Use grub_divmod64() for division
Message-ID: <20240815062452.aa64h2nif4adafpt@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-7-glin@suse.com>
 <20240814154646.irshpt7jull45hr6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240814154646.irshpt7jull45hr6@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDY6NDZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE4OjQ5UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gUmVwbGFjZSBhIDY0IGJpdCBkaXZpc2lvbiB3aXRo
IGEgY2FsbCB0byBncnViX2Rpdm1vZDY0LCBwcmV2ZW50aW5nCj4gCj4gcy82NCBiaXQvNjQtYml0
Lwo+IHMvZ3J1Yl9kaXZtb2Q2NC9ncnViX2Rpdm1vZDY0KCkvCj4gCj4gPiBjcmVhdGlvbiBvZiBf
X3VkaXZkaTMgY2FsbHMgb24gMzIgYml0IHBsYXRmb3Jtcy4KPiAKPiBzL19fdWRpdmRpMy9fX3Vk
aXZkaTMoKS8KPiAKPiA+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMu
bmV0Pgo+ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gCj4gSWYg
eW91IGZpeCB0aGUgaXNzdWVzIG1lbnRpb25lZCBhYm92ZSAoYW5kIHNhbWUgYmVsb3cpIHlvdSBj
YW4gYWRkCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+Li4uCj4gClRoYW5rcy4gSSdsbCBmaXggdGhlbSBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKR2Fy
eSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
