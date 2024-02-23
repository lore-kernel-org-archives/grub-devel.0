Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 263D7C5478C
	for <grub-devel@archiver.kernel.org>; Fri, 23 Feb 2024 17:54:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdZkP-0003PN-10; Fri, 23 Feb 2024 12:54:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rdZLd-0002F7-DR
 for grub-devel@gnu.org; Fri, 23 Feb 2024 12:28:33 -0500
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rdZLa-00022q-LC
 for grub-devel@gnu.org; Fri, 23 Feb 2024 12:28:32 -0500
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2d23114b19dso14549501fa.3
 for <grub-devel@gnu.org>; Fri, 23 Feb 2024 09:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1708709308; x=1709314108; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kKWf/oJSh/rBDrFQgPlVcy/jvgPcw7zDzvNHIV2NLuE=;
 b=KCoqFnVRDI53dskit6fPVOLgqc9Xy94JUn9GnisY/RXmyFyPmLYgid88u1pHBGW+ES
 OnqSjl3kKOT4/xKZdMDG4RJumysurxoHFU4ouKqAGPDWjFHVaT+0Cfiqk7/BvjshNPQ2
 gdKKHAQbPQajUGfpMzXB0O5qywpMmZoi3kIGUV8G8rhvauE1v7HM8F5dT0ZZKAS9XMxB
 3kzSpkpEHIC477KM4av3HGmse8xjqCGwAKu2C6VFIxMXvwChmn9wF8Ij71FypACWzHE0
 HmUqgW0L6v3rqzai2Hr66+nCFq6Zx9w0CRT2ErxljHgrF2wbGHM8rlXVfFo1vQ+PsWo0
 MYkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708709308; x=1709314108;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kKWf/oJSh/rBDrFQgPlVcy/jvgPcw7zDzvNHIV2NLuE=;
 b=k3uTh0l+V5uVYSBNXNWkp59UmyFbG29Unq8Oqnrg1FHbBamjQcGdH3dk+J9wRPEjfM
 cYZKylyoh4Bm0Lx6MMsYiBSl2pcOquuBY59CqBrEXvu3XFz2yn4fy8A8AKk+c05ohB4m
 g7bHcV9N7D2IqrS0qL+kcG98+tvVO/5bB9tcZNVVm0N5FdtG4JVsGF/anD1B9HmhBhlI
 XI1FDdpHFoVUEkO8KPyTrRvyLUKuOTpnagZiQvGA9TpdU66UACPM+sUZEsLqlkaaOGyc
 FkFUBYNod7w1AdAd+7EipVFXzyw8DlKmmqABRTL7L2NJJi/Q7rlRpdwpaW/vqBajCGj9
 NMiw==
X-Gm-Message-State: AOJu0YyFsgij9SHQmawVlMn3Yw5MCmaZMvOXJdAtTHWVMaR0uTbwtf3W
 1Xd8+FJvw8s0TLvNe5DpqTAnPoh5i0rzF0R9KDCQRGG3p14kL7NNCbyE7Kl/ZCk9z76WHmjhU/y
 ng+YdNfsAuDJ5zhPEHLCk07DBTAnzYzMf4+ZFdg==
X-Google-Smtp-Source: AGHT+IG8sOO4dj5MzXaCQXMCvRIfZnn2qsKm50o/a7eLWw6IYjgX8ut+pUSpH+Ngb+EwA5O1xn8fvONLDMORMnPfWRg=
X-Received: by 2002:a2e:2e0f:0:b0:2d2:2c28:f174 with SMTP id
 u15-20020a2e2e0f000000b002d22c28f174mr259850lju.42.1708709307494; Fri, 23 Feb
 2024 09:28:27 -0800 (PST)
MIME-Version: 1.0
References: <20240223165336.252125-1-mate.kukri@canonical.com>
In-Reply-To: <20240223165336.252125-1-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 23 Feb 2024 20:28:15 +0300
Message-ID: <CAEaD8JNh9K6AEhfRBHf=5G6G2jQhT5Zz0VFxE2d69c9+-fvESg@mail.gmail.com>
Subject: Re: [PATCH] efidisk: Breakup large reads into batches
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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

