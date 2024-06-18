Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CDFE5C27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 06:47:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJScV-0005J8-DA; Tue, 18 Jun 2024 02:47:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJScT-0005Fs-0B
 for grub-devel@gnu.org; Tue, 18 Jun 2024 02:47:05 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJScP-0000ER-Md
 for grub-devel@gnu.org; Tue, 18 Jun 2024 02:47:04 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2ebd421a931so48185881fa.1
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 23:46:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718693213; x=1719298013; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=u/fOOu5MZcOpT/kKEvvED6ZHrDW52Gkb72ar6dAU0gI=;
 b=GQgFEn7tnKayW2ZpKPphyWpoRBmYCfamDcay+uxRBJZX7/0VUWvlNhV2VD5de0bHkn
 hbKzDxMnbqckTRqDZS1us8e7WA9Oerj36xtEKEE1w/lTTdk6U0kjoZ7G14UACsO3O0ZJ
 NZj7A4vFPBhBi6cROfNlKULLFeKROZo/HUAkRICvrgo8Q8XD8zv/egG6irvQLXKmCXib
 teUIiGPtPHGU94tMRVdIg2soCb5TgNc93EiUwUkXV3iWuPyyVtRhM7k57WMzCU0MUFV/
 UACRi4SSAvVRDaHLt3R+fpaVEH+K7Caiej5aaXHc8MxFlX5990Hjtrut3vDRjI7QA2zx
 e9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718693213; x=1719298013;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u/fOOu5MZcOpT/kKEvvED6ZHrDW52Gkb72ar6dAU0gI=;
 b=Cgg7lf8rYbV83VbwpGpE3MJYAIU9fJm8b4JodqZv/me6XsfM24xQN3wwoouik806dd
 F4b/GYSPYNGzTkRIAntBdogigRwM78YvJUZN8EovBfO0EpOeYseZ85GHMC86LDiGzWDT
 znfxspUW/7X8i25vQFVevlhWIzO95KEonCL9YNvGFAjNm+AzGSs6MKsyMl5OffK24KPf
 dUpsESQUUr6jIY0Ih7WGQJA//OS7B4XnSlz7O+159n3g33sdt6B/x/d0unVGavum6GCW
 r5rQ9ch/iuPwVtahL0Kz2TYGL+hKEGLfHmHuuEFYbYyPYtKE8c7uuVKoJaomaVD4F6YP
 bAOg==
X-Gm-Message-State: AOJu0Yxo7cH57JhrTFKhxLNXT4BcVTW77iwfMH+iA5kyf77XX3+cyEnQ
 o3QWmcpmr3MY0qaJYrupXxRETUwsOHrdQRbEC6aAKN5Bf1kIM+753JVsVIJfdyw=
X-Google-Smtp-Source: AGHT+IGnBYSBq8C4ZAB4tAeQjW0QerrglLGx8Y1kLncOP76+1L5jyVa1b4zoBVkPDkja5TSNjJSP7g==
X-Received: by 2002:a2e:9847:0:b0:2ec:17e6:f9db with SMTP id
 38308e7fff4ca-2ec17e6fa72mr59267631fa.39.1718693212234; 
 Mon, 17 Jun 2024 23:46:52 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705cc96c8c5sm8325162b3a.58.2024.06.17.23.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 23:46:51 -0700 (PDT)
Date: Tue, 18 Jun 2024 14:46:46 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v17 04/20] libtasn1: changes for grub compatibility
Message-ID: <20240618064646.qeew5rm6jwcmx25g@GaryLaptop>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-5-glin@suse.com>
 <ZnBSTMHyviMHoRef@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZnBSTMHyviMHoRef@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDU6MTI6MTJQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDE0LCAyMDI0IGF0IDAyOjQ1OjM3UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gQmFzZWQgb24gdGhlIHBhdGNoIGZyb20gIkRhbmllbCBBeHRlbnMgPGRqYUBh
eHRlbnMubmV0PiIKPiA+Cj4gPiBEbyBhIGZldyB0aGluZ3MgdG8gbWFrZSBsaWJ0YXNuMSBjb21w
aWxlIGFzIHBhcnQgb2YgZ3J1YjoKPiA+Cj4gPiAgLSByZW1vdmUgX2FzbjFfc3RyY2F0IGFuZCBy
ZXBsYWNlIHN0cmNhdCB3aXRoIHRoZSBib3VuZC1jaGVja2VkCj4gPiAgICBfYXNuMV9zdHJfY2F0
IGV4Y2VwdCB0aGUgb25lIGluc2lkZSBfYXNuMV9zdHJfY2F0LiBUaGF0IHN0cmNhdCBpcwo+ID4g
ICAgcmVwbGFjZWQgd2l0aCBzdHJjcHkuCj4gPgo+ID4gIC0gYWRqdXN0IGhlYWRlciBwYXRocyBp
biBsaWJ0YXNuMS5oCj4gPgo+ID4gIC0gcmVwbGFjZSBhIDY0IGJpdCBkaXZpc2lvbiB3aXRoIGEg
Y2FsbCB0byBncnViX2Rpdm1vZDY0LCBwcmV2ZW50aW5nCj4gPiAgICBjcmVhdGlvbiBvZiBfX3Vk
aXZkaTMgY2FsbHMgb24gMzIgYml0IHBsYXRmb3Jtcy4KPiAKPiBUaGlzIHBhdGNoIHNob3VsZCBi
ZSBzcGxpdCBpbnRvIHRocmVlIHNlcGFyYXRlIHBhdGNoZXMuCj4gCj4gSSB0aGluayB0aGlzIGFu
ZCBvdGhlciBsaWJ0YXNuMSBmaXhlcyBzaG91bGQgaGF2ZQo+ICJTaWduZWQtb2ZmLWJ5OiBEYW5p
ZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4iIGhlcmUuCj4gCkknbGwgYWRkIHRoZSBTT0IgdG8g
dGhlIHBhdGNoZXMgZnJvbSBEYW5pZWwgQXh0ZW5zLgoKVGhhbmtzLAoKR2FyeSBMaW4KCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
