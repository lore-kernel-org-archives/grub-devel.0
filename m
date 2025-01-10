Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C6DAE77188
	for <grub-devel@archiver.kernel.org>; Fri, 10 Jan 2025 12:50:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tWETG-0002ar-8j; Fri, 10 Jan 2025 07:50:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sumeet4linux@gmail.com>)
 id 1tWESy-0002OJ-PL
 for grub-devel@gnu.org; Fri, 10 Jan 2025 07:50:23 -0500
Received: from mail-yb1-xb34.google.com ([2607:f8b0:4864:20::b34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sumeet4linux@gmail.com>)
 id 1tWESv-0000Xs-Qj
 for grub-devel@gnu.org; Fri, 10 Jan 2025 07:50:19 -0500
Received: by mail-yb1-xb34.google.com with SMTP id
 3f1490d57ef6-e54bd61e793so3307967276.2
 for <grub-devel@gnu.org>; Fri, 10 Jan 2025 04:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736513415; x=1737118215; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Ea9F8lhcADnuZ6Slj5LYcOZ1TiQ5lAeG1fpHk4OtDdc=;
 b=e47b7sDpS1EAwiQhh0NfGM8+PBRTfqfdKnOMy6dlbYBX+iyC4+nC2ThhoXqruk+xsl
 szdpD2HChOffkZZkhd3L3mGn4uCKmqo7uVPcEet+dWQIaikkDuN5RhIKE9z9+JM62de9
 vbBt7UNcn1bwzEqntgYEulyf6g46N3jJ15K84r8mb+sklcLSea3PIeX89Jh21xprTduU
 JfJ6SyDTMp/tntulakJS1t5ciBgfgkVcIwDPIOd0EllVsvgmGHZvEUJABR8KsuJjsiYo
 UfA9k1G0/jscz4dk8plE9C3zMP9OKjIRCt4XbvKixz5CmNHFNwCxZkAcxWMNJrUkFDxL
 mz/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736513415; x=1737118215;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ea9F8lhcADnuZ6Slj5LYcOZ1TiQ5lAeG1fpHk4OtDdc=;
 b=H8hsLIfRUfrFL/+BJTNa1xQVsldDlJJrrOb36X0kr7/Sq3Y7H3s8lEHVHhLaUj7Oxs
 TnTCEF2a7Aq546MNCpZdCFJ4e2ncsPkPPE1ta3DEpRWr9oBfQijwZVdkzJfVR5Wcw3QW
 6aYnNLoIohpnz7GGl49xXzOceENd5VcbLx1mNWcNrTeHKpTV8oFEdCznEby3LBSiX9qc
 iPmZDAYKIsLTEeuX1faDEoMHcRXxbO+84PYE2hqWZ5zqQXUaRa0RchXAmKlu6PbG6RAE
 YjKy9/iRdxQYBFvp9dW4TBarJYzM9viYQOkcnAk5l7U5NELwdYib5XIU720Uhh89L6q6
 caww==
X-Gm-Message-State: AOJu0Yw+s2A3lyhJ4nKd/mm46CotvK5ve7VZDBqjFHgnlTbu4/31I3Q3
 fMGMbRzrAgd2+jEnvJV5NKjG0usupCgEI3gFdOEh6kWrtG03GTTThJ+2MwQM8WZVUWax1AcQ+5t
 96kla+5hE5ou8Bu4yuQq5p/WHeVBZYpMU
X-Gm-Gg: ASbGncvImQSCwPY8ko0xTYBlVcR02pDxbn7YV3bKD9yZX/xW8BAUM5xLhPmI0jEonwV
 7Hw6l7I+1tOkPpg4toiHFfoKOeOav81oySFCeNVaJl3P6GXLCETw=
X-Google-Smtp-Source: AGHT+IG8odUrAxjaOz+voGcqBG3oS2dQBtNVkRPah6165QngRVnjigUH9SqIMVNxtW+oRQn+Qr5DJeroonEdHRXEtQc=
X-Received: by 2002:a05:690c:62ca:b0:6e2:ada7:ab3e with SMTP id
 00721157ae682-6f5312a2f5fmr85008197b3.30.1736513414906; Fri, 10 Jan 2025
 04:50:14 -0800 (PST)
MIME-Version: 1.0
From: "Sumeet R.P." <sumeet4linux@gmail.com>
Date: Fri, 10 Jan 2025 18:20:03 +0530
X-Gm-Features: AbW1kvb1nWYv-KgFL27s-aO0PmSmjEY2Flvw4SX4c7c2vhSB4YMt0Huu6RDUmyw
Message-ID: <CAJ9orWTUgsmROJHhggCJapk0FN44qTKZbhW=nYbbOAg9BOd+Kg@mail.gmail.com>
Subject: latest grub2 compilation error for syminfo.lst
To: grub-devel@gnu.org, adhamilt@gmail.com
Cc: daniel.kiper@oracle.com, xxc3ncoredxx@gmail.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=sumeet4linux@gmail.com; helo=mail-yb1-xb34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============0140504400978680791=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0140504400978680791==
Content-Type: multipart/alternative; boundary="0000000000003e4d9b062b5989ff"

--0000000000003e4d9b062b5989ff
Content-Type: text/plain; charset="UTF-8"

Hi,

I got the latest grub code in tar file from
https://git.savannah.gnu.org/cgit/grub.git/snapshot/grub-2.12.tar.gz  and
after untarring it, I am facing compilation error as below while running
"make" command (as mentioned in [3]).

Followed below steps to compile the grub2 latest code.
[1] ./autogen.sh
[2] ./configure --with-platform=efi
[3] make

....
 gcry_twofish.marker gcry_whirlpool.marker; do \
  b=`basename $pp .marker`; \
  if grep 'VIDEO_LIST_MARKER' $pp >/dev/null 2>&1; then \
    echo $b; \
  fi; \
done) | sort -u > video.lst
cp lib/libgcrypt-grub/cipher/crypto.lst crypto.lst
*make[3]: *** No rule to make target '../grub-core/extra_deps.lst', needed
by 'syminfo.lst'.  Stop.*
make[3]: Leaving directory '/home/sumeet/grub-2.12/grub-core'
make[2]: *** [Makefile:28855: all] Error 2
make[2]: Leaving directory '/home/sumeet/grub-2.12/grub-core'
make[1]: *** [Makefile:12131: all-recursive] Error 1
make[1]: Leaving directory '/home/sumeet/grub-2.12'
make: *** [Makefile:3958: all] Error 2

