Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9CEA0CEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 19:20:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL4mA-0003iO-DN; Mon, 17 Nov 2025 14:20:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL4m7-0003hz-2s
 for grub-devel@gnu.org; Mon, 17 Nov 2025 14:20:31 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL4m4-0004Ex-Vd
 for grub-devel@gnu.org; Mon, 17 Nov 2025 14:20:30 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b7291af7190so674135366b.3
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 11:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763407225;
 x=1764012025; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=l9q2+H+CeYH4JyzK9WX2AK+1DPhB+RS1/mCpym32ImM=;
 b=cR0fjsYbYpobFFw030MbiY/VSaRicnb9hzbMg9ZqqiZ4fo2Dk6m0beNUsrPzy7aCVZ
 ixGeJzMth0QaShfD3CykeSEFBazRAtHbyPIc9OxAmyHRLoe+CbC2BrBsmJ6C661JDcVh
 crX+gS1pml1VYsYvXCVePbsEEu9G0iUlTCMSeTZGq0OerT6i4r88byc5JSz311weeFi0
 rlOpxWfEcLFjbvORNCo0KJcnCiPxBi6xzzIJ01swqKsLWoCP6jvM3UasHzjDE3ho3y/2
 g8R3FPFso71c5ooel3mjHN5vRj154jyCEDpZGP+RhS3wQZx9GHi1XxaInLWkBOr7uAnt
 sB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763407225; x=1764012025;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=l9q2+H+CeYH4JyzK9WX2AK+1DPhB+RS1/mCpym32ImM=;
 b=kizkCYwmriWbY/uTm0+MmO7Zye8886B/DyLOQQqA3DbolSaln6BNhQPhAEanlXdgN3
 g5/1Kunu/y92Y/aVIu4RK4b/NQcONVSGhV+EAqzaw3Gi7DkJqTezjShuBCQr/ZtC2YGx
 eKr/dHK+0sspDjVdR4pn1Nu9GTSKXLmXhuJOAweYhCsi00yI1JLsfr4TLFNANLOkKsOc
 KZ4N1i/kUXxA4PIYJ2ihniyfIKQnngC/KueZPwFBK1gO64zDavC3ycwEJdPuQAteX2h/
 Vj3jK5l3L68jfq6n8WUYoWnB76HeLFpyZrgKFEc2/Yp8HiCt0b5/sSxdhKnAnSYeSuMR
 oahg==
X-Gm-Message-State: AOJu0Yy5/rrsTBAvvJpmDDzP+9rQzDQmclIw524HMmDFEYbdPL3rMD+3
 tq+7/BAaKX7WGXwNMhJ8zxTneAqjyoBj88Cta49nVMAgKRNubS8yXic9/Ga/z415aHw9nZyyRpS
 uPzY=
X-Gm-Gg: ASbGncvx4b8OCjq6+jJZxFT6JMRhr2HJCToNwAZ3dd7gdg4XEQWhTph3+egU24RP8g2
 8SpQX3FX2ErKd3A6hmFX8YO5or+0gseN1mjxS48dRUegMHwVqWqsf5j6qhT/CscTibayGvKmdX+
 9AbmSQLwpobhtyOoOPHsyUhCQtcyi2DI6tNbNXk7lXMh7wv/o0+kopYXB4BDlpAL2OIRfwlJVHU
 HM57zupkpp4lX6z4sb8TfJCSEWOLlkW8N18ELGiy8rvmX2sJp+A/gV1XjnYG+rAN7iQoG2BpyEj
 JhI1r9xexlqe8e/StTKhK7CM1ehYgpJrY2xtBMakXsfdRTFmZKPivOgMgDCyXsUxBIGKFzRpMoE
 RaR98/u3W0l1yYXIqBcE0mm1ShAg2wYRs42BPYi5eurkdaEUbfb+HiRfSQpvCs7JRgaayrNgECc
 YZ/XUyXYz15SthAv0hiMIgV5msh8+7AJ/IhPUNxD1x
X-Google-Smtp-Source: AGHT+IFneet89IeVeAOvjWtRDk6jtAMHlwckgvIud3KjZgu40QjE34BUqsPl2SirDkEgKQenF7XCLQ==
X-Received: by 2002:a17:907:720e:b0:b74:983b:4056 with SMTP id
 a640c23a62f3a-b74983b40d9mr97386266b.8.1763407224864; 
 Mon, 17 Nov 2025 11:20:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fad4635sm1151794366b.26.2025.11.17.11.20.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 11:20:24 -0800 (PST)
