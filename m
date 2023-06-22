Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCI1I-0002tx-Tw
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 06:58:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCI1H-0002tk-Pl
 for grub-devel@gnu.org; Thu, 22 Jun 2023 06:58:31 -0400
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCI1G-0006J9-3R
 for grub-devel@gnu.org; Thu, 22 Jun 2023 06:58:31 -0400
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-1b52418c25bso12232695ad.0
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 03:58:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687431508; x=1690023508;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Yj7ZKywkWmKreBMH8fJFKdBmvxmcNBGjoB93/N7WeHk=;
 b=jCrUOSZpaQsbkg6rtKgppBc9G2YpL4R23qoDbwQTpIMgoGPjcY+fa18054I3cadiHn
 o8Zh4Wi/rLRX/xEHhj26c2B03odRZMZ+kb5dgiASHgM93avtSSSAlsMUjbwLoXjISPIt
 yBjsGn5toqc/jcfRzF43uO6rNHY7PVSHzQY8Zydy1c5XYdnBT2RJTqNa7Er2KdYPQS9v
 GmuZHEc0EbSg5b82CZm+vmw0Hla3kVcDI1uDgipfmoeJ+CfGwK96sef+w8h64GyRGQDj
 mPeNpPlO9pkzhVyKq8F9oJ7idj33F2btuGTuehTYkcoJpJhqovEtdCfWU97x9rmuv/53
 ajrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687431508; x=1690023508;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Yj7ZKywkWmKreBMH8fJFKdBmvxmcNBGjoB93/N7WeHk=;
 b=ZRFacDGO75NkFwml9r89ifEHPfHWvkdVeHr4JBAcMudItquvzw5ThospHw8D9v3DR0
 /gv6DrbyTdo/gMlTMOEzvWkDu8XweF6VVUed/3w6TmOSSFdyXOpsGfvuTjNrA1RN3dHk
 rM6kOPYbu7vxcTx1j0CJ9UDmb1XJ/zh3af7wdo1bQRlIc8H9aprGtO0z0nXwFWGaA2iS
 LV6HSllsd4U0Qi3le3qdjHq+261RsxRj0uAecr3iz8fAz52ZpGlyZlptxlqf78RWqrYb
 3Zv4zexP0mdCp86Z084Ye0pbH8nNvXuAuGmwA1xRUrBhU/SRM0SQq5Joo48DXX+/14Vn
 Jf5Q==
X-Gm-Message-State: AC+VfDwk5n2ZCgT2yv3MCETwDyxaQaC6lcDL4AEO4FlgLJnkhxYiTkJX
 YAohjXx1hqVYOVsil22e7V1H0V9nIBeJZzzzfi4i8ZlmhvW4tw==
X-Google-Smtp-Source: ACHHUZ62S5OCUXXpJM2CGg60YeZi9vqm7JuL0z+n7ruImCuKSxX9iWVQqFzAJjCfJCIqN9uMxAiCH3JHUrAKy19mE0g=
X-Received: by 2002:a17:903:1246:b0:1b3:d8ac:8db3 with SMTP id
 u6-20020a170903124600b001b3d8ac8db3mr22231917plh.6.1687431508217; Thu, 22 Jun
 2023 03:58:28 -0700 (PDT)
MIME-Version: 1.0
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Thu, 22 Jun 2023 12:58:16 +0200
Message-ID: <CAHfPjO95_Cbame-xyGcQgFWwsWMdsmh+7itTWoZ70DvBOUBM1A@mail.gmail.com>
Subject: Bad shim signature on kernel loading with patchset from 25.05.2023
 and up
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000a1561a05feb5c32c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pl1-x635.google.com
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
X-List-Received-Date: Thu, 22 Jun 2023 10:58:32 -0000

--000000000000a1561a05feb5c32c
Content-Type: text/plain; charset="UTF-8"

Hi ,

I tackled it down to this commit:
https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
starting with this commit shim verification fails for kernel hash with bad
shim verification and makes Secure Boot impossible.
Hope you find a quick solution for fixing this serious breakage.

greetings
tpowa

-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

--000000000000a1561a05feb5c32c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi ,</div><div><br></div><div>I tackled it down to th=
is commit:</div><a href=3D"https://git.savannah.gnu.org/cgit/grub.git/commi=
t/?id=3D6a080b9cde0be5d08b71daf17a806067e32fc13f" target=3D"_blank">https:/=
/git.savannah.gnu.org/cgit/grub.git/commit/?id=3D6a080b9cde0be5d08b71daf17a=
806067e32fc13f</a><br><div>starting with this commit shim verification fail=
s for kernel hash with bad shim verification and makes Secure Boot impossib=
le.</div><div>Hope you find a quick solution for fixing this serious breaka=
ge.</div><div><br></div><div>greetings</div><div>tpowa</div><div><br></div>=
<span class=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=
=3D"gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr">To=
bias Powalowski<div>Arch Linux Developer &amp; Package Maintainer (tpowa)</=
div><div><a href=3D"http://www.archlinux.org" target=3D"_blank">https://www=
.archlinux.org</a></div><div><a href=3D"mailto:tpowa@archlinux.org" target=
=3D"_blank">tpowa@archlinux.org</a></div><div>Archboot Developer</div><div>=
<a href=3D"https://archboot.com" target=3D"_blank">https://archboot.com</a>=
</div><div><br></div></div></div></div>

--000000000000a1561a05feb5c32c--