I did try this available patch
https://git.savannah.gnu.org/cgit/grub.git/commit/conf/Makefile.extra-dist?id=b835601c7639ed1890f2d3db91900a8506011a8e
 at https://savannah.gnu.org/bugs/index.php?65065 , but it didn't help to
fix this compilation error.

Any input or suggestion to address this would be helpful.

Regards,
Sumeet.

--0000000000003e4d9b062b5989ff
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi<span style=3D"color:rgb(51,51,51);font-family:monospace=
;font-size:13.3333px;white-space:pre">,</span><div><br><div>I got the lates=
t grub code in tar file from=C2=A0<a href=3D"https://git.savannah.gnu.org/c=
git/grub.git/snapshot/grub-2.12.tar.gz">https://git.savannah.gnu.org/cgit/g=
rub.git/snapshot/grub-2.12.tar.gz</a>=C2=A0 and after untarring it, I am fa=
cing compilation error as below while running &quot;make&quot; command (as =
mentioned in [3]).</div><div><br></div><div>Followed below steps to compile=
 the grub2 latest code.=C2=A0</div><div>[1] ./autogen.sh=C2=A0</div><div>[2=
]=C2=A0./configure --with-platform=3Defi=C2=A0</div><div>[3] make=C2=A0</di=
v><div><br></div><div>....</div><div>=C2=A0gcry_twofish.marker gcry_whirlpo=
ol.marker; do \<br>=C2=A0 b=3D`basename $pp .marker`; \<br>=C2=A0 if grep &=
#39;VIDEO_LIST_MARKER&#39; $pp &gt;/dev/null 2&gt;&amp;1; then \<br>=C2=A0 =
=C2=A0 echo $b; \<br>=C2=A0 fi; \<br>done) | sort -u &gt; video.lst<br>cp l=
ib/libgcrypt-grub/cipher/crypto.lst crypto.lst<br><b>make[3]: *** No rule t=
o make target &#39;../grub-core/extra_deps.lst&#39;, needed by &#39;syminfo=
.lst&#39;.=C2=A0 Stop.</b><br>make[3]: Leaving directory &#39;/home/sumeet/=
grub-2.12/grub-core&#39;<br>make[2]: *** [Makefile:28855: all] Error 2<br>m=
ake[2]: Leaving directory &#39;/home/sumeet/grub-2.12/grub-core&#39;<br>mak=
e[1]: *** [Makefile:12131: all-recursive] Error 1<br>make[1]: Leaving direc=
tory &#39;/home/sumeet/grub-2.12&#39;<br>make: *** [Makefile:3958: all] Err=
or 2<br></div><div><br></div></div><div>I did try this available patch=C2=
=A0 <a href=3D"https://git.savannah.gnu.org/cgit/grub.git/commit/conf/Makef=
ile.extra-dist?id=3Db835601c7639ed1890f2d3db91900a8506011a8e">https://git.s=
avannah.gnu.org/cgit/grub.git/commit/conf/Makefile.extra-dist?id=3Db835601c=
7639ed1890f2d3db91900a8506011a8e</a>=C2=A0 =C2=A0at <a href=3D"https://sava=
nnah.gnu.org/bugs/index.php?65065">https://savannah.gnu.org/bugs/index.php?=
65065</a> , but it didn&#39;t help to fix this compilation error.=C2=A0</di=
v><div><br></div><div>Any input or suggestion to address this would be help=
ful.=C2=A0</div><div><br></div><div>Regards,</div><div>Sumeet.=C2=A0</div><=
/div>

--0000000000003e4d9b062b5989ff--


--===============0140504400978680791==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0140504400978680791==--

