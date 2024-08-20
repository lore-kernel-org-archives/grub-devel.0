Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DB23C3DA4A
	for <grub-devel@archiver.kernel.org>; Tue, 20 Aug 2024 07:13:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sgJ35-0000mA-Vy; Tue, 20 Aug 2024 03:13:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ33-0000lf-4i
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:12:57 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ31-0000sq-42
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:12:56 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-371aa511609so1797447f8f.1
 for <grub-devel@gnu.org>; Tue, 20 Aug 2024 00:12:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1724137973; x=1724742773; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=h89AXBJnvATNDjuLeoSa0RrZ96BsEBGnZsGqsY9tulc=;
 b=WrTQrN25mZHUZJdj386utRu9gUOaxuVmoXtzYkgE8X70C6c1OsVv7un33V9gAeiF8R
 xdcD74oxhuJwB1HnJu1EJjWqtXplvty6mIykJMhvlTRUN5YRfab8w9MOCHkqjEjhRLfz
 H5P4lUbFz4XiaaJpBr/s7G5xC/m1f0BSKV4xopFSLDGaXv2lUAczZXpwe1xsLPcOhuCT
 i2k4szRKqYiE12UvDazwJKKmm4jPf/W04/2cR8GtvPFNqdg7d+Q1oAsbN6INZ4qAc88g
 Z8CliLcsizWRgUafob66OhI5CcN51Bdu+KEAP/y7qGhRDDTcCgO7AHlUw4dHGWo9ZA/p
 Ocnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1724137973; x=1724742773;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=h89AXBJnvATNDjuLeoSa0RrZ96BsEBGnZsGqsY9tulc=;
 b=klEmCIlkpePUzEc882vsG2gdfTsKcRY68wlL1o2fOtlD51rh+gDI2x21odMw6o3OYf
 gFEcEjTT508xKUcCecJrDQv1U9AAbSeJYSS3uBR0xhD4fUMM10FUEMmq9nyaAtpZtvZk
 1seWf99ZIdtTQpd5C+YrNZcfkEB6KXkcH/Atr1jAhMdTEMTQiBlmwZ70laiSD6smGVXw
 nntGXQ6xHW3+M/f9j9DE/yJsj2Hbsnh7VJSSIE8/QLFmCfCRedVHsgl0D7zHolnWc/zW
 qKK7qykxUSuTepBICCv8Gg4MGDeAWMcN5AB08JWhRbhyNwF/BNZijIMbTVzDV69VNjgG
 WEmw==
X-Gm-Message-State: AOJu0YzvUAAfKIG755wzYUlXY8qLDweKKI1cB/Z2cPX4JMmFGswqAq4u
 MPITh3aGd7vKp3g+OlztqyAiMBAwKzyIsJamSf8grtsb84sj01e3DP1JzUiDcq4=
X-Google-Smtp-Source: AGHT+IFVWyu3bIKdgvSqhl6M36/xaDuCpwuJn4y4rygwSw202COLC1rjA2hR+zdVyXQa9at53bp8PA==
X-Received: by 2002:a5d:525a:0:b0:371:7c68:32e6 with SMTP id
 ffacd0b85a97d-37194314f6cmr7983691f8f.4.1724137972259; 
 Tue, 20 Aug 2024 00:12:52 -0700 (PDT)
Received: from GaryLaptop (111-240-152-199.dynamic-ip.hinet.net.
 [111.240.152.199]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7127af3d945sm7590378b3a.189.2024.08.20.00.12.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Aug 2024 00:12:51 -0700 (PDT)
Date: Tue, 20 Aug 2024 15:12:47 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 05/25] libtasn1: adjust the header paths in libtasn1.h
Message-ID: <20240820071247.zvoimu45bwulmchq@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-6-glin@suse.com>
 <20240814154135.eqtrkozd3xqesjgk@tomti.i.net-space.pl>
 <20240815062418.hh2yhe4crvn7rzez@GaryLaptop>
 <20240816104318.mb4meo7zseqvuejb@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240816104318.mb4meo7zseqvuejb@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMTYsIDIwMjQgYXQgMTI6NDM6MThQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgQXVnIDE1LCAyMDI0IGF0IDAyOjI0OjE4UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gT24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDE6MzVQTSArMDIwMCwgRGFu
aWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBPbiBGcmksIEp1biAyOCwgMjAyNCBhdCAwNDoxODo0OFBN
ICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gPiBVc2UgdGhlIGdy
dWIgaGVhZGVycyBpbnN0ZWFkIG9mIHRoZSBzdGFuZGFyZCBQT1NJWCBoZWFkZXJzLgo+ID4gPgo+
ID4gPiBBZ2Fpbiwgd2h5Pwo+ID4gPgo+ID4gImxpYnRhc24xLmgiIGlzIHRvIGJlIGluY2x1ZGVk
IGJ5IHVzZXJzLCBub3Qgb25seSB0aGUgbGlicmFyeS4gSWYgdGhlCj4gPiBQT1NJWCBoZWFkZXJz
IGFyZSB1c2VkIGhlcmUsIHRoZW4gdGhlIHVzZXJzIGhhdmUgdG8gYWRkIENQUEZMQUdTX1BPU0lY
Cj4gPiBiZWZvcmUgdXNpbmcgdGhlIGxpYnJhcnksIGFuZCBJIGZlZWwgaXQncyBub3QgbmVjZXNz
YXJ5Lgo+IAo+IE9LLCBwbGVhc2UgYWRkIHRoaXMgZXhwbGFuYXRpb24gdG8gdGhlIGNvbW1pdCBt
ZXNzYWdlLgo+IApTdXJlLiBXaWxsIHVwZGF0ZSB0aGUgZGVjcmlwdGlvbiBpbiB0aGUgbmV4dCB2
ZXJzaW9uLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
