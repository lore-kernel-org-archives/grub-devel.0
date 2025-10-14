Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D680CCCD183
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 02:29:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Umj-0001UA-Sw; Mon, 13 Oct 2025 22:29:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8Umg-0001U0-An
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:29:07 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8Umc-0006PY-2t
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:29:05 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3ee12a63af1so2811238f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 19:29:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760408940; x=1761013740; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=U9Au7eQDPFh8sb8KVvumipHbLWP+KMmMQmBIvdXbkP8=;
 b=PkyEO1RvxIvvS0hyUH3JKbgXtjnuWpw+GpDJYS6jeqWY4XNuZX9G6BYEDERPIpBGPc
 pcHVcJ+0Rel76YWKS5PvE0Ea7RoJ6W2yHjmf5P1gc6rbWOJQ8lItlUwoH+nyDplQcqpY
 X5StQyi29UJ5rblDkQe9FiBiT2INEmCR8eeDOtjlduGllr2NIWfedBHqfvr5gyS2sgt8
 DCFNsFDvoIBVGSuS12rwR9Q+ilyDpRNILGXUIyq/TzyplkHuRCzhGhGvVx/PN3yPAkiR
 bDA3hYH33nw/5TX3PpsUIe/3CjkgUoPF5zYiRiuqWXe9/mx+GFKcMRubBueipQFkIGvP
 CgEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760408940; x=1761013740;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=U9Au7eQDPFh8sb8KVvumipHbLWP+KMmMQmBIvdXbkP8=;
 b=pKpADAXOvHfezD/0104Rd+5cP+ok1vaZaNwbUVZShNGtaLLqhT6A/uZgCc+9vWyacb
 PYxj2uK/Dj6yncRtv/CNiDC1wIIE5qZcNCagdrupm2neeT8K1uIGzTxNNnFFvSuwhigs
 pcFJq538h6QAgJMSBhbcVRCUzkmwOXmgt7t0FUUuyTi1/grJn0Iy/oUkNSZOfy/Cvu5W
 SHUhmMJTCeMN8sY+bH1NxsWUDyiM7izvkkXirJjbtNkNEG1urftOl/eoYcRH4tMtenU+
 9SEnfTICk/cRhCHe0rQvdjvfs5ag29S2WS3aOtyKCXqdH0a/LFKjvTa90F3NISqq+V2f
 EduA==
X-Gm-Message-State: AOJu0YxhKXUPG56VrScC4AsJHq5FWAK28hhkWE2GrJG5070GJ2Q18eL/
 +qXEfKm09LfiwkjbE/izzb2fvFZquir0DtsBmeg/zpSgqzt0D98RJzLXYGGOmSmKD/1Cne7ui8l
 /AzYc
X-Gm-Gg: ASbGncvAMdrXNQp/HLdtjSsAOQevoG6GLQyMsd11yg8CTLFQWARF+YHjW/XFd2Nz33X
 8xQDQlcLNfrHR+53sY3g/hQ9WyOSA1XbWXXR2ayLOPIaDjxDfb22Ggx7m/6X1DIJcPKXZXCRMU3
 nMbRoa+hCyYlYKbwCbM0ZwWcHddkZrQ08FniIU8RLQDuBHmy+a9mrXAozTfot/A02XZqIsnMGcX
 Qqpgu1gWQP0HETrz9FvCcotcj5kQOfNM5N0tg4YDrjsVB0bIl0dA4JjDVvuZUXjw3yg4tsFjNMw
 KFOy7Yea91oPPC2Yfh3toiBOEHiTQ41x1P4vn+p5YMiDLMqYJCINDJ3tc/rfEBxfugHAZJSB5Fa
 hcZ+sq/4Bz1SzNDkIwHbJi9GFtxbVIZ8+VAwUEZeCOQ0jFHNV4D4hLtcqr66MhMFR29oIOTL5
X-Google-Smtp-Source: AGHT+IHTHbJg9Q/LPSEamq4KPQw1FZzFu0h5bnD9fIaDtLrjHLiJeXvS5U1Trg0QO3gPHMEd43PD0w==
X-Received: by 2002:a05:6000:2dc9:b0:425:8c14:1de0 with SMTP id
 ffacd0b85a97d-4266e8e6dcdmr15681824f8f.61.1760408940039; 
 Mon, 13 Oct 2025 19:29:00 -0700 (PDT)
Received: from GaryLaptop (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-b678ddbb87fsm10435648a12.7.2025.10.13.19.28.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 19:28:59 -0700 (PDT)
Date: Tue, 14 Oct 2025 10:28:55 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 03/13] libgcrypt/kdf: Implement
 blake2b_512.hash_buffers()
Message-ID: <3xj3egaisfblmqsp2cldkzjg3rvdatfzuwzniuicadx3o4dovl@2mrikovnaz6z>
References: <20250902071805.2584-1-glin@suse.com>
 <20250902071805.2584-4-glin@suse.com>
 <20251013140514.c32nqey33czdutkx@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013140514.c32nqey33czdutkx@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDQ6MDU6MTRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAzOjE3OjU1UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gQWRkIGFyZ29uMl9ibGFrZTJiXzUxMl9oYXNoX2J1
ZmZlcnMoKSBhcyB0aGUgcmVwbGFjZW1lbnQgb2YKPiA+IF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtl
MmJfNTEyLmhhc2hfYnVmZmVycygpLgo+IAo+IFdoeT8KPiAKJ3N0cnVjdCBnY3J5X21kX3NwZWMn
IGluIEdSVUIgc2tpcHMgJ2hhc2hfYnVmZmVycygpJyAodG8gYXZvaWQgc29tZQpjb21waWxhdGlv
biBpc3N1ZXMgSSBndWVzcykuIEhvd2V2ZXIsIHRoZSBBcmdvbjIgaW1wbGVtZW50YXRpb24gcmVx
dWlyZXMKJ2hhc2hfYnVmZmVycygpJyBmb3IgQmxha2UyYiA1MTIuIEluc3RlYWQgb2YgZW5hYmxp
bmcgJ2hhc2hfYnVmZmVycygpJwpmb3IgYWxsIGRpZ2VzdCBhbGdvcml0aG1zIGRlZmluZWQgaW4g
Y3J5cHRvLmgsIEkgZGVjaWRlIHRvIGltcGxlbWVudCB0aGUKZnVuY3Rpb24gaW4ga2RmLmMuICdh
cmdvbjJfYmxha2UyYl81MTJfaGFzaF9idWZmZXJzKCknIGlzIGJhc2VkIG9uCidfZ2NyeV9ibGFr
ZTIjI2JzIyNfIyNkYml0cyMjX2hhc2hfYnVmZmVycycgaW4gYmxha2UyLmMuCgo+IEFuZCBzdWJq
ZWN0IG9mIHRoZSBwYXRjaCBuYW1lcyBkaWZmZXJlbnQgZnVuY3Rpb24gdGhhbiBvbmUgaXMgY3Jl
YXRlZCBoZXJlLi4uCj4gCidfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJiXzUxMi5oYXNoX2J1ZmZl
cnMoKScgaXMgYSBiaXQgdG9vIGxvbmcgZm9yIHRoZQp0aXRsZSwgc28gSSBzaG9ydGVuZWQgdGhl
IG5hbWUuCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
