Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3026BC27C53
	for <grub-devel@archiver.kernel.org>; Fri,  7 Jun 2024 05:58:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFSc5-0005ky-3X; Fri, 07 Jun 2024 01:58:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFSc1-0005jE-5h
 for grub-devel@gnu.org; Fri, 07 Jun 2024 01:58:05 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFSbx-0003BG-5a
 for grub-devel@gnu.org; Fri, 07 Jun 2024 01:58:04 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2eae2d4da7bso1876521fa.0
 for <grub-devel@gnu.org>; Thu, 06 Jun 2024 22:58:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1717739878; x=1718344678; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=a/rTAPjG3cNFMFRz2Lu6LakfnA3JPczxgIOH5RWtVac=;
 b=QDLR0WwOsLWE/aOvM8H03MpzDPR3XIQFprOr/ISmLlEwZtkspsJAOduVIw9B1jZTcn
 jxMQjDWM8zGGArPoLoRlhLF99fgng2REtXFRCCZ/Qim00Eanu9IFvSJ9juJUvobZ3Li3
 01CJMwjBAT7MqKTQUmO+qkTI8KEOO5ZrNhcX3JtwbhpSLtTvDq14GezQp3VeJaywl8mZ
 FwIpkUiqfY/ELRxm0JDyW9NyFK0TqQRBfHPLG7dEA2gKlfS3/J47O57lWbOaU4pHfdjz
 JAarLKmmr3eGEbC4US5wy23JxDTzbATA0r362emvctVVAuwBFZ3rrK773adXZ0uJG2b3
 TQiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717739878; x=1718344678;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=a/rTAPjG3cNFMFRz2Lu6LakfnA3JPczxgIOH5RWtVac=;
 b=dx6eqGgHAChyM470ZKYX+8XNJ/TMYJ8YwzD9c08WeBQ3O4ybqbcpUBK1YH3lIBD6+C
 6Uzv4eXtSPc3faDigXcCoYxHs4uG8jz5mSvHi+Xt8t0q2JXH+s4t0BkpkDvzo0ITTn2R
 3u3vgTQBBhRJ/2g5muXgLlOoKfJzFiryJQ1W/M1QdxHJryCNWhn544WwabWa5FHaf665
 eRBg3HDokOSVeGv4DSh9yvyEn3i7ZsaIFl84zGMo+FVXCjOKqVHjZL0EKtWkdHEzy6EZ
 vyyVvFrkkgNwFsPnljDMmOkkf1vmMe4wC850az2TxiVRNG7ijGn8P8CqvWfkMUjy0zMM
 EZIA==
X-Gm-Message-State: AOJu0YzBhamqDc6uyR4H9/RQLBxvLZP+y2J51UjztT9yEyG8s7UQtGjd
 mO4iaqUGaTJCUIupkJYgT3pj2doTeRGDDJ95fpsMvVdub8H8Y2Bdmb3sDPc1ZFg=
X-Google-Smtp-Source: AGHT+IE1V39yYJ8+Tql+IBbzCu8DPN+U/kFiLmLeC3uoeOXFMFFklcDUYjL1CNxuXleU6bANvJIR+Q==
X-Received: by 2002:a2e:8548:0:b0:2e2:9416:a63f with SMTP id
 38308e7fff4ca-2eadce9c344mr12487941fa.53.1717739878440; 
 Thu, 06 Jun 2024 22:57:58 -0700 (PDT)
