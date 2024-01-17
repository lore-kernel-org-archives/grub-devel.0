Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22F89C47DA2
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 03:03:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPwD6-0002ia-CW; Tue, 16 Jan 2024 22:03:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwD5-0002i7-4G
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:03:23 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwD3-0005b3-Hc
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:03:22 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2cc9fa5e8e1so121645991fa.3
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 19:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705460599; x=1706065399; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4n31uFe1xeQ8RzANwileZEdFTi/aGvtUp8nM9jkLOyE=;
 b=Xqo06bbC4pYxdIqZ1Ubaz3hHaLtF73nHG4B7XMX76qwgQUsOJK5Ay9YrmWYqtUfBE+
 z6+B+eGxclqGgGHuqw1gGiIb2DBMGc5GgxTTz5y7qnqUSV0smFb0Aa8xOzY1oBWArqkC
 XDMdq52On3YJ/HiXTEhr+rJmMGKoyzeh9h9ymPI8sIviReUgXZPQfHkQQ1FamZNUpNKP
 abHBTarmWcfvUj8qxVKTg/VcdG/2kFmdRI4nrkDVoxVx6TIfvoCbsfXhruK1pJZeFeeO
 S4VM3tFsvHSSbApWcEHihTclfrJdeqyqSmRXIJ5k5pNLv+hpiuIuxPv/0/rIhyd9h8iq
 0EJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705460599; x=1706065399;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4n31uFe1xeQ8RzANwileZEdFTi/aGvtUp8nM9jkLOyE=;
 b=ffL/Sn6CjISHHVozKy0xJsAKvzq+BaSSptFENHj6EhQ3y/IIbWEsWsr6cY6ydMQaA/
 ToVPwU2kIyc8V0lIru/FQWm6+M12tV2iQohIkQiWCSba8OR+9utYqllm6pXaEn4/gv7s
 JVrSiTZ+nWIT5A9RgeKenEeUZJ341Tftkd/aBjExv9VlQKc03HMZAqyH+HmFGRm6tbYm
 +uBHG70oiqi7npEDGO9zIwgqCKbR5nZlAvT1KJGuh57nbejLUnfi8s+WeIKKh8ORnSj6
 gn1+roauRb1O671gfdoGK9RF9awDDV0g76KNSdCXm5L8VJgBDKIK6XaLF9FfzDxZyFYO
 rlfQ==
X-Gm-Message-State: AOJu0YxSEvVCF6FXFF9NT2N1UuNLrhfnChlAH1Wqo/6dNbJY0yCclaeX
 r5SjdgaNYV1yyb2AbaLk19t7SsYGJ199mAt9CkzBtCze9byd5Q==
X-Google-Smtp-Source: AGHT+IGB5ctDOlM8/tKesOgXV4T3hbJz/epF/1XxX2oAfYp29osY5t2JOGK32nUTpS/msm5/LzhKSlAPTGSJ6p5nZ7Y=
X-Received: by 2002:a2e:80cb:0:b0:2cc:7b7b:8804 with SMTP id
 r11-20020a2e80cb000000b002cc7b7b8804mr3545011ljg.96.1705460598567; Tue, 16
 Jan 2024 19:03:18 -0800 (PST)
MIME-Version: 1.0
References: <CALzkbDDTz5JayD+OE3gNznQchdckN6QFVrtHWaXaLGanVi4aoA@mail.gmail.com>
 <uqh4v75xigej3lfmsxobwhm4h5w5plorn2dlfj3tsj64nndjnx@qhai74tizvap>
