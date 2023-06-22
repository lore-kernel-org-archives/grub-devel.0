Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCJuU-00077s-2f
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 08:59:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCF6T-0003Hq-UJ
 for grub-devel@gnu.org; Thu, 22 Jun 2023 03:51:41 -0400
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCF6R-0001nr-Ta
 for grub-devel@gnu.org; Thu, 22 Jun 2023 03:51:41 -0400
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-25edb2433b8so1002820a91.1
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 00:51:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687420297; x=1690012297;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=j0s4AcP7cfqEIExsEo6ePZAmVdd0eSiBv+H1bsxdM5Q=;
 b=HQWUQDTn3PUJ7oMBF4l5dI7bHOVepkBA0mozeXY7tKig0ucKnyDg3Epm/EWfX4iK8T
 0CQG0JOM2NZBAlVKMQdOZv/j421IyVE1c4aZ54QFyXtjX02j1H2+1M7AQtQB17UXZBTt
 jhwcrk9oyB9yVKK1GIiEl5W6W4QoJSKQAQdi+ihhJoK2yv63dcllX1z3gGoD148H6eTh
 1/vfVMEckkLvICvcw0luU/G54xpHgd6lDMmPvDsQoJxahewYfXa6tXaDK9gzf6wuA5Yk
 JmwSUj/VyC3jh9KurxdwGkxcM4DwwxoVN7rdAzE7iNt0z+jueCeb4dw9bj84P6u0sjPB
 6Wfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687420297; x=1690012297;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=j0s4AcP7cfqEIExsEo6ePZAmVdd0eSiBv+H1bsxdM5Q=;
 b=WcMm+T4EPAMt0W0bQQ60v77JARoXl2JXHu6qU1FIcBU9Zb4wzrcrm/Gj9OQCbzTdO9
 qi5mQrAgsrNchDmkgfpkbzA6ri7yAZ8EHEB1ZK8MJbJbHbRy5BslhNLkBJllBR1G+dG9
 QE4Djb9sP75R2bdY3rl1WdSc5xby3ZGyln6MXATWu/vz2Jt0zpJN6WaxG/uqboT68ek3
 h2LZBe/P2r2ch3ak8r6rm1cofIOIcapu+Wppk+y0L/SCa99zZDP4WSLy7t2smnuIDkmo
 Uj6YikiRosVz1SJC0fdCvUmBd0o4vy6tJVJeTHxNVbqFMlKo7QGz/QSH7v0Qxkb/jDjv
 tyBA==
X-Gm-Message-State: AC+VfDyjtKFvedVdqKQJ1flmXmU05OkG+kwNnuN0j5MrWqPZI0Eov/GL
 wYc01WcmAo4hpqRdzJ+LB56LGLVoOutFh2kAhzIG6v8mVhk=
X-Google-Smtp-Source: ACHHUZ4r7hSKQMert7JPveZoC6XK3iwfWtM3j52O/O7ZxnLKSsXbfaXJMurVNv5x4/iEpZVrDcCXkgw/Jj396zo5k9E=
X-Received: by 2002:a17:90b:4b4c:b0:23b:4bce:97de with SMTP id
 mi12-20020a17090b4b4c00b0023b4bce97demr21136381pjb.4.1687420297094; Thu, 22
 Jun 2023 00:51:37 -0700 (PDT)
MIME-Version: 1.0
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Thu, 22 Jun 2023 09:51:25 +0200
Message-ID: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
Subject: Bad shim signature on kernel loading with patchset from 25.05.2023
 and up
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000652bf505feb32732"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 22 Jun 2023 08:59:31 -0400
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
X-List-Received-Date: Thu, 22 Jun 2023 07:51:42 -0000

--000000000000652bf505feb32732
Content-Type: text/plain; charset="UTF-8"

Hi,
just curious since the patchset from 25.05.2023, I cannot use Secure Boot
on my project anymore. The kernel hash cannot be validated anymore and shim
bails out with bad shim signature.
Any help would be appreciated.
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

--000000000000652bf505feb32732
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div>just curious since the patchset from 25.05.2023, I=
 cannot use Secure Boot on my project anymore. The kernel hash cannot be va=
lidated anymore and shim bails out with bad shim signature.</div><div>Any h=
elp would be appreciated.</div><div>greetings</div><div>tpowa<br clear=3D"a=
ll"><div><br></div><span class=3D"gmail_signature_prefix">-- </span><br><di=
v dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signature">=
<div dir=3D"ltr">Tobias Powalowski<div>Arch Linux Developer &amp; Package M=
aintainer (tpowa)</div><div><a href=3D"http://www.archlinux.org" target=3D"=
_blank">https://www.archlinux.org</a></div><div><a href=3D"mailto:tpowa@arc=
hlinux.org" target=3D"_blank">tpowa@archlinux.org</a></div><div>Archboot De=
veloper</div><div><a href=3D"https://archboot.com" target=3D"_blank">https:=
//archboot.com</a></div><div><br></div><div>St. Martin-Apotheke</div><div>H=
erzog-Georg-Str. 25</div><div>89415 Lauingen</div><div><a href=3D"https://w=
ww.st-martin-apo.de" target=3D"_blank">https://www.st-martin-apo.de</a></di=
v><div><a href=3D"mailto:info@st-martin-apo.de" target=3D"_blank">info@st-m=
artin-apo.de</a></div></div></div></div></div>

--000000000000652bf505feb32732--

