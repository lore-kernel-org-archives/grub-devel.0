Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19256C19F32
	for <grub-devel@archiver.kernel.org>; Thu, 27 Feb 2025 18:23:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tniWn-0006Hv-DU; Thu, 27 Feb 2025 13:22:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tniWl-0006HS-Td
 for grub-devel@gnu.org; Thu, 27 Feb 2025 13:22:31 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tniWj-0008Gm-Gr
 for grub-devel@gnu.org; Thu, 27 Feb 2025 13:22:31 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-abec8c122e4so186080066b.1
 for <grub-devel@gnu.org>; Thu, 27 Feb 2025 10:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740680547; x=1741285347; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=LWgcbWtSxz2o+BqPJ+gu6DomCNoeiZ50SivHujGgfxY=;
 b=BhV/KL5S+zYWvEzD7SP0D/LyDb2aRFCL1GQqT1xmk3PdpIO5bGagQvuSJVWbBo9grv
 A/s5Lg/qHscvvrzbSGqAyeSxudOuyCoTPWT8XoEpG/OpCc69vzFOcASgQmPfQFQKJcJo
 Y6z+On8qdggPf1FshGmedS0JgCP3FgKY/wGh0O9rPtVjb+nE4zvKe4p66AM3TGisGFr0
 iO6UXMO4stwwBOUmyad0svAoL+BS6lYoVvnyEZMi4vLRKY1MPKqol04rUbMMOX/YW4zc
 2N7lpODihegHVQjem4SON5Fs9G3PS7/mu3hejO9/eMg4R+dftA3KmeaXUqbY6jvQ1BBn
 66pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740680547; x=1741285347;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LWgcbWtSxz2o+BqPJ+gu6DomCNoeiZ50SivHujGgfxY=;
 b=eFOJr0ZvrTXCZRCT5uWLMsoKARk5QlB6SEd7kJbAzQOSkIa+ZC1Q4ic3IiaAd+PVjA
 kshvrVJ1h1dPN/J3SricdRQ7UY6yWJKqJZOB8WV44TkdeLCyg9zUu8T9U4Pd++ztba6A
 9pjnh3BMFiUn0h8MOrdkrbv/2mYli/HP8Pfp+K7I+o5zIVmfYcU8dFSNgww3Z9X0ir3z
 XzMqyNSTdIbFmh6noaW/p1e6ifw25lMJWkIlp0He7opn8sGwtBYbX2BUL64Hw0Co9wrg
 rSmxAJn5Bjw+wEIr/d8mtF7S9DUrIpgthHCjB4QvQzIfL82Sfsm26KRJkiuDp8BxzROS
 FMjQ==
X-Gm-Message-State: AOJu0Yyh30gNfVGufZ0HktbtyLxMeAojLRvQok/oQFYAiPA+Q0VWHcj4
 3h/oFUuZjS51VPMFSvtLY0SjggkcjmY/uiMWVplugUDfEKm9KuJhKQ2Cf8DzQdOGsSev1jTyv29
 kNZevDwAhkvB0ipppu+9yY8yzsDaw5z5v
X-Gm-Gg: ASbGncteOJOHRmmhKZPW5hHmwBt0OMHHI65nfX0cA8Y4Wxq/2B1mSHR8OBd8RApzMkV
 wkRoD+wtrj90p4DabH7EyQYpYDvYBPq5iovZRxlPZm7OKOOo63IHodObdJD3uHi4CKQJDlTs80B
 bgMBXfGmI=
X-Google-Smtp-Source: AGHT+IE3iRI8eJsR5ysDQ++23rQdiG+PchUSoJG42DeaSCwIE9STiOjHVxzEiOCibTrzoH96afluf4njS5c5ueWpYT0=
X-Received: by 2002:a17:906:6a13:b0:abf:1984:181a with SMTP id
 a640c23a62f3a-abf265fc290mr40496066b.52.1740680546729; Thu, 27 Feb 2025
 10:22:26 -0800 (PST)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 27 Feb 2025 13:22:15 -0500