In-Reply-To: <uqh4v75xigej3lfmsxobwhm4h5w5plorn2dlfj3tsj64nndjnx@qhai74tizvap>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 06:03:07 +0300
Message-ID: <CAEaD8JOM-YVgkWAsovYyvzyyPo4fGq1zQzKXpBdwYLU0DRZAFQ@mail.gmail.com>
Subject: Re: grub shell: unkown commands alwasy exit with zero code
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTE6MzTigK9BTSBNaWNoYWVsIENoYW5nIHZpYSBHcnVi
LWRldmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gT24gRnJpLCBKYW4gMTIsIDIw
MjQgYXQgMDU6NTg6MDJQTSArMDEwMCwgSXR4YWthIHNlcnJhbm8gd3JvdGU6Cj4gPiBIZXkgYWxs
LAo+ID4KPiA+IEkgb3BlbmVkIGEgYnVnIGJlY2F1c2UgdGhpcyBiZWhhdmlvdXIgZG9lc250IHNl
ZW0gY29ycmVjdCB0byBtZToKPiA+Cj4gPiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/
NjUxNTQKPiA+Cj4gPgo+ID4gRXhhbXBsZToKPiA+Cj4gPiBncnViPiBoZWxsbwo+ID4gZXJyb3I6
IC4uLy4uL2dydWItY29yZS9zY3JpcHQvZnVuY3Rpb24uYzoxMTk6Y2FuJ3QgZmluZCBjb21tYW5k
IGBoZWxsbycuCj4gPiBncnViPiBlY2hvICQ/Cj4gPiAwCj4gPgo+ID4KPiA+IEtpbmQgb2Ygd2Vp
cmQgYmVjYXVzZSBvbiB0aGUgY29kZSBpdCBzZWVtcyBsaWtlIGl0cyByZXR1cm5pbmcgYQo+ID4g
R1JVQl9FUlJfVU5LTk9XTl9DT01NQU5EIHdoaWNoIHNob3VsZCBub3QgYmUgemVyby4gSSBoYWQg
YSBxdWljayBsb29rIGFuZAo+ID4gbWF5YmUgaXRzIGJlY3Vhc2Ugb24gbGluZSAxMDE4IG9mIGdy
dWItY29yZS9zY3JpcHQvZXhlY3V0ZS5jIHdlIHByaW50IHRoZQo+ID4gZXJyb3IgYnV0IGFsd2F5
cyByZXR1cm4gMAo+ID4gaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0
L3RyZWUvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMjbjEwMTgKPiA+Cj4gPiBJcyB0aGlzIGV4
cGVjdGVkIGJlaGF2aW91ciBvciBpcyBpdCBhIG1pc3Rha2UgYW5kIHdlIHNob3VsZCBub3Qgb25s
eSBwcmludAo+ID4gdGhlIGVycm9yIGJ1dCByZXR1cm4gdGhlIGFjdHVhbCBlcnJvcj8KPgo+IFRo
ZSBiZWhhdmlvciBpcyBleHBlY3RlZDoKPgo+IGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcv
Y2dpdC9ncnViLmdpdC9jb21taXQvP2lkPWJjMDI4ZjJmODYuCj4KJD8gaXMgc2V0IGJlZm9yZSBj
bGVhcmluZyBlcnJvciBzbyBpdCBzaG91bGQgYmUgc2V0IHRvIHVua25vd24KY29tbWFuZC4gU28g
bG9va3MgbGlrZSB0aGVyZSBpcyBtb3JlIHRvIGl0LgoKPiBHaXZlbiB0aGUgbGltaXRlZCBjb250
ZXh0LCBpdCByZW1haW5zIHVuY2xlYXIgaWYgdGhlIHJhdGlvbmFsZSBiZWhpbmQKPiB0aGlzIGNo
YW5nZSBjYW4gYmUgZWFzaWx5IHJldHJhY2VkIHRvZGF5Lgo+Cj4gTXkgdGFrZSBpcyB0aGF0IHRo
aXMgbW9kaWZpY2F0aW9uIG1heSBoYXZlIGJlZW4gaW1wbGVtZW50ZWQgdG8gc3VwcG9ydAo+IHRo
ZSBjb250aW51ZWQgZnVuY3Rpb25hbGl0eSBvZiBvbGRlciBgZ3J1Yi5jZmdgIGZpbGVzLCBldmVu
IGFmdGVyCj4gY2VydGFpbiBjb21tYW5kcyBoYXZlIGJlZW4gcmVtb3ZlZC4gVGhpcyBlbnN1cmVz
IGNvbXBhdGliaWxpdHkgd2l0aCB0aGUKPiBsYXRlc3QgdmVyc2lvbiBvZiBHUlVCLiBBbHRlcm5h
dGl2ZWx5LCBpdCBzZWVtcyByZWFzb25hYmxlIHRvIGhhbHQKPiBleGVjdXRpb24gd2hlbiBlbmNv
dW50ZXJpbmcgYSBtaXNzaW5nIGNvbW1hbmQsIGNvbnNpZGVyaW5nIHRoZSBwb3RlbnRpYWwKPiBj
b25zZXF1ZW5jZSBvZiBzdWNoIHNpdHVhdGlvbnMuCldlIGNhbiBoYXZlIGFuIGVxdWl2YWxlbnQg
b2YgInNob3B0IC1lIiBmb3IgdGhvc2UgY2FzZXMuIEN1cnJlbnQKZGVmYXVsdCBtYXRjaGVzIGRl
ZmF1bHQgc2ggdXNlLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