V2h5IGlzIHNldHRpbmcgbWF4X2FnZ2xvbWVyYXRlIG5vdCBlbm91Z2ggdG8gYWNoaWV2ZSB0aGUg
c2FtZSBlZmZlY3Q/CgpPbiBGcmksIEZlYiAyMywgMjAyNCBhdCA4OjEy4oCvUE0gTWF0ZSBLdWty
aSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPiB3cm90ZToKPgo+IEZyb206IERhdmlkIEYgPGRh
dmlkZkB0ZXJhYnl0ZXVubGltaXRlZC5jb20+Cj4KPiBXb3JrIGFyb3VuZCBmaXJtd2FyZSBidWdz
IHRoYXQgY2F1c2UgbGFyZ2UgcmVhZHMgdG8gZmFpbCBmcm9tIGNlcnRhaW4KPiBkZXZpY2VzLgo+
Cj4gUmVwb3J0LUJ5OiBEYXZpZCBGIDxkYXZpZGZAdGVyYWJ5dGV1bmxpbWl0ZWQuY29tPgo+IFNp
Z25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiAtLS0K
PiAgZ3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYyB8IDQzICsrKysrKysrKysrKysrKysrKysr
KysrKystLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMzAgaW5zZXJ0aW9ucygrKSwgMTMg
ZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2su
YyBiL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMKPiBpbmRleCAzYjVlZDU2OTEuLjA3OWI3
MmFiNyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYwo+IEBAIC0yNyw2ICsyNyw5IEBACj4gICNpbmNs
dWRlIDxncnViL2VmaS9lZmkuaD4KPiAgI2luY2x1ZGUgPGdydWIvZWZpL2Rpc2suaD4KPgo+ICsv
KiBicmVhayB1cCBpbyB0byBwcmV2ZW50IHByb2JsZW1zIHVuZGVyIHNvbWUgVUVGSSBlbnZyaW9u
bWVudHMgKi8KPiArI2RlZmluZSBFRklESVNLX0NfTUFYSU9TRUNTIDB4MTAwVQo+ICsKPiAgc3Ry
dWN0IGdydWJfZWZpZGlza19kYXRhCj4gIHsKPiAgICBncnViX2VmaV9oYW5kbGVfdCBoYW5kbGU7
Cj4gQEAgLTU5OSwyMCArNjAyLDM0IEBAIGdydWJfZWZpZGlza19yZWFkIChzdHJ1Y3QgZ3J1Yl9k
aXNrICpkaXNrLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKPiAgICAgICAgICAgICAgICAgICAg
Z3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYnVmKQo+ICB7Cj4gICAgZ3J1Yl9lZmlfc3RhdHVzX3Qg
c3RhdHVzOwo+ICsgIGdydWJfc2l6ZV90IHNlY3Rvcl9jb3VudDsKPgo+IC0gIGdydWJfZHByaW50
ZiAoImVmaWRpc2siLAo+IC0gICAgICAgICAgICAgICAicmVhZGluZyAweCVseCBzZWN0b3JzIGF0
IHRoZSBzZWN0b3IgMHglbGx4IGZyb20gJXNcbiIsCj4gLSAgICAgICAgICAgICAgICh1bnNpZ25l
ZCBsb25nKSBzaXplLCAodW5zaWduZWQgbG9uZyBsb25nKSBzZWN0b3IsIGRpc2stPm5hbWUpOwo+
IC0KPiAtICBzdGF0dXMgPSBncnViX2VmaWRpc2tfcmVhZHdyaXRlIChkaXNrLCBzZWN0b3IsIHNp
emUsIGJ1ZiwgMCk7Cj4gLQo+IC0gIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfTk9fTUVESUEpCj4g
LSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygibm8gbWVk
aWEgaW4gYCVzJyIpLCBkaXNrLT5uYW1lKTsKPiAtICBlbHNlIGlmIChzdGF0dXMgIT0gR1JVQl9F
RklfU1VDQ0VTUykKPiAtICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9SRUFEX0VSUk9S
LAo+IC0gICAgICAgICAgICAgICAgICAgICAgTl8oImZhaWx1cmUgcmVhZGluZyBzZWN0b3IgMHgl
bGx4IGZyb20gYCVzJyIpLAo+IC0gICAgICAgICAgICAgICAgICAgICAgKHVuc2lnbmVkIGxvbmcg
bG9uZykgc2VjdG9yLAo+IC0gICAgICAgICAgICAgICAgICAgICAgZGlzay0+bmFtZSk7Cj4gKyAg
LyogYnJlYWsgdXAgcmVhZHMgdG8gRUZJRElTS19DX01BWElPU0VDUyBzaXplIGNodW5rcyAqLwo+
ICsgIGRvCj4gKyAgICB7Cj4gKyAgICAgIC8qIGRldGVybWluZSBudW1iZXIgb2Ygc2VjdG9ycyB0
aGlzIGN5Y2xlICovCj4gKyAgICAgIHNlY3Rvcl9jb3VudCA9IChzaXplID4gRUZJRElTS19DX01B
WElPU0VDUykgPyBFRklESVNLX0NfTUFYSU9TRUNTIDogc2l6ZTsKPiArCj4gKyAgICAgIC8qIG91
dHB1dCBkZWJ1ZyBpbmZvcm1hdGlvbiAqLwo+ICsgICAgICBncnViX2RwcmludGYgKCJlZmlkaXNr
IiwKPiArICAgICAgICAgICAgICAgICAgICJyZWFkaW5nIDB4JWx4IHNlY3RvcnMgYXQgdGhlIHNl
Y3RvciAweCVsbHggZnJvbSAlc1xuIiwKPiArICAgICAgICAgICAgICAgICAgICh1bnNpZ25lZCBs
b25nKSBzZWN0b3JfY291bnQsICh1bnNpZ25lZCBsb25nIGxvbmcpIHNlY3RvciwgZGlzay0+bmFt
ZSk7Cj4gKwo+ICsgICAgICBzdGF0dXMgPSBncnViX2VmaWRpc2tfcmVhZHdyaXRlIChkaXNrLCBz
ZWN0b3IsIHNlY3Rvcl9jb3VudCwgYnVmLCAwKTsKPiArCj4gKyAgICAgIGlmIChzdGF0dXMgPT0g
R1JVQl9FRklfTk9fTUVESUEpCj4gKyAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX1JBTkdFLCBOXygibm8gbWVkaWEgaW4gYCVzJyIpLCBkaXNrLT5uYW1lKTsKPiArICAg
ICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTKQo+ICsgICAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX1JFQURfRVJST1IsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
Tl8oImZhaWx1cmUgcmVhZGluZyAweCVseCBzZWN0b3IocykgZnJvbSBzZWN0b3IgMHglbGx4IG9u
IGAlcyciKSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAodW5zaWduZWQgbG9uZykgc2Vj
dG9yX2NvdW50LCAodW5zaWduZWQgbG9uZyBsb25nKSBzZWN0b3IsIGRpc2stPm5hbWUpOwo+ICsK
PiArICAgICAgLyogbmV4dCBjeWNsZSAqLwo+ICsgICAgICBidWYgKz0gKGdydWJfZWZpX3VpbnRu
X3QpIHNlY3Rvcl9jb3VudCA8PCBkaXNrLT5sb2dfc2VjdG9yX3NpemU7Owo+ICsgICAgICBzZWN0
b3IgKz0gc2VjdG9yX2NvdW50Owo+ICsgICAgICBzaXplIC09IHNlY3Rvcl9jb3VudDsKPiArICAg
IH0KPiArICB3aGlsZSAoc2l6ZSk7Cj4KPiAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAgfQo+
IC0tCj4gMi4zOS4yCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcK
PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKCi0t
IApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
