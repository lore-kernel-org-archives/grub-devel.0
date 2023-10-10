Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2AA8CD8CA9
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 16:26:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqFYr-0008VF-7A; Tue, 10 Oct 2023 12:26:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qqFYp-0008Uf-Ed
 for grub-devel@gnu.org; Tue, 10 Oct 2023 12:26:19 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qqFYn-0008B5-Dd
 for grub-devel@gnu.org; Tue, 10 Oct 2023 12:26:19 -0400
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id CD7CF3FA58
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 16:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1696955173;
 bh=inQYeIavs5g7cPiu4s/5AcPFrgGgIAblly1CNfrKpeU=;
 h=Date:From:To:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=UWOxNOkK2jeAKN9C9pqhJHw0ZMchQZrdCPx5dLFROapiJN/72M+Y6YZ2vqeb2RMnq
 Q/P+E5mmf7WxzFJB0EUzCmful8ly+by7xiMj9+Tc3YCeyaAQyPG9zbGS32+rDz4hGR
 nSOFyMtjBim3k4m1v/5JcQHNQqKJmxYoHa/4F44uDnmhaWEttP/TcU5qlqP15JsPJ0
 cMKbUcCi3q+onW9+rS09SXS/Wj2hVjUqIPDvD39WDQpnRb0/Ds6XZMaATG/wGKY7U5
 dGayFQR4yj5GsG9RHxQhaav61F21bj+c/yCVPSPY1WftLA/JEClImAjkXofYpywHUd
 dWvASPPivWahQ==
Received: by mail-ed1-f72.google.com with SMTP id
 4fb4d7f45d1cf-533ddb3cb28so4746578a12.0
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 09:26:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696955173; x=1697559973;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=inQYeIavs5g7cPiu4s/5AcPFrgGgIAblly1CNfrKpeU=;
 b=KKE0igQKroIn/dIftdC2g62YJSvcDlyLtkPkO52q60++l12+7u9Kur9J7Q7mWIP7J5
 t4qgtxhsPTQ0mfVwFqdTj4JEP1SI1KP64PNXE0sdjcgBAjcZhOBTi5K0ytz9MY6rf6Nu
 iR7MdUmgh5n4nkunPAGML4bhqjfdZJqlWo3af7nHshmluae4XGk8L8LofzNat5DDsr6B
 IrVmLZj6j6hwaKIJZFayHCONJ2ASZZSHG6oRKEojdq05Ke5fuRCtKzC9kq66qvXtcVK4
 +xNBuO2dlavIhfwj7ry7rWl8qM3KgkiNOGcV+xBhHms91D6vdgaX1V7M6FoZjSDhy8Pq
 NY6Q==
X-Gm-Message-State: AOJu0YygoKubVmCT0zaiyoA5MIZHIG8l0Qyu8z38aaKsHKNvjHhobZjD
 RvLLMNiGtV/BKIC7Ix1r0WROmHS87+nCPCBzlSiVreiJSc86Vxh0/Jq271tj/z5K/Y3S6XS2htc
 6Jw/Zig7M1WRTtezbRfSDQYJwFOBhsXgOF76GcMU=
X-Received: by 2002:aa7:d899:0:b0:530:92f9:57fc with SMTP id
 u25-20020aa7d899000000b0053092f957fcmr16039399edq.28.1696955173247; 
 Tue, 10 Oct 2023 09:26:13 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEHm1hGwmFlsTzfckZpfb4iFOHXQVA0pkhMSYQOy+sQHj3JyauAEn22Z7FQ8rzg6bmyik0z9w==
X-Received: by 2002:aa7:d899:0:b0:530:92f9:57fc with SMTP id
 u25-20020aa7d899000000b0053092f957fcmr16039373edq.28.1696955172985; 
 Tue, 10 Oct 2023 09:26:12 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 dm9-20020a05640222c900b0053db1ca293asm220645edb.19.2023.10.10.09.26.12
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 09:26:12 -0700 (PDT)
Date: Tue, 10 Oct 2023 18:26:11 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] efi: Set shim_lock_enabled even if validation is disabled
Message-ID: <20231010162611.76u5o5lyueagkoyu@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20230719131600.95029-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230719131600.95029-1-julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gV2VkLCBKdWwgMTksIDIwMjMgYXQgMDM6MTY6MDBQTSArMDIwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBJZiB2YWxpZGF0aW9uIGhhcyBiZWVuIGRpc2FibGVkIHZpYSBNb2tTYlN0
YXRlLCBzZWN1cmUgYm9vdCBvbiB0aGUKPiBmaXJtd2FyZSBpcyBzdGlsbCBlbmFibGVkLCBhbmQg
dGhlIGtlcm5lbCBmYWlscyB0byBib290Lgo+IAo+IFRoaXMgaXMgYSBiaXQgaGFja3ksIGJlY2F1
c2Ugc2hpbV9sb2NrIGlzIG5vdCAqZnVsbHkqIGVuYWJsZWQsIGJ1dAo+IGl0IHRyaWdnZXJzIHRo
ZSByaWdodCBjb2RlIHBhdGhzLgo+IAo+IFVsdGltYXRlbHksIGFsbCB0aGlzIHdpbGwgYmUgcmVz
b2x2ZWQgYnkgc2hpbSBnYWluaW5nIGl0J3Mgb3duIGltYWdlCj4gbG9hZGluZyBhbmQgc3RhcnRp
bmcgcHJvdG9jb2wsIHNvIHRoaXMgaXMgbW9yZSBhIHRlbXBvcmFyeSB3b3JrYXJvdW5kLgo+IAo+
IEZpeGVzOiA2NDI1YzEyY2QgKGVmaTogRmFsbGJhY2sgdG8gbGVnYWN5IG1vZGUgaWYgc2hpbSBp
cyBsb2FkZWQgb24geDg2IGFyY2hzKQoKUGluZywgdGhpcyBpcyBraW5kIG9mIGEgYmxvY2tlciBm
b3IgMi4xMgoKLS0gCmRlYmlhbiBkZXZlbG9wZXIgLSBkZWIubGkvamFrIHwgamFrLWxpbnV4Lm9y
ZyAtIGZyZWUgc29mdHdhcmUgZGV2CnVidW50dSBjb3JlIGRldmVsb3BlciAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGkgc3BlYWsgZGUsIGVuCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
