Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB56FD3DEA3
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 17:37:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1quQ-0008QM-Dk; Fri, 18 Oct 2024 13:37:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1quP-0008Po-IF
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:37:05 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1quO-0004nf-0K
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:37:05 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-a9a0474e70eso320384466b.0
 for <grub-devel@gnu.org>; Fri, 18 Oct 2024 10:37:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729273022; x=1729877822; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZpSJu2xfIja3bD8zv/3HjBTpvp9k7/BD4q9eQPnmYMs=;
 b=W2C/m14duzIXBsvxfnVYMUHSoTjPkKBVBfk103soCbkqszB6oCTpE9io5bPQk/qSWn
 P881ICqUEfrn3uZJGkKv6vO6XUbe41AiH+8zbq+x65k924rG2D1fyxU4rFO7jwbId7rn
 iheyydWX2eugtXJqw8KTlioORNpPC3jzTcSEDsANI5ExF5YQWvlYvqMOH2rnZFXfA0li
 mjUiMMoX/1VJRU7POV7RN5yJOPbxGj4rRXZtAATBlBSRvz9V+fYMUrwygR5cX01xX0jE
 vFgrJxBdQxWyIZflnxD0wEZqr0YbcZrvneGo7yniCgEMkwoSU3tHOvO4wd15drjnvyns
 HrJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729273022; x=1729877822;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZpSJu2xfIja3bD8zv/3HjBTpvp9k7/BD4q9eQPnmYMs=;
 b=fpfY5YYJcwDNMVwjB1FOee+PsD/WLAqEF6jhBrEfUtbjgLDRE7ErPWckVFp8lBcfdS
 LFirnr2uPtBISmfo/0Qyamu0WGDStlHKq0YBYYeyRizwO7/T0ZkABtMX0JgdosCxWAmw
 5hxRdxaQot1e+JBc2JZvbATyNMlDeTPPBIIXz+IgPohTm7rlFIL4OEd34vo+/s4BSU9y
 1/nIs2iWu9JJyOIadJpPEJOSz7yAVMcH8hvUJWL/0rBcYnenSLHC6CBuUfzxPR0WYiKO
 vWJrbQPyPuvJgOgwsmQAGtX8TotEkfvGJynohwrbd8zTVSatmaHAgsZDRQxBN6sMz3qi
 ATMQ==
X-Gm-Message-State: AOJu0YzF9YDLZA1MEx7zEWoH/J66d3hHidZRBI6IsvUvwyW6D0ATAz2g
 JZV5EmY7OBfp5EGSAqX3syH5vatjj3PtxCioRC+URu26c478J0pyS8nB9b02MQiUOtXuDeRVCzg
 pQ2phuZ2ycqmdBr8h8yTuBFTsy0Mie9zE/NU=
X-Google-Smtp-Source: AGHT+IFKvmIGczKEJA3TPmMnyfdO5fEDqFkX4rAoU/ki8kQt/JWl2oxvTXSGYqN4bhRU6ZsQewcIpvfZyRs4rPZ4Sxk=
X-Received: by 2002:a17:906:730d:b0:a99:ebbb:1307 with SMTP id
 a640c23a62f3a-a9a69de9af8mr332661266b.59.1729273022093; Fri, 18 Oct 2024
 10:37:02 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-8-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-8-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 18 Oct 2024 13:36:25 -0400
Message-ID: <CAEg-Je_j1aLtJ1NMK4X00=V7Mpf9UXOwfzOr1kg6-mQb6tO6Bg@mail.gmail.com>
Subject: Re: [PATCH v3 23/29] btrfs: fix a bad null check
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x634.google.com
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

T24gTW9uLCBPY3QgMTQsIDIwMjQgYXQgMToxMOKAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5j
b20+Cj4KPiBjdXJyZW50IGdjYyBjb21wbGFpbnM6Cj4KPiAgIGdydWItY29yZS9mcy9idHJmcy5j
OiBJbiBmdW5jdGlvbiDigJhncnViX2NtZF9idHJmc19pbmZv4oCZOgo+ICAgZ3J1Yi1jb3JlL2Zz
L2J0cmZzLmM6Mjc0NTo3OiBlcnJvcjogdGhlIGNvbXBhcmlzb24gd2lsbCBhbHdheXMgZXZhbHVh
dGUgYXMg4oCYdHJ1ZeKAmSBmb3IgdGhlIGFkZHJlc3Mgb2Yg4oCYbGFiZWzigJkgd2lsbCBuZXZl
ciBiZSBOVUxMIFstV2Vycm9yPWFkZHJlc3NdCj4gICAgMjc0NSB8ICAgaWYgKGRhdGEtPnNibG9j
ay5sYWJlbCkKPiAgICAgICAgIHwgICAgICAgXn5+fgo+ICAgZ3J1Yi1jb3JlL2ZzL2J0cmZzLmM6
OTI6ODogbm90ZTog4oCYbGFiZWzigJkgZGVjbGFyZWQgaGVyZQo+ICAgICAgOTIgfCAgIGNoYXIg
bGFiZWxbMHgxMDBdOwo+ICAgICAgICAgfCAgICAgICAgXn5+fn4KPiAgIGNjMTogYWxsIHdhcm5p
bmdzIGJlaW5nIHRyZWF0ZWQgYXMgZXJyb3JzCj4KPiBPYnZpb3VzbHkgdGhpcyBjaGVjayBzaG91
bGQgYmUgb24gdGhlIGZpcnN0IGRhdGEgYnl0ZSBpbnN0ZWFkIG9mIHRoZQo+IHN5bWJvbCBpdHNl
bGYuCj4KPiBTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4g
LS0tCj4gIGdydWItY29yZS9mcy9idHJmcy5jIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
YnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCj4gaW5kZXggZjE0ZmU5YzFiLi44ZTJiMWU5
ZjcgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKPiArKysgYi9ncnViLWNvcmUv
ZnMvYnRyZnMuYwo+IEBAIC0yNjI1LDcgKzI2MjUsNyBAQCBncnViX2NtZF9idHJmc19pbmZvIChn
cnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCBpbnQgYXJnYywKPiAg
ICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgImZhaWxlZCB0
byBvcGVuIGZzIik7Cj4gICAgICB9Cj4KPiAtICBpZiAoZGF0YS0+c2Jsb2NrLmxhYmVsKQo+ICsg
IGlmIChkYXRhLT5zYmxvY2subGFiZWxbMF0pCj4gICAgICBncnViX3ByaW50ZigiTGFiZWw6ICcl
cycgIiwgZGF0YS0+c2Jsb2NrLmxhYmVsKTsKPiAgICBlbHNlCj4gICAgICBncnViX3ByaW50Zigi
TGFiZWw6IG5vbmUgIik7Cj4gLS0KPiAyLjQ2LjIKPgoKU3RyYWlnaHRmb3J3YXJkIGFuZCByZWFz
b25hYmxlLgoKUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KCgoK
LS0gCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25l
IHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
