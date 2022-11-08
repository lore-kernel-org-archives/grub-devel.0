Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osQ0U-0001PO-Ej
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 09:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <szuberskidamian@gmail.com>)
 id 1osLAJ-0004Pa-Ed
 for grub-devel@gnu.org; Tue, 08 Nov 2022 04:45:07 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <szuberskidamian@gmail.com>)
 id 1osLAG-0004h1-Ly
 for grub-devel@gnu.org; Tue, 08 Nov 2022 04:45:07 -0500
Received: by mail-pf1-x435.google.com with SMTP id k15so13331497pfg.2
 for <grub-devel@gnu.org>; Tue, 08 Nov 2022 01:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=llm2g17t8x8Sd5WOw93fhIBJNBrqbgAuw+32s/24rO4=;
 b=csHWjh41j/arWf+MoRd0dSkU4m+DgZubso5rB8DbOjr3cSmAOLsN7dbycavof4i8Cq
 6Qm3RXoLLLt8RxfkZRyAm5HddJH5/7n7VX1oCReVvF22vMelGrvriuaC7C0jFLFJuSmE
 /MYLtgjmLBU0utjd6IKl9w3+xn4ClNLRZSdmMIHeGGJ5RPkzSQHevy+UOHx0ZBaapgmj
 6PMy1210CV9GX60Awm4vyd33YapV1eW03RQf7fsego5NgoW/VrXYW7bqkGkB7h+PN+1b
 J2cJNjmn1yG0c2fxR3jKEb8w+tul0Nh7ZbxAUhd8dFDuGM78UGOR6YU6GMugoMPEiVEE
 DGiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=llm2g17t8x8Sd5WOw93fhIBJNBrqbgAuw+32s/24rO4=;
 b=07eHmqGQf9zanE8Ek9IvqBTh1OQNhrCv+08b7Vmv47TdRXpnA6VgTyYm27N2IyOZyc
 5o1Iy1+ZIO84iVndnzceP6lc/ieNf0pQOBs+IQjdYIsF5iEvBvlbV/RAbpiVUMz1Nt5w
 5dc0dCts9UI2v6knSztbz8xeixactXup7mtf2Hf7H3y2F66ASh5yKshVRuGcb+VGsbMe
 0ysWGoVv/7/lR0cKORLWkTcs+gj3fWfAASa+00HY0r05FGeR2XPOdW3fYficCHYQnBWj
 e6sDLPHjah1N0NIIq7Wg9mXqi/4ljwPK+XXoIicJWh/2dk5AmnsKWvQoYgqH7XDc2vkn
 ba0A==
X-Gm-Message-State: ACrzQf2PqfvtiYuOCcSjxXmmUpEVCJIXXEAtrcl5B9tUT9QZbsI4TKpW
 V544GBooz0kHmGt31i8A9LCSaTxE4XCgCE5n23D70HY0DWw=
X-Google-Smtp-Source: AMsMyM5UwKv2+0bjQOURDS7qZLSjfUS2y0rl+MfcKc+yQ3byAcqJap05KaEB1UboLQIf7NbTHqA5YjCphJ4LSzvncWY=
X-Received: by 2002:a05:6a00:b4f:b0:56d:a232:6da7 with SMTP id
 p15-20020a056a000b4f00b0056da2326da7mr41927208pfo.22.1667900701870; Tue, 08
 Nov 2022 01:45:01 -0800 (PST)
MIME-Version: 1.0
From: Damian Szuberski <szuberskidamian@gmail.com>
Date: Tue, 8 Nov 2022 19:44:50 +1000
Message-ID: <CAJcaKZTyetuW_We8eqffyaQo2bvDkhcSSzGX0BKgDcdFnPZ1pg@mail.gmail.com>
Subject: [PATCH] Correct `GRUB_DISABLE_LINUX_PARTUUID` documentation
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000db109a05ecf264e8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=szuberskidamian@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Nov 2022 09:55:17 -0500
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
X-List-Received-Date: Tue, 08 Nov 2022 09:45:07 -0000

--000000000000db109a05ecf264e8
Content-Type: text/plain; charset="UTF-8"

Signed-off-by: szubersk <szuberskidamian@gmail.com>
---
 docs/grub.texi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git docs/grub.texi docs/grub.texi
index 2d6cd8358..969493577 100644
--- docs/grub.texi
+++ docs/grub.texi
@@ -1671,7 +1671,8 @@ command.
 @end multitable

 Remember, @samp{GRUB_DISABLE_LINUX_PARTUUID} and
@samp{GRUB_DISABLE_LINUX_UUID}
-are also considered to be set to @samp{false} when they are unset.
+are also considered to be set to @samp{true} and @samp{false},
respectively,
+when they are unset.

 @node Shell-like scripting
 @section Writing full configuration files directly
-- 
2.35.1

--000000000000db109a05ecf264e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:verdana,=
sans-serif">Signed-off-by: szubersk &lt;<a href=3D"mailto:szuberskidamian@g=
mail.com">szuberskidamian@gmail.com</a>&gt;<br>---<br>=C2=A0docs/grub.texi =
| 3 ++-<br>=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br><br>diff=
 --git docs/grub.texi docs/grub.texi<br>index 2d6cd8358..969493577 100644<b=
r>--- docs/grub.texi<br>+++ docs/grub.texi<br>@@ -1671,7 +1671,8 @@ command=
.<br>=C2=A0@end multitable<br>=C2=A0<br>=C2=A0Remember, @samp{GRUB_DISABLE_=
LINUX_PARTUUID} and @samp{GRUB_DISABLE_LINUX_UUID}<br>-are also considered =
to be set to @samp{false} when they are unset.<br>+are also considered to b=
e set to @samp{true} and @samp{false}, respectively,<br>+when they are unse=
t.<br>=C2=A0<br>=C2=A0@node Shell-like scripting<br>=C2=A0@section Writing =
full configuration files directly<br>-- <br>2.35.1<br></div><br><div><br></=
div><div><br></div></div>

--000000000000db109a05ecf264e8--