X-Gm-Features: AQ5f1Jr9zFa0qiPw56Ai-m3lZX5M80qwBKnGgmXfaMGamp6iPo-_831OBWvkf7Y
Message-ID: <CA+04=DYOL31h7ymS7ZmJEhH1bep7JykuF3=+Sisqq0cNnTjx_g@mail.gmail.com>
Subject: Feedback Request: Implement Fuzzers and Add to OSS-Fuzz
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_FONT_LOW_CONTRAST=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8922086562823644487=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8922086562823644487==
Content-Type: multipart/alternative; boundary="000000000000a7c883062f23c534"

--000000000000a7c883062f23c534
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I=E2=80=99m looking for feedback on whether there would be project interest=
 /
support on me creating an initial fuzz test suite for some core GRUB
functions and then integrating these fuzzers into the OSS-Fuzz project that
would run them and automate bug reporting to project owners / maintainers
on some predefined periodic basis.
https://github.com/google/oss-fuzz

Fuzzing helps find program correctness issues like out of bounds accesses,
use after free, crashes, etc. that can sometimes be used for malicious
purposes.

To get a sense of what a fuzzer suite looks like you could reference an
existing project integrated into oss-fuzz like GNUTLS:
https://gitlab.com/gnutls/gnutls/-/tree/master/fuzz?ref_type=3Dheads

There is some project setup as well in the oss-fuzz repo similar to:
https://github.com/google/oss-fuzz/tree/master/projects/gnutls

If there is favorable feedback I would perform the following general steps:
1. Identify core GRUB functions to fuzz first (likely those usable in
lockdown and seen as most likely to be widely used at first, and that are
seen as a possible source of untrusted input).
2. In a private fork of GRUB (with core GRUB maintainers invited):
  a. Get a fuzz target added to the build system.
  b. Implement fuzzers for the core features.
  c. Fix issues identified by the fuzzers, if any.
  d. Create docs around how to build the fuzzers, run them, and locally
troubleshoot issues
   e. Submit patches to the maintainers and (if not sensitive due to
uncovered vulnerabilities) to this mailing list for review.
   f. With maintainers support, get the fuzzers merged to GRUB mainline.
3. Open a new project request in the oss-fuzz repo following their
documentation:
     a.
https://github.com/google/oss-fuzz/blob/master/docs/getting-started/accepti=
ng_new_projects.md
     b.
https://google.github.io/oss-fuzz/getting-started/new-project-guide/
4. If the project approves I=E2=80=99d be willing to serve as the maintaine=
r of the
fuzzing and oss-fuzz components to ensure build failures are corrected and
newly identified issues are worked and triaged.
5. Over time we can work to improve code coverage via the fuzzers.


Pros:
1. Increase the code robustness
2. Quickly find robustness issues caused by future changes
Cons:
1. Requires up front development to get going- I=E2=80=99m happy to do as m=
uch of
this as I can but it will require support from the busy project maintainers
for reviews and such
2. Requires staying on top of new fuzz failures prior to the oss-fuzz
disclosure deadline (I=E2=80=99m happy to support this as much as I can) - =
ref
https://google.github.io/oss-fuzz/getting-started/bug-disclosure-guidelines=
/


Please let me know your thoughts.

Thanks,
Andrew

--000000000000a7c883062f23c534
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,<div dir=3D"auto"><br></div><div dir=3D"auto">I=E2=80=99m looking for=
 feedback on whether there would be project interest / support on me creati=
ng an initial fuzz test suite for some core GRUB functions and then integra=
ting these fuzzers into the OSS-Fuzz project that would run them and automa=
te bug reporting to project owners / maintainers on some predefined periodi=
c basis.</div><div dir=3D"auto"><div dir=3D"auto"><div><a href=3D"https://g=
ithub.com/google/oss-fuzz" target=3D"_blank">https://github.com/google/oss-=
fuzz</a></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Fuzzing h=
elps find program correctness issues like out of bounds accesses, use after=
 free, crashes, etc. that can sometimes be used for malicious purposes.=C2=
=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto">To get a sense of wh=
at a fuzzer suite looks like you could reference an existing project integr=
ated into oss-fuzz like GNUTLS:</div><div><a href=3D"https://gitlab.com/gnu=
tls/gnutls/-/tree/master/fuzz?ref_type=3Dheads" target=3D"_blank">https://g=
itlab.com/gnutls/gnutls/-/tree/master/fuzz?ref_type=3Dheads</a></div><div d=
ir=3D"auto"><br></div><div dir=3D"auto">There is some project setup as well=
 in the oss-fuzz repo similar to:</div><div dir=3D"auto"><div><a href=3D"ht=
