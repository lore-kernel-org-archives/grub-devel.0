Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C320C369C2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 08:21:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u78sG-00083p-JJ; Tue, 22 Apr 2025 04:21:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u78sE-00083K-Gm
 for grub-devel@gnu.org; Tue, 22 Apr 2025 04:20:58 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u78sB-0001Dr-38
 for grub-devel@gnu.org; Tue, 22 Apr 2025 04:20:58 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 758E841A14
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 08:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1745310051;
 bh=+JfZdo+eY4bi6P8ZH3tNrcDcUAT/JiLPqgqYwgqKNN4=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=WPjt63RSd2tSU7Fr71P8CN0nKenZDCVQCRQk5KIUZkFjj7MbvaUgRcu2/R7fHzxNA
 /CWNA1gcZ6oRdGtfhSVXS0xAEbp7XFGUagK+X+pKBV8XwDk2+84oqG56JaGt3YGQv7
 KtGDGghOxI/QjFFp+nB67JJIytxFkfOi6yp9pcQSKptsJ9nLtuHcyS93i3M7ZuyKTu
 e6uSAQ/hxxhgD8eRKaFp0ZV+1YdEcPJ7Kis/k1zD74q78BOdgyMrNYf2yJ3ouQu7Qp
 esISlaO3R6IwQpidxe5p1L40EANuz4CV1UrdLgO7WnLdasC48HIC1g/gkcVKWHcBQf
 QKz7PXpeghUHg==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-acbbb0009aeso68767866b.1
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 01:20:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745310050; x=1745914850;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+JfZdo+eY4bi6P8ZH3tNrcDcUAT/JiLPqgqYwgqKNN4=;
 b=lw7zJZXslaoXgfYFGOBkbPDJtdWW/00xnHtsbOU9VuE+oK0bPL0s60G4Muwq0hMRZe
 ndXq6cKknzyMYLmG18bvagOgjVLroDGZFMkgKOl5uhyjRt5A41UCar1wZrSaMgf3hMGe
 dhhu3+x2tBAQ3xwkXkFiN24cGU5KVdpZVUbxABDoadZaGEwNQWatUZWTVTirPWyG0gXY
 dMLL8T2hhO4WPxMCv6Wbm4FaHJYHLkzSae/Vj9pGDTGDf0nnMJqgKqhP45QKnjVgqNhH
 eQ+IUYeGQBsW7XjPzwWLq50RbMZgPNSSxW4RQBCXR75/0T+vhbx/OUFzMAur7cen8Mmq
 KsCg==
X-Gm-Message-State: AOJu0YwlJZSo2kj3AZyroZP4ZDsOezDV56hBtascXOBLyRwgj+Od/dtk
 JSBpUfbsrv9qpi39OIbQrREnxFd212WCaF/sj6YnER2oXrcRXfKtOb5+J5sidAt2ezIHkc8mVie
 n5vLU2Rl6G9anSib7fQFM1HMKLJN9tMptsLBX8y93v0x2GF5U7YOAMSoM8LVhZDRIixYlHIFxUB
 ywOfTbahgftW6YXcBB8A/ObbKMrdMWpK89rIX/fD8huZjPwD4=
X-Gm-Gg: ASbGncuky3CALD8PZeFBNXcTTM3cIs4CPfmr13tmqgsj989AfW89zVDesKiNc01t3as
 b4lvEPYNvCM2U5hKaxpSPy9fvjqJ5hGLA9x1oXK8C+jViJRaGQDQnXMJidib1ayP7rQEKL9V2wa
 mk
X-Received: by 2002:a17:906:7949:b0:ac7:edfb:5210 with SMTP id
 a640c23a62f3a-acb74b0d084mr1407248166b.20.1745310050596; 
 Tue, 22 Apr 2025 01:20:50 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEApgEAdXUFbFjKxHUpmwL2rBMkOWhFpf3fCKJnD4KDYTQdSD/GzxPIWM1LaIuIbw/QcRcrnnQqdiInXUz8bIM=
X-Received: by 2002:a17:906:7949:b0:ac7:edfb:5210 with SMTP id
 a640c23a62f3a-acb74b0d084mr1407246066b.20.1745310050230; Tue, 22 Apr 2025
 01:20:50 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
 <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
 <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
 <CAEaD8JPK65v+hXCaSOcFKsMEh-xzFf0ApWvK82Enpr+0np++Lg@mail.gmail.com>
 <CAFQa3MJOKvz597FvSmHuAF4bscjB24S8UmDnMXsYOM_VScNmmw@mail.gmail.com>
 <CAEaD8JNNxCVMCx3BMfH97ryJ5HXnF4n9w3F0B9ttxxewR4q0Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JNNxCVMCx3BMfH97ryJ5HXnF4n9w3F0B9ttxxewR4q0Kg@mail.gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Tue, 22 Apr 2025 09:20:39 +0100
