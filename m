Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kCjyv-0000RB-9f
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2020 09:36:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41354)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCfAU-0001HJ-6Z
 for grub-devel@gnu.org; Mon, 31 Aug 2020 04:27:58 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:33331)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCfAS-0005mr-GV
 for grub-devel@gnu.org; Mon, 31 Aug 2020 04:27:57 -0400
Received: by mail-pf1-x433.google.com with SMTP id u20so209188pfn.0
 for <grub-devel@gnu.org>; Mon, 31 Aug 2020 01:27:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=gc33ECYqaST24/pRn4CHPzH7TuYZO1S4wpMLPzEvXOw=;
 b=RTzieXIyboZG09nV31apddPhBm2mKRmDDBHCBlGbp/2HzYSPc8TgAY8VjgozIJLCJD
 Bec5lc2sTaUkk2iUVwRZZONw26nrKgrvPCdgTtrsZeaT9XM8pCRjyVDqeITWSgiYOS6O
 zmD3jBlEiRQ1lgXq/U+k/DM4qD1cHVctb8vhEcZygD2ytrnAtL+dNv4nYtyAN1xATujc
 VKwyyTtz3vE38ZbU1DPsEtsRbWUZJgMDxMvD8BwoniZhbDPguu0VoKfBAlZ5pawhw/RY
 I8TkGJVt3LzauC/NTE6J0VdchgdSmE2X1VdKgol7cX7wnbeWNyckItGPIr5wD22AhuQ8
 O8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=gc33ECYqaST24/pRn4CHPzH7TuYZO1S4wpMLPzEvXOw=;
 b=s/9YiW4WQSh5Zp7qlp020+Gqxr+lQY8zYtSub9zXpfhmFCeXzQ3oT4NOAG+IROeMJT
 HiMs7d0OjrZ7oTvN4W9erFD+pvLFROsdsuNaWAS1v6lnVaTIPJ75ZCKMcSVvMZFJpVP4
 oVDS0ZwiSA104jtGYhLx70kEAuMGE2KgPzKikUomyvfI505hzncEhFQCLC4MenR7Xx9O
 fiUw6fomfjHh5mMb0AAHaPi+qYP05yjWTNKMFwjZRBMEjbkr6HP+xvmRzhQ4mKLF+eJH
 kgVncgam8stl1UDj7dMoSY5FMy6VCTb3xcwUHyzyi3Dq/csv2ADtdsTxNkyafqbeLjYF
 P5Lw==
X-Gm-Message-State: AOAM533Sd/Z5RVGDwyO/gZVkd6DsSSD0V/08li+T2XC0UBIK+1zlCd3b
 +e5KRL8bIDVPgdgfmvqSVC6hdGlHB1UTLbqIrU2JERlboXI=
X-Google-Smtp-Source: ABdhPJw6k14oRF0KalKqid1shahQa1IY/cICniuJrSnifV3+6C74mDhUJiFGRAEv48iQu5qBYqMXG+pDHvc5ADSAUQI=
X-Received: by 2002:a62:1b4a:: with SMTP id b71mr390033pfb.235.1598862474239; 
 Mon, 31 Aug 2020 01:27:54 -0700 (PDT)
MIME-Version: 1.0
From: Florian La Roche <florian.laroche@googlemail.com>
Date: Mon, 31 Aug 2020 10:27:18 +0200
Message-ID: <CANZrA2ZnJZ-ZbAXT6+1TPzEg1QyzjKKWUaKakLkUHKNJkg0NLg@mail.gmail.com>
Subject: reduce output into grub.cfg
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000d2866705ae282df1"
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=florian.laroche@googlemail.com; helo=mail-pf1-x433.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 31 Aug 2020 09:36:20 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 31 Aug 2020 08:27:58 -0000

--000000000000d2866705ae282df1
Content-Type: text/plain; charset="UTF-8"

The attached patch reduces the output into grub.cfg from 5 lines into
1 if $hints is not set within grub-mkconfig_lib.in and this is reused
several times.

best regards and thanks for grub,

Florian La Roche

--000000000000d2866705ae282df1
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-If-hints-is-not-set-we-can-reduce-the-output-into-gr.patch"
Content-Disposition: attachment; 
	filename="0001-If-hints-is-not-set-we-can-reduce-the-output-into-gr.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_kei9ej0t0>
X-Attachment-Id: f_kei9ej0t0

RnJvbSAxYzJkOTgwNjc5YjdkNWU2ZjcyMDAwNmFjZTAwZTliZGQxMzRlNTI0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBGbG9yaWFuIExhIFJvY2hlIDxGbG9yaWFuLkxhUm9jaGVAZ21h
aWwuY29tPgpEYXRlOiBNb24sIDMxIEF1ZyAyMDIwIDEwOjE0OjU4ICswMjAwClN1YmplY3Q6IFtQ
QVRDSF0gSWYgJGhpbnRzIGlzIG5vdCBzZXQsIHdlIGNhbiByZWR1Y2UgdGhlIG91dHB1dCBpbnRv
IGdydWIuY2ZnCiBmcm9tIDUgbGluZXMgdG8ganVzdCAxIGxpbmUuCgotLS0KIHV0aWwvZ3J1Yi1t
a2NvbmZpZ19saWIuaW4gfCAxNCArKysrKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDkgaW5z
ZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25m
aWdfbGliLmluIGIvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgppbmRleCAyZDgwZjE0YmYuLjMw
MWQxYWMyMiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysgYi91dGls
L2dydWItbWtjb25maWdfbGliLmluCkBAIC0xNTgsMTEgKzE1OCwxNSBAQCBwcmVwYXJlX2dydWJf
dG9fYWNjZXNzX2RldmljZSAoKQogICBmaQogICBpZiBbICJ4JHtHUlVCX0RJU0FCTEVfVVVJRH0i
ICE9ICJ4dHJ1ZSIgXSAmJiBmc191dWlkPSJgIiR7Z3J1Yl9wcm9iZX0iIC0tZGV2aWNlICRAIC0t
dGFyZ2V0PWZzX3V1aWQgMj4gL2Rldi9udWxsYCIgOyB0aGVuCiAgICAgaGludHM9ImAiJHtncnVi
X3Byb2JlfSIgLS1kZXZpY2UgJEAgLS10YXJnZXQ9aGludHNfc3RyaW5nIDI+IC9kZXYvbnVsbGAi
IHx8IGhpbnRzPQotICAgIGVjaG8gImlmIFsgeFwkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGlu
dCA9IHh5IF07IHRoZW4iCi0gICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlk
IC0tc2V0PXJvb3QgJHtoaW50c30gJHtmc191dWlkfSIKLSAgICBlY2hvICJlbHNlIgotICAgIGVj
aG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290ICR7ZnNfdXVpZH0i
Ci0gICAgZWNobyAiZmkiCisgICAgaWYgWyAieCRoaW50cyIgIT0geCBdOyB0aGVuCisgICAgICBl
Y2hvICJpZiBbIHhcJGZlYXR1cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuIgor
ICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgJHto
aW50c30gJHtmc191dWlkfSIKKyAgICAgIGVjaG8gImVsc2UiCisgICAgICBlY2hvICIgIHNlYXJj
aCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2ZzX3V1aWR9IgorICAgICAgZWNo
byAiZmkiCisgICAgZWxzZQorICAgICAgZWNobyAic2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVp
ZCAtLXNldD1yb290ICR7ZnNfdXVpZH0iCisgICAgZmkKICAgZmkKICAgSUZTPSIkb2xkX2lmcyIK
IH0KLS0gCjIuMjguMAoK
--000000000000d2866705ae282df1--

