Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 154B9D1D88B
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 17:09:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0l2T-0000vq-Pc; Tue, 15 Oct 2024 13:08:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t0l2S-0000vg-Rv
 for grub-devel@gnu.org; Tue, 15 Oct 2024 13:08:53 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t0l2R-00030I-Cx
 for grub-devel@gnu.org; Tue, 15 Oct 2024 13:08:52 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-539fb49c64aso3186779e87.0
 for <grub-devel@gnu.org>; Tue, 15 Oct 2024 10:08:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729012129; x=1729616929; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IS8x/Aub78JJsn0O5fBcDB8fPlwsXjpOXD3BNRaOWmQ=;
 b=kDDp93EPTEXyiQ39s41n6ROYNNMhE89towOtayoKUnym4LbTqZ1LMfXx/v5FvLGa5Q
 UxWcL7f6U7j4Epca5Zkjk/HzaM/j/2fDSf6iK04E403u6AQbxfLAZvVWZoLKct1rdHZO
 ZB2tFfdxT6PBDFrDoGyeoYVbGO4oXeYeGqmCTPZH4qs3jUJz20PWXCiCFbZ0jzVMv/kW
 v/tCVU2U34JrztQpZec/1b3iLOhPG6Np3Lmsozj2phwqp5CGB/JhEyArZYxDpEhmHdIP
 Vxm88G1Xr9W6zJNUz4YsPw+hElC7NL+l2EsBLX2a/7c9C4+3bIrh+vL90lEGX7Rscfpa
 fGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729012129; x=1729616929;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IS8x/Aub78JJsn0O5fBcDB8fPlwsXjpOXD3BNRaOWmQ=;
 b=IiBMcMF5YutZS8YyJ8433iy/KlR8/WlCq+/rj93NYVd5I0MFIPw9WI2Q5x2azn/mDk
 kXNukgF+xIdVIuAVpagSA/YLuAkin7JPhieqme8lM+vCBaD4rUMg5CLNsMdB0Pd2f1tI
 LlZ06mr3W6mq9UA4cvzDHDWbllUcAN4W5hW0K3dYUeow5rFOHU8eiB6hAdQwCs+OdymT
 sHexb61OJW6R/0ccNcRaAz/OyZqixDxvdqRryhxjdamOpuBhWCO1WdT+O5MpQq50rHCE
 MaVeOfdzJRpdyiqbVmicF4F9d+Fdoe+xYflu22lJYmeYv7D4zJO7dKXjCWkLi28yPaoK
 xDig==
X-Gm-Message-State: AOJu0YzX96qtza5BFd6/Gr3hWkw2dijPO08YjPEtpIdhGyEFQ4tzxLGS
 5uKhDYHV1A9Y5m6vkRjMdxpCpkCpnTRANQ57t40YfV/A0yDujwpDiky03mERNOA0GQTgg4agWIO
 0hAzY8LWC5V1XjPoRJ1oiUsUsAs/6T6Vie0o=
X-Google-Smtp-Source: AGHT+IGHrjVmQoolQxii2Y8t/kuVbya5yGfCjqaMXrqXhINjdaFKh/llCWu2ja7M5KAcL8yhurKzfC22RZXliL7REDY=
X-Received: by 2002:a05:6512:3da2:b0:535:6925:7a82 with SMTP id
 2adb3069b0e04-539e571c9c3mr7828512e87.41.1729012128502; Tue, 15 Oct 2024
 10:08:48 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-17-lsandova@redhat.com>
 <CAEaD8JNku64P3enovSC8+MMtzyH93K992kv5vgBB5=wHLUiO_A@mail.gmail.com>
 <cn7a4eor2vlzfdiczuuvnpf2hrtjfrjkdhd73aymjudzuoc2qb@re3ks7zlf5bx>
In-Reply-To: <cn7a4eor2vlzfdiczuuvnpf2hrtjfrjkdhd73aymjudzuoc2qb@re3ks7zlf5bx>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 15 Oct 2024 13:08:11 -0400
Message-ID: <CAEg-Je9GfW+q_B8S4NuAJ76ktNqDicBTe5S7+n-f_ACAFKE=hQ@mail.gmail.com>
Subject: Re: [PATCH v1 33/37] btrfs: grub2-btrfs-06-subvol-mount
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=ngompa13@gmail.com; helo=mail-lf1-x135.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgOCwgMjAyNCBhdCAyOjU54oCvQU0gTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1k
ZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IE9uIE1vbiwgT2N0IDA3LCAyMDI0
IGF0IDA5OjQwOjQwUE0gR01ULCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90ZToK
PiA+IFdoYXQgZG8geW91IHRyeSB0byBhY2hpZXZlIHdpdGggdGhpcyB0aGF0IGNhbid0IGJlIGFj
aGlldmVkIHdpdGggdXNpbmcgZnVsbAo+ID4gcGF0aD8gV2Ugc2hvdWxkIGF2b2lkIHVzaW5nIGhp
ZGRlbiBzdGF0ZSBmb3IgZGlyZWN0b3J5IHBhcnNpbmcuIFNvbGFyaXMKPiA+IEdSVUIgbGVnYWN5
IHVzZWQgaXQgZm9yIFpGUyBhbmQgaXQgd2FzIGEgbWVzcy4KPgo+IElmIGEgcGF0aCBpcyByZWxh
dGl2ZSB0byB0aGUgZGVmYXVsdCBzdWJ2b2x1bWUsIGl0IGNhbm5vdCBhY2Nlc3MgZmlsZXMKPiBv
dXRzaWRlIG9mIHRoZSBkZWZhdWx0IHN1YnZvbHVtZSB0cmVlLiBUaGlzIHBhdGNoIGVuYWJsZXMg
YWNjZXNzIHRvCj4gZmlsZXMgaW4gb3RoZXIgc3Vidm9sdW1lcyBieSBtb3VudGluZyB0aGVtIHRv
IGEgc3BlY2lmaWMgZGlyZWN0b3J5Cj4KClRoaXMgaXMgaW5jcmVkaWJseSB1c2VmdWwgZnVuY3Rp
b25hbGl0eSwgZXNwZWNpYWxseSBpZiB5b3UgaGF2ZSBhCm5vbi1oaWVyYXJjaGljYWwgc3Vidm9s
dW1lIHNldHVwIChzb21ldGltZXMgY2FsbGVkIGEgZmxhdCBzZXR1cCkgbGlrZQpGZWRvcmEgYW5k
IGEgZmV3IG90aGVyIGRpc3RyaWJ1dGlvbnMgZG8uIElmIHlvdSB3YW50IHNuYXBzaG90cyB0bwpl
eGlzdCBvdXRzaWRlIG9mIHRoZSByb290IHN1YnZvbHVtZSBvciBkZWZhdWx0IHN1YnZvbHVtZSwg
dGhlbiB0aGlzCnBhdGNoIGlzIG5lZWRlZCBvciB5b3UgY2Fubm90IGFjY2VzcyB0aGVtIHByb3Bl
cmx5IGZvciBib290IHRvCnNuYXBzaG90LgoKCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk
77yBLyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