tps://github.com/google/oss-fuzz/tree/master/projects/gnutls" target=3D"_bl=
ank">https://github.com/google/oss-fuzz/tree/master/projects/gnutls</a></di=
v><br></div><div dir=3D"auto">If there is favorable feedback I would perfor=
m the following general steps:</div><div dir=3D"auto">1. Identify core GRUB=
 functions to fuzz first (likely those usable in lockdown and seen as most =
likely to be widely used at first, and that are seen as a possible source o=
f untrusted input).</div><div dir=3D"auto">2. In a private fork of GRUB (wi=
th core GRUB maintainers invited):</div><div dir=3D"auto">=C2=A0 a. Get a f=
uzz target added to the build system.</div><div dir=3D"auto">=C2=A0 b. Impl=
ement fuzzers for the core features.</div><div dir=3D"auto">=C2=A0 c. Fix i=
ssues identified by the fuzzers, if any.</div><div dir=3D"auto">=C2=A0 d.=
=C2=A0<span style=3D"font-family:-apple-system,helveticaneue;background-col=
or:rgba(0,0,0,0);border-color:rgb(0,0,0);color:rgb(0,0,0)">Create docs arou=
nd how to build the fuzzers, run them, and locally troubleshoot issues</spa=
n></div><div dir=3D"auto">=C2=A0 =C2=A0e.=C2=A0<span style=3D"font-family:-=
apple-system,helveticaneue;background-color:rgba(0,0,0,0);border-color:rgb(=
0,0,0);color:rgb(0,0,0)">Submit patches to the maintainers and (if not sens=
itive due to uncovered vulnerabilities) to this mailing list for review.</s=
pan></div><div dir=3D"auto">=C2=A0 =C2=A0f. With maintainers support, get t=
he fuzzers merged to GRUB mainline.</div><div dir=3D"auto">3. Open a new pr=
oject request in the oss-fuzz repo following their documentation:</div><div=
 dir=3D"auto">=C2=A0 =C2=A0 =C2=A0a.=C2=A0<div><a href=3D"https://github.co=
m/google/oss-fuzz/blob/master/docs/getting-started/accepting_new_projects.m=
d" target=3D"_blank">https://github.com/google/oss-fuzz/blob/master/docs/ge=
tting-started/accepting_new_projects.md</a></div><div dir=3D"auto">=C2=A0 =
=C2=A0 =C2=A0b.=C2=A0<div><a href=3D"https://google.github.io/oss-fuzz/gett=
ing-started/new-project-guide/">https://google.github.io/oss-fuzz/getting-s=
tarted/new-project-guide/</a></div><div dir=3D"auto">4. If the project appr=
oves I=E2=80=99d be willing to serve as the maintainer of the fuzzing and o=
ss-fuzz components to ensure build failures are corrected and newly identif=
ied issues are worked and triaged.</div><div dir=3D"auto">5. Over time we c=
an work to improve code coverage via the fuzzers.</div><div dir=3D"auto"><b=
r></div><div dir=3D"auto"><br></div><div dir=3D"auto">Pros:</div><div dir=
=3D"auto">1. Increase the code robustness</div><div dir=3D"auto">2. Quickly=
 find robustness issues caused by future changes</div><div dir=3D"auto">Con=
s:</div><div dir=3D"auto">1. Requires up front development to get going- I=
=E2=80=99m happy to do as much of this as I can but it will require support=
 from the busy project maintainers for reviews and such</div><div dir=3D"au=
to">2. Requires staying on top of new fuzz failures prior to the oss-fuzz d=
isclosure deadline (I=E2=80=99m happy to support this as much as I can) - r=
ef=C2=A0<div><a href=3D"https://google.github.io/oss-fuzz/getting-started/b=
ug-disclosure-guidelines/">https://google.github.io/oss-fuzz/getting-starte=
d/bug-disclosure-guidelines/</a></div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Please let me know your thoughts.</di=
v><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"au=
to">Andrew</div></div><div dir=3D"auto"><br></div><div dir=3D"auto"><br></d=
iv></div></div><br></div>

--000000000000a7c883062f23c534--


--===============8922086562823644487==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8922086562823644487==--

