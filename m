Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05753C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 14:59:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprDg-0002Y8-Vk; Thu, 28 Mar 2024 10:59:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprDf-0002Xa-1p
 for grub-devel@gnu.org; Thu, 28 Mar 2024 10:59:07 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprDd-0007n4-AP
 for grub-devel@gnu.org; Thu, 28 Mar 2024 10:59:06 -0400
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-1e0d8403257so9450755ad.1
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 07:59:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711637944; x=1712242744; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=V/IW0LQiZfxjf4sT101EkPYTcYm9obKSnyKLDKEZzO8=;
 b=sauZcpDE9mPmEwWOWQfIYt5k9F+iM//fbl2ET+uKJ/2jb74kAn5ZhNtc6V0IBNCpWI
 xJWNsCczM9If5o+++w8LELzAs4kaEWS9LbRrHNuFyenpFXRaUgN3QjKuH+jH19eDv4Jl
 IsJSL5QajDzwwD9Oqyna8vz9rbL43HUk4ZR+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711637944; x=1712242744;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=V/IW0LQiZfxjf4sT101EkPYTcYm9obKSnyKLDKEZzO8=;
 b=r/P4a8sLQxJGyNb4Eh6c+sjMOShL4dAaCU9CVOMPhcdONOoliyVbenl/5WJwcpZXIg
 sz6gDGrxQOPBoxoSt24nhSR8SGNNJ5RchINSTQAW/UV6TKVACI0mtPHc+Jp5CVOces+L
 At/X+M+ppoYFRj05WXARABwbK+XccpgXBLuX8USn+44+yEtDTTFmMW4qJDa4IcTZzfO5
 ancZkR57CclA9OOXsPKOXYiUvgrUJqaQwvApvjifN4VLCyZjnfngvQmSSpwp3n2XRPuf
 19Zoj5w2LSW0Q3nqaWyW7nhzKH9RqEaXkdOOvmGkSFzT09lTySJnm6aNaX65xlfXJXEC
 1Geg==
X-Gm-Message-State: AOJu0YyB/X64dpta2XLgPxZpr3yokuqy9xjxcaCFUqUpvyikW1iCmfPI
 to66beIiw8x93DGNPURqQgdz4+ObnMpt+sZlRufOah5x4Qqk+FETesQ+JZEyxlSqsx5dc3sldIO
 QeFs46ckGJFx8ZOfsTsv+tFUlKGA8ak94Oj5K
X-Google-Smtp-Source: AGHT+IEJ6ndaNUOER4Bv0HLkvnP9DfaVgnvpn4S/wsFTnXs9e52eCFILA+X3h5WHn8RvvsD2k2PHJiP/FrnsiyhtFqM=
X-Received: by 2002:a17:902:d48d:b0:1e0:e2a4:1b1b with SMTP id
 c13-20020a170902d48d00b001e0e2a41b1bmr3561877plg.0.1711637943773; Thu, 28 Mar
 2024 07:59:03 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-4-ross.lagerwall@citrix.com>
 <CAEaD8JPr_Mxi5pKUV+Ybpx+H8c7G=j+D4g3FQcc8n9yiydk19Q@mail.gmail.com>
In-Reply-To: <CAEaD8JPr_Mxi5pKUV+Ybpx+H8c7G=j+D4g3FQcc8n9yiydk19Q@mail.gmail.com>
Date: Thu, 28 Mar 2024 14:58:52 +0000
Message-ID: <CAG7k0Eq9ggCziG5A1psosZPuY4SoYoSUuUx7peg4CAt_B+3UPw@mail.gmail.com>
Subject: Re: [PATCH 3/7] multiboot2: Add support for the load type header tag
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 xen-devel <xen-devel@lists.xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMTUsIDIwMjQgYXQgNzozMeKAr0FNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBOb3QgYSBmdWxsIHJldmlldy4g
SnVzdCBvbmUgYmxvY2tpbmcgcHJvYmxlbQo+Cj4+Cj4+Cj4+ICAgICAgfQo+PiArICBjYXNlIE1V
TFRJQk9PVF9MT0FEX1RZUEVfUEU6Cj4+ICsgICAgICBncnViX2ZhdGFsICgiVW5zdXBwb3J0ZWQg
bG9hZCB0eXBlOiAldVxuIiwgbWxkLmxvYWRfdHlwZSk7Cj4+ICsgIGRlZmF1bHQ6Cj4+ICsgICAg
Lyogc2hvdWxkIGJlIGltcG9zc2libGUgKi8KPj4gKyAgICBncnViX2ZhdGFsICgiVW5rbm93biBs
b2FkIHR5cGU6ICV1XG4iLCBtbGQubG9hZF90eXBlKTsKPgo+IERvbid0IHVzZSBncnViX2ZhdGFs
IGZvciB0aGlzLiBncnViX2ZhdGFsIGlzIG9ubHkgd2hlbiBjb250aW51ZSB0byBleGVjdXRlIGdy
dWIgaXMgdW53aXNlLiBIZXJlIHlvdSBqdXN0IGhhdmUgYW4gdW5zdXBwb3J0ZWQgZmlsZS4gVGhp
cyBpcyBkZWZpbml0ZWx5IGEgR1JVQl9FUlJfQkFEX09TCj4KCk5vdGVkLi4uIEknbGwgZml4IHRo
YXQuCgpUaGFua3MsClJvc3MKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