Date: Mon, 17 Nov 2025 13:20:10 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gitignore: Remove po/*.po and po/LINGUAS
Message-ID: <20251117132010.37477941@crass-HP-ZBook-15-G2>
In-Reply-To: <20251117173140.dihihy3m63rndl67@tomti.i.net-space.pl>
References: <20251111071553.286496-1-development@efficientek.com>
 <20251117173140.dihihy3m63rndl67@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gTW9uLCAxNyBOb3YgMjAyNSAxODozMTo0MCArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBUdWUsIE5vdiAxMSwgMjAyNSBhdCAwMToxNTo1M0FN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IHBvIGZpbGVzIHdpbGwgbm93IGJlIHRy
YWNrZWQuIFRoaXMgaGFzIHRoZSBmb2xsb3dpbmcgYmVuZWZpdHMgYXMgbGlzdGVkCj4gPiBieSBD
b2xpbiBXYXRzb246Cj4gPgo+ID4gICAqIEJ1aWxkIHByb2Nlc3NlcyB3b3VsZCBubyBsb25nZXIg
YmUgdnVsbmVyYWJsZSB0byBhbiBleHRlcm5hbCBzZXJ2ZXIKPiA+ICAgICBwb3RlbnRpYWxseSBn
b2luZyBkb3duIGZvciBhbiBleHRlbmRlZCBwZXJpb2Qgb2YgdGltZTsgdGhleSdkIGJlCj4gPiAg
ICAgc3R1Y2sgd2l0aCBvdXRkYXRlZCB0cmFuc2xhdGlvbnMgdW50aWwgdGhlIHNlcnZlciB3YXMg
Zml4ZWQgb3IgY2FtZQo+ID4gICAgIHVwIHdpdGggYSB3b3JrYXJvdW5kLCBidXQgdGhhdCdzIGJl
dHRlciB0aGFuIG5vdGhpbmcuCj4gPgo+ID4gICAqIEl0IHdvdWxkIGJlIGVhc2llciB0byBtYW5h
Z2UgYnJhbmNoZXMgb2Ygc3RhYmxlIHJlbGVhc2VzLCByYXRoZXIgdGhhbgo+ID4gICAgIGFzc3Vt
aW5nIHRoYXQgdHJhbnNsYXRpb25zIGRvd25sb2FkZWQgZm9yIG1hc3RlciB3aWxsIG1hdGNoIHRo
ZSBQT1QKPiA+ICAgICBmaWxlcyBmb3IgYSBzdGFibGUgcmVsZWFzZS4KPiA+Cj4gPiAgICogVGVz
dHMgd291bGQgYmUgYWJsZSB0byBwYXNzIGZyb20gYSBjbGVhbiBnaXQgY2hlY2tvdXQgd2l0aG91
dCByZWx5aW5nCj4gPiAgICAgb24gYW4gZXh0ZXJuYWwgc2VydmVyLCBpbXByb3ZpbmcgUUEgcmVs
aWFiaWxpdHkuCj4gPgo+ID4gICAqIEl0IHdvdWxkIGJlIGVhc2llciB0byBtYWtlIGFuZCB0ZXN0
IGJyYW5jaGVzIHdoaWxlIG9mZmxpbmUuCj4gPgo+ID4gICAqIFRoZSB0cmFuc2xhdGlvbnMgc2hp
cHBlZCB3aXRoIGEgcmVsZWFzZSB0YXJiYWxsIGNvdWxkIGJlIHRhZ2dlZCBpbgo+ID4gICAgIGdp
dCBzbyB0aGF0IGl0J3MgZWFzeSB0byBpbnZlc3RpZ2F0ZSBidWdzIGluIHRoZW0uCj4gPgo+ID4g
ICAqIERvd25zdHJlYW0gZGlzdHJpYnV0b3JzIHdvdWxkIGJlIGFibGUgdG8gdXNlIGdpdCBicmFu
Y2hlcyB3aXRob3V0Cj4gPiAgICAgaGF2aW5nIHRvIGZpbGwgaW4gYWRkaXRpb25hbCBmaWxlcy4K
PiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNp
ZW50ZWsuY29tPgo+IAo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgoKQW5kIGp1c3QgYXMgYSByZW1pbmRlciwgb25lIG9mIHRoZSBzdGVwcyBiZWZv
cmUgc2V0dGluZyBhIHJlbGVhc2UgdGFnCnNob3VsZCBiZSB0byBydW4gbGluZ3Vhcy5zaCBvciBi
b290c3RyYXAgKGlmIHRoZSBwYXRjaCB0byBtb3ZlIGxpbmd1YXMKaW50byBib290c3RyYXAgaGFz
IGJlZW4gbWVyZ2VkKSwgcGVyaGFwcyBhcyBpcyBhbHJlYWR5IGRvbmUgd2hlbiBkb2luZwp5b3Vy
IHRlc3RpbmcgYmVmb3JlIHRoZSByZWxlYXNlLiBBbmQgdGhlbiB0byBjb21taXQgdGhlIHVwZGF0
ZWQgcG8KZmlsZXMgYmVmb3JlIGNyZWF0aW5nIHRoZSByZWxlYXNlIHRhZyBhbmQgZGlzdHJpYnV0
aW9uIGJ1bmRsZXMuCgpHbGVubgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
