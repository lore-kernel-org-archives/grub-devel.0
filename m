Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 64958CEACDB
	for <grub-devel@archiver.kernel.org>; Tue,  1 Oct 2024 14:47:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sve9M-0002Z0-PB; Tue, 01 Oct 2024 10:46:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sve9L-0002Yn-T1
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:46:51 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sve9H-0004KC-Hs
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:46:51 -0400
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 715513F1C9
 for <grub-devel@gnu.org>; Tue,  1 Oct 2024 10:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1727776833;
 bh=r8Y5kuoUTlQWrLdJBVWvnxe3Dn6JtXGej8ozEPxKPXc=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=FpmzZ4xoJIW+6qXTRIEDYEsKL6gbsEA1UpGIF74kPvPXvE+ZIgoMMow1DNnptgI3t
 TQgnlm/KxflD/k0LSdYZyFPaKBgq9+LbONhPlg65vsP9B/fdYi7twlahWpXESP8m0x
 2WB445lmLG44oFKak2Yh3UjkFQ/aYED2PVXPUYx0C4DJXS+z9wNy/9L6E9TVpL7E+s
 SXyID5dBqQzh0J4F9jP75anU6f0jGzgaQhw6y39s2SyJo/IZjMVRqNvrZuiHMcg6H9
 fZO1Mjx1STnAt0T1Au69S/GsC9hU3Q4C/nLcSYAxRB4tfPY3V4WWplWmU6Sngr3BvG
 M95oLeXhFT2Rg==
Received: by mail-oo1-f69.google.com with SMTP id
 006d021491bc7-5e1c9c3628bso4176847eaf.3
 for <grub-devel@gnu.org>; Tue, 01 Oct 2024 03:00:33 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727776832; x=1728381632;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=r8Y5kuoUTlQWrLdJBVWvnxe3Dn6JtXGej8ozEPxKPXc=;
 b=h68yUghXWOizPNDQxVvePdhcxu+A/5sq8jcO+7zb0tPju2mnIGGkr41MEJ9GIsJj8n
 XLoSRddvaACk6m+FeUzkjYGa5oTc3PRibdSWQoQiHqdpAUUBcbs7o7azVmQfmwe5qpOd
 xLf2ncf4XNgozAkl8gqiDiBlvZ7uRaK+f3y5Xwxq3yZUhSVksFBhvZcmP5J7fEUay7Ay
 XVlfu8V1Xz2unmjb/VRZHvQCuZGroEDGQZYYouTQZ5uVEeApYUCPvel8AHwc+7E4T1Y1
 zzgASqroTHEIrqgUA7So0mcqqEoOPih3s5DmwxtFCSxt19BwVN0q3Pj8QWTKwAUKe1wM
 dUeA==
X-Gm-Message-State: AOJu0YzfKkVXTmwrYg2jJdp+d9D50n4LI0MbClAsE/ZtzP4OCYgtTtPO
 aA3FTdwNOExTcQ301BabAdkS5vFTdAIlGjUzcZmQ0TkIXIkAejOQyYF9uuPGsLiebKpaO68XuoM
 xa5nX222Hv7WjeQYRv3f+1vflYrkib2UzBuf/SyU6xJcGB2Zo1F+rlAD121ymSAPFk8n0D5B+7Y
 4agZenUW/fyyPXLUjQ953TJAbyI+IcMXps6cEaA7yL/bnN3ic=
X-Received: by 2002:a05:6820:829:b0:5e1:d741:6f04 with SMTP id
 006d021491bc7-5e7727a2584mr9640303eaf.3.1727776831650; 
 Tue, 01 Oct 2024 03:00:31 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEryaRn1t0/7ieKg6FjUkxkqBVqL7brkUg43zUucQwUmUEi8dYmLgm2LeQg21bc2SafhllWyGTZq7SWti1Ite8=
X-Received: by 2002:a05:6820:829:b0:5e1:d741:6f04 with SMTP id
 006d021491bc7-5e7727a2584mr9640278eaf.3.1727776831120; Tue, 01 Oct 2024
 03:00:31 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-15-lsandova@redhat.com>
 <CAEaD8JNKASL=jg9s9QpZb1YS3TMjafLFfZuxBUt4aw1duRpKDA@mail.gmail.com>
In-Reply-To: <CAEaD8JNKASL=jg9s9QpZb1YS3TMjafLFfZuxBUt4aw1duRpKDA@mail.gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Tue, 1 Oct 2024 11:00:20 +0100
Message-ID: <CAAfJHtrQ6hmE99cv2PiwQCgWj1dDXONra3xg5bYOxi0WBdhV3g@mail.gmail.com>
Subject: Re: [PATCH 14/20] 10_linux.in 20_linux_xen.in: Don't say "GNU/Linux"
 in generated menus.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SSB0aGluayB3ZSBjYW4gYXJndWUgd2hldGhlciAnTGludXgnIG9yICdHTlUvTGludXgnIGlzIHRo
