Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCmug-0001ga-DR
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 15:57:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCmue-0001gR-SP
 for grub-devel@gnu.org; Fri, 23 Jun 2023 15:57:44 -0400
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCmuZ-0006x1-6S
 for grub-devel@gnu.org; Fri, 23 Jun 2023 15:57:44 -0400
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-54fd4a7ce25so160173a12.0
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 12:57:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687550257; x=1690142257;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=1lGLy+45GnqwiWNY3q4xa255/A6jjVaTdaoq8bu3IVY=;
 b=rDWMqTKNUtkbH86husigsKOLWtFRmI7+qOu2kgfeaDS4+V2UkMhis6G96/J9Dy0+iX
 E4tEkUGh26VcodGHw0LssilnR57K9SRfXdB/CmzixCOj8eHPLNzcWLEsRJNHJLzRMJp4
 sFDGsy6yScAQYvIJMFEdR40yZ5/ddYtWVoauvuFlOzHiPsKoIzrzhjYFLEmDXglzzKLJ
 kSEKM7its7K60DEcM2rE8B8HO9JyYezbL+O5uecp0ufzXpfkrCUPQsRS0fZlQRyP/ZJO
 UxNvp6XFtmeiKGlm5yLahV9c3ZUrutYmYY5Hi8rx4gKu85bby0MzyJmGgBLDIuMqYR/O
 syLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687550257; x=1690142257;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=1lGLy+45GnqwiWNY3q4xa255/A6jjVaTdaoq8bu3IVY=;
 b=VuEz18o/D4T8Yi6VgF9EiXG3puHJPm9xTatDi8ohvAkFx3ZMoAxdAz0bf13UnmyNIx
 9Dqkd1MFGP8sN/GQW9AiSAGk9nlcyZUNNeNsZuGuIbTrYFSa6Vt1hr9BG54Z4KgF3HUD
 foOzbPEojchC07kx3BUwZk8pzi+Wo4rHLZR93UaWl/b7tZa/vFYR1bgHcOMfr/duHG6J
 MLhzgmoRM5jhZpYxIjano2RxU2vPGsW0w6KJsbuAlvosPkAxQ/tZ4yTYxd4XkKKpVR4o
 s6vbVmSo1KYVtaqCftQ/oStoJj+iz3I+decX6yoHn22OLdgM5oKxKjHy2dRsq3dsWuVV
 ZjiQ==
X-Gm-Message-State: AC+VfDxX140KXalYK7HeeQNB93uEeRgXnfcfVLKZzkpqXL7pi0PoDSfD
 CmUaZYFMkw1ofDpenIkElmokW1sPpbW1VSovc/M=
X-Google-Smtp-Source: ACHHUZ7aciGs/L8D1NJdjrUMX7KcArE+gjhVEUQn7E4e3rqJNX2ZRrqoWaPGubHgnTX5Fz1RSFxf8C+D4LmLgiWpqEQ=
X-Received: by 2002:a17:90b:1b0c:b0:252:b342:a84a with SMTP id
 nu12-20020a17090b1b0c00b00252b342a84amr26135338pjb.0.1687550256863; Fri, 23
 Jun 2023 12:57:36 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <20230623140230.vjk7b72qe32gsi5e@tomti.i.net-space.pl>
 <CAHfPjO9dP4hO24M8qkhZO7w+HvB58RZYak268XZrenSx4jBpeQ@mail.gmail.com>
 <CAMj1kXGhLgXWDBvMDOzxQVqtsdzVUPAKOkeObOuSWpjr8vFgTw@mail.gmail.com>
In-Reply-To: <CAMj1kXGhLgXWDBvMDOzxQVqtsdzVUPAKOkeObOuSWpjr8vFgTw@mail.gmail.com>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Fri, 23 Jun 2023 21:57:25 +0200
Message-ID: <CAHfPjO_EwqrBwz+DZX=pGcGt9rW=2C76qhyEzSWBbZMC0jio1w@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="00000000000099dee405fed16960"
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pg1-x530.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 23 Jun 2023 19:57:45 -0000

--00000000000099dee405fed16960
Content-Type: text/plain; charset="UTF-8"

Hi,
no that patch does not solve the issue for me, still getting shim bad
signature error.
greetings
tpowa
-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de

--00000000000099dee405fed16960
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,</div><div>no that patch does not solve the issue =
for me, still getting shim bad signature error.</div><div>greetings</div><d=
iv>tpowa</div><span class=3D"gmail_signature_prefix">-- </span><br><div dir=
=3D"ltr" class=3D"gmail_signature"><div dir=3D"ltr">Tobias Powalowski<div>A=
rch Linux Developer &amp; Package Maintainer (tpowa)</div><div><a href=3D"h=
ttp://www.archlinux.org" target=3D"_blank">https://www.archlinux.org</a></d=
iv><div><a href=3D"mailto:tpowa@archlinux.org" target=3D"_blank">tpowa@arch=
linux.org</a></div><div>Archboot Developer</div><div><a href=3D"https://arc=
hboot.com" target=3D"_blank">https://archboot.com</a></div><div><br></div><=
div>St. Martin-Apotheke</div><div>Herzog-Georg-Str. 25</div><div>89415 Laui=
ngen</div><div><a href=3D"https://www.st-martin-apo.de" target=3D"_blank">h=
ttps://www.st-martin-apo.de</a></div><div><a href=3D"mailto:info@st-martin-=
apo.de" target=3D"_blank">info@st-martin-apo.de</a></div></div></div></div>

--00000000000099dee405fed16960--