Received: from GaryLaptop ([2402:7500:487:29c0:1163:611b:e61f:dfcc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f6bd7e063csm25398085ad.190.2024.06.06.22.57.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Jun 2024 22:57:57 -0700 (PDT)
Date: Fri, 7 Jun 2024 13:57:48 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v16 02/20] libtasn1: import libtasn1-4.19.0
Message-ID: <20240607055748.ux3faidrcb6khzu7@GaryLaptop>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-3-glin@suse.com>
 <ZmB+jtl/VLGhDGlB@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZmB+jtl/VLGhDGlB@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMDUsIDIwMjQgYXQgMDU6MDQ6NDZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgTWF5IDE1LCAyMDI0IGF0IDAxOjA2OjU0UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPgo+ID4g
SW1wb3J0IGEgdmVyeSB0cmltbWVkLWRvd24gc2V0IG9mIGxpYnRhc24xIGZpbGVzOgo+IAo+IEkg
aG9wZSB5b3UgbWVyZ2UgdGhlIGxhdGVzdCBvbmUuLi4KPiAKWWVzLCBJIHVwZGF0ZWQgRGFuaWVs
J3MgcGF0Y2ggdG8gaW5jbHVkZSB0aGUgbGF0ZXN0IGxpYnRhc24xLCBpLmUuCjQuMTkuMC4KCj4g
PiBwdXNoZCAvdG1wCj4gCj4gSSB3b3VsZCBjcmVhdGUgdG1wIGRpciBpbiB0aGUgR1JVQiBzb3Vy
Y2UgY29kZSBhbmQgZXh0cmFjdCBsaWJ0YXNuMQo+IHRoZXJlLiBUaGVuIEkgd291bGQgcmVtb3Zl
IHRoZSB0bXAgZGlyLgo+IApHb3QgaXQuCgo+ID4gd2dldCBodHRwczovL2Z0cC5nbnUub3JnL2du
dS9saWJ0YXNuMS9saWJ0YXNuMS00LjE5LjAudGFyLmd6Cj4gPiB0YXIgLXhmIGxpYnRhc24xLTQu
MTkuMC50YXIuZ3oKPiAKPiBUaGUgIi0iIGlzIG5vdCBuZWVkZWQuIFBsZWFzZSBkcm9wIGl0Lgo+
IApObyBwcm9ibGVtLgoKPiA+IHBvcGQKPiA+IHB1c2hkIGdydWItY29yZS9saWIKPiA+IHJtIC1y
ZiBsaWJ0YXNuMQo+ID4gbWtkaXIgbGlidGFzbjEKPiA+IGNwIC90bXAvbGlidGFzbjEtNC4xOS4w
L3tSRUFETUUubWQsQ09QWUlOR30gbGlidGFzbjEvCj4gPiBta2RpciBsaWJ0YXNuMS9saWIKPiA+
IGNwIC90bXAvbGlidGFzbjEtNC4xOS4wL2xpYi97Y29kaW5nLmMsZGVjb2RpbmcuYyxlbGVtZW50
LmMsZWxlbWVudC5oLGVycm9ycy5jLGdzdHIuYyxnc3RyLmgsaW50LmgscGFyc2VyX2F1eC5jLHBh
cnNlcl9hdXguaCxzdHJ1Y3R1cmUuYyxzdHJ1Y3R1cmUuaH0gbGlidGFzbjEvbGliCj4gPiBjcCAv
dG1wL2xpYnRhc24xLTQuMTkuMC9saWIvaW5jbHVkZXMvbGlidGFzbjEuaCAuLi8uLi9pbmNsdWRl
L2dydWIvCj4gPiBnaXQgYWRkIGxpYnRhc24xLyAuLi8uLi9pbmNsdWRlL2dydWIvbGlidGFzbjEu
aAo+IAo+IEkgYW0gbm90IE9LIHdpdGggYWRkaW5nIGxpYnRhc24xLmggdG8gdGhlIGluY2x1ZGUv
Z3J1Yi4gUGxlYXNlIGRvIG5vdCBkbwo+IHRoYXQuIEkgdGhpbmsgZ29vZCBleGFtcGxlIGhvdyBp
dCBzaG91bGQgYmUgZG9uZSBpcyBpbiBtaW5pTFpPIGxpYi4KPiAKT2ssIEknbGwgbW92ZSBsaWJ0
YXNuMS5oIHRvIHRoZSBsaWJ0YXNuMSBkaXJlY3RvcnkgYW5kIHVwZGF0ZSBvdGhlcgphZmZlY3Rl
ZCBwYXRjaGVzLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