ZSB2YWxpZCBuYW1lCmZvciB0aGlzIGNhdGVnb3J5IG9mIE9TZXMgdGhhdCBjb250YWluIEdOVSBj
b21wb25lbnRzIGluIHVzZXJsYW5kLCBidXQKSSBkb24ndCBzZWUgd2h5IHRoZSBib290IGVudHJ5
IGNhbm5vdCBiZSBqdXN0IHRoZSAiZ2l2ZW4gbmFtZSIgZm9yCmVhY2ggT1MuIEZvciBpbnN0YW5j
ZSBvdXJzIGlzIGNhbGxlZCBqdXN0ICJVYnVudHUiLCBpdCdzIG5laXRoZXIKIlVidW50dSBMaW51
eCIgb3IgIlVidW50dSBHTlUvTGludXgiLCBzbyB3ZSBjYXJyeSBhIHNpbWlsYXIgcGF0Y2guCgpN
YXRlCgpPbiBUdWUsIE9jdCAxLCAyMDI0IGF0IDEyOjI14oCvQU0gVmxhZGltaXIgJ3BoY29kZXIn
IFNlcmJpbmVua28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+IE9mZmljaWFsIHN0YW5k
IG9mIEZTRiBhbmQgR05VIHByb2plY3QgaXMgdGhhdCB0aGUgY29ycmVjdCBuYW1lIGlzIEdOVS9M
aW51eC4gVGhlIG9ubHkgY2FzZSB3aGVyZSB0aGlzIGNvdWxkIGJlIGp1c3RpZmllZCBpcyBmb3Ig
bm9uLUdOVSB2YXJpYW50cyBsaWtlIEJ1c3lCb3ggZGlzdHJvcyBvciBBbmRyb2lkCj4KPiBMZSBs
dW4uIDMwIHNlcHQuIDIwMjQsIDIwOjQ4LCBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5j
b20+IGEgw6ljcml0IDoKPj4KPj4gRnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29t
Pgo+Pgo+PiBbcmhhcndvb2Q6IHNheSBpdCBldmVuIGxlc3NdCj4+IC0tLQo+PiAgZ3J1Yi1jb3Jl
L25vcm1hbC9tYWluLmMgICAgICAgICB8IDIgKy0KPj4gIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC10
ZXN0ZXIuaW4gfCAyICstCj4+ICB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gICAgICAgIHwgMiAr
LQo+PiAgdXRpbC9ncnViLmQvMTBfbGludXguaW4gICAgICAgICB8IDQgKystLQo+PiAgdXRpbC9n
cnViLmQvMjBfbGludXhfeGVuLmluICAgICB8IDQgKystLQo+PiAgNSBmaWxlcyBjaGFuZ2VkLCA3
IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCj4+Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbm9ybWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCj4+IGluZGV4IDEzMTcy
NzljMC4uNTY4YzJhZGZhIDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYwo+
PiArKysgYi9ncnViLWNvcmUvbm9ybWFsL21haW4uYwo+PiBAQCAtMjE4LDcgKzIxOCw3IEBAIGdy
dWJfbm9ybWFsX2luaXRfcGFnZSAoc3RydWN0IGdydWJfdGVybV9vdXRwdXQgKnRlcm0sCj4+Cj4+
ICAgIGdydWJfdGVybV9jbHMgKHRlcm0pOwo+Pgo+PiAtICBtc2dfZm9ybWF0dGVkID0gZ3J1Yl94
YXNwcmludGYgKF8oIkdOVSBHUlVCICB2ZXJzaW9uICVzIiksIFBBQ0tBR0VfVkVSU0lPTik7Cj4+
ICsgIG1zZ19mb3JtYXR0ZWQgPSBncnViX3hhc3ByaW50ZiAoXygiR1JVQiB2ZXJzaW9uICVzIiks
IFBBQ0tBR0VfVkVSU0lPTik7Cj4+ICAgIGlmICghbXNnX2Zvcm1hdHRlZCkKPj4gICAgICByZXR1
cm47Cj4+Cj4+IGRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItc2hlbGwtdGVzdGVyLmluIGIv
dGVzdHMvdXRpbC9ncnViLXNoZWxsLXRlc3Rlci5pbgo+PiBpbmRleCA4YTg3MTA5YjEuLjlhNDMx
OWQ0ZiAxMDA2NDQKPj4gLS0tIGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLXRlc3Rlci5pbgo+PiAr
KysgYi90ZXN0cy91dGlsL2dydWItc2hlbGwtdGVzdGVyLmluCj4+IEBAIC01Niw3ICs1Niw3IEBA
IGZvciBvcHRpb24gaW4gIiRAIjsgZG8KPj4gICAgICAgICB1c2FnZQo+PiAgICAgICAgIGV4aXQg
MCA7Owo+PiAgICAgIC12IHwgLS12ZXJzaW9uKQo+PiAtICAgICAgIGVjaG8gIiQwIChHTlUgR1JV
QiAke1BBQ0tBR0VfVkVSU0lPTn0pIgo+PiArICAgICAgIGVjaG8gIiQwIChHUlVCICR7UEFDS0FH
RV9WRVJTSU9OfSkiCj4+ICAgICAgICAgZXhpdCAwIDs7Cj4+ICAgICAgLS1tb2R1bGVzPSopCj4+
ICAgICAgICAgbXM9YGVjaG8gIiRvcHRpb24iIHwgc2VkIC1lICdzLy0tbW9kdWxlcz0vLydgCj4+
IGRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gYi90ZXN0cy91dGlsL2dydWIt
c2hlbGwuaW4KPj4gaW5kZXggNDk2ZTFiYWIzLi5lMDU3MGM4OGUgMTAwNjQ0Cj4+IC0tLSBhL3Rl
c3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgo+PiArKysgYi90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4K
Pj4gQEAgLTI0Myw3ICsyNDMsNyBAQCBmb3Igb3B0aW9uIGluICIkQCI7IGRvCj4+ICAgICAgICAg
dXNhZ2UKPj4gICAgICAgICBleGl0IDAgOzsKPj4gICAgICAtdiB8IC0tdmVyc2lvbikKPj4gLSAg
ICAgICBlY2hvICIkMCAoR05VIEdSVUIgJHtQQUNLQUdFX1ZFUlNJT059KSIKPj4gKyAgICAgICBl
Y2hvICIkMCAoR1JVQiAke1BBQ0tBR0VfVkVSU0lPTn0pIgo+PiAgICAgICAgIGV4aXQgMCA7Owo+
PiAgICAgIC0tdHJpbSkKPj4gICAgICAgICB0cmltPTEgOzsKPj4gZGlmZiAtLWdpdCBhL3V0aWwv
Z3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KPj4gaW5kZXggMDBk
NGIyMjBjLi45MDE3NDU3MDcgMTAwNjQ0Cj4+IC0tLSBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4Lmlu
Cj4+ICsrKyBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCj4+IEBAIC0yOSw5ICsyOSw5IEBAIGV4
cG9ydCBURVhURE9NQUlORElSPSJAbG9jYWxlZGlyQCIKPj4gIENMQVNTPSItLWNsYXNzIGdudS1s
aW51eCAtLWNsYXNzIGdudSAtLWNsYXNzIG9zIgo+Pgo+PiAgaWYgWyAieCR7R1JVQl9ESVNUUklC
VVRPUn0iID0gIngiIF0gOyB0aGVuCj4+IC0gIE9TPUdOVS9MaW51eAo+PiArICBPUz0iJChzZWQg
J3MsIHJlbGVhc2UgLiokLCxnJyAvZXRjL3N5c3RlbS1yZWxlYXNlKSIKPj4gIGVsc2UKPj4gLSAg
T1M9IiR7R1JVQl9ESVNUUklCVVRPUn0gR05VL0xpbnV4Igo+PiArICBPUz0iJHtHUlVCX0RJU1RS
SUJVVE9SfSIKPj4gICAgQ0xBU1M9Ii0tY2xhc3MgJChlY2hvICR7R1JVQl9ESVNUUklCVVRPUn0g
fCB0ciAnQS1aJyAnYS16JyB8IGN1dCAtZCcgJyAtZjF8TENfQUxMPUMgc2VkICdzLFteWzphbG51
bTpdX10sXyxnJykgJHtDTEFTU30iCj4+ICBmaQo+Pgo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnVi
LmQvMjBfbGludXhfeGVuLmluIGIvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluCj4+IGluZGV4
IDk0ZGQ4YmUxMy4uOThlZTViYzU4IDEwMDY0NAo+PiAtLS0gYS91dGlsL2dydWIuZC8yMF9saW51
eF94ZW4uaW4KPj4gKysrIGIvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluCj4+IEBAIC0yOSw5
ICsyOSw5IEBAIGV4cG9ydCBURVhURE9NQUlORElSPSJAbG9jYWxlZGlyQCIKPj4gIENMQVNTPSIt
LWNsYXNzIGdudS1saW51eCAtLWNsYXNzIGdudSAtLWNsYXNzIG9zIC0tY2xhc3MgeGVuIgo+Pgo+
PiAgaWYgWyAieCR7R1JVQl9ESVNUUklCVVRPUn0iID0gIngiIF0gOyB0aGVuCj4+IC0gIE9TPUdO
VS9MaW51eAo+PiArICBPUz0iJChzZWQgJ3MsIHJlbGVhc2UgLiokLCxnJyAvZXRjL3N5c3RlbS1y
ZWxlYXNlKSIKPj4gIGVsc2UKPj4gLSAgT1M9IiR7R1JVQl9ESVNUUklCVVRPUn0gR05VL0xpbnV4
Igo+PiArICBPUz0iJHtHUlVCX0RJU1RSSUJVVE9SfSIKPj4gICAgQ0xBU1M9Ii0tY2xhc3MgJChl
Y2hvICR7R1JVQl9ESVNUUklCVVRPUn0gfCB0ciAnQS1aJyAnYS16JyB8IGN1dCAtZCcgJyAtZjF8
TENfQUxMPUMgc2VkICdzLFteWzphbG51bTpdX10sXyxnJykgJHtDTEFTU30iCj4+ICBmaQo+Pgo+
PiAtLQo+PiAyLjQ2LjEKPj4KPj4KPj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KPj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPj4gR3J1Yi1kZXZlbEBn
bnUub3JnCj4+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwKPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4g
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