X-Gm-Features: ATxdqUE7Azwrzxm9pWN7n4ThGv8JxPuMEF-Yrfwp6ok1mJyzDxJCrlIzUIZvez8
Message-ID: <CAAfJHtqB6TrnTdwC=sHXMbRd59RpHWROuygnP5T1n6rwAtjVqg@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.692,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SSB0aGluayB0aGUgcHJlbWlzZSBiZWhpbmQgdGhpcyBhbGxvY2F0b3IgcGF0Y2ggd2FzIHRoYXQg
bWNtb2RlbD1sYXJnZQpkb2VzIG5vdCB3b3JrIG9uIHJpc2MtdiwgaSB0aGluayB3ZSBhcmUgYmV0
dGVyIG9mIGZvcmNpbmcKbWNtb2RlbD1sYXJnZSBldmVyeXdoZXJlIGlmIHRoYXQgd29ya3MuCgpP
biBUdWUsIEFwciAyMiwgMjAyNSBhdCA5OjAx4oCvQU0gVmxhZGltaXIgJ3BoY29kZXInIFNlcmJp
bmVua28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+Cj4KPiBMZSBtYXIuIDIyIGF2ci4g
MjAyNSwgMDc6MjYsIEFkcmlhbm8gQ29yZG92YSBGZWRlbGkgPGFkcmlhbm8uY29yZG92YUBjYW5v
bmljYWwuY29tPiBhIMOpY3JpdCA6Cj4+Cj4+IFRoZSBzZXJpZXMgJ1tQQVRDSCAwLzNdIFVzZSAt
c2hhcmVkIGNvbXBpbGF0aW9uIGluc3RlYWQgb2YgLVdsLC1yJyBzZWVtcyB0byBmaXggdGhlIHJl
bG9jYXRpb24gZXJyb3IgYW5kIGdydWIgbG9hZHMgZmluZSB3aGVuIG1jbW9kZWw9bGFyZ2UuIEJ1
dCBzdGlsbCBub3Qgc3VyZSB3aGF0IGhhcHBlbnMgaWYgbWNtb2RlbD1tZWRhbnkgYW5kIHdlIGFs
bG9jYXRlIHNvbWV0aGluZyBtb3JlIHRoYW4gMkdpQiBhd2F5LCBwcm9iYWJseSByZWxvY2F0aW9u
IG92ZXJmbG93Lgo+Cj4gSXMgdGhlcmUgYW55IHByb2JsZW0gd2l0aCBtYWtpbmcgbWNtb2RlbCBs
YXJnZSBtYW5kYXRvcnkgb24gcmlzY3Y/Cj4+Cj4+Cj4+IE9uIE1vbiwgMjEgQXByIDIwMjUgYXQg
MjA6MDMsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4g
d3JvdGU6Cj4+Pgo+Pj4KPj4+Cj4+PiBMZSBtYXIuIDIyIGF2ci4gMjAyNSwgMDE6MTMsIEFkcmlh
bm8gQ29yZG92YSBGZWRlbGkgPGFkcmlhbm8uY29yZG92YUBjYW5vbmljYWwuY29tPiBhIMOpY3Jp
dCA6Cj4+Pj4KPj4+PiBIaSBWbGFkaW1pciwKPj4+Pgo+Pj4+IEkganVzdCBzdWJzY3JpYmVkIHRv
IHRoZSBtYWlsaW5nIGxpc3QuIENvcHlpbmcgeW91ciAxLzMgcGF0Y2ggYnkgaGFuZCBzYXlzIGl0
IGlzIGNvcnJ1cHRlZC4gRG8geW91IGhhdmUgYSBnaXQgYnJhbmNoIHdpdGggdGhhdCBzZXJpZXMg
Zm9yIG1lIHRvIHRlc3QsIG9yIHRoZSAucGF0Y2ggZmlsZXM/Cj4+Pgo+Pj4gUHVzaGVkIGFzIGh0
dHBzOi8vZ2l0aHViLmNvbS9waGNvZGVyL0dSVUIvdHJlZS9tc2hhcmVkCj4+PiBfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+Pj4gR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+Pj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+Pgo+PiBfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+PiBH
cnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
