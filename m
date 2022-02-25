Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNk3X-0006wM-E4
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 18:31:23 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nNk3T-0006uz-NC
 for grub-devel@gnu.org; Fri, 25 Feb 2022 18:31:19 -0500
Received: from [2a00:1450:4864:20::432] (port=33444
 helo=mail-wr1-x432.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nNk3R-0002il-QF
 for grub-devel@gnu.org; Fri, 25 Feb 2022 18:31:19 -0500
Received: by mail-wr1-x432.google.com with SMTP id j17so6683459wrc.0
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 15:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=YwldvZszgBq/zOHzunjzoGOwTWnKAKZsxuDgeVYGAb0=;
 b=IsibYzrX4ojlqvUXRWVNAVMqY1M32xH8TI8dKMsc8A2/nbHns2F9Yd5c4TE0Iv9Ffm
 LTaakvuDL5Z23NchL+XUxQVLg699ZROhJl/+C+TwdJmXcLeIDjPhkhjnZgh4ec8PwCpK
 dBDNS/QpJXGXSmEdqKvbhfVHmrASkwbL1Me4tEkH3euL9liVEfTpYFWsOK4FjGY5fIq8
 zsaBDYNl1H67bXyzzrtNY7OlaD/BRJ25h8zj9vmyLB2P6KGt8A+Y+MNmQVmvhWDqDMjc
 JLlh9D1aq6R3/jzS2gnfzMOzep6f4FJrjirgrPTGDhJkJnIvgDqGJlTdYAcw1L77ZrUB
 V+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=YwldvZszgBq/zOHzunjzoGOwTWnKAKZsxuDgeVYGAb0=;
 b=HAO7Sy5SCpfSd+OmZeekG6rtJ6AudUuHC0Wrf272HxtezswX3+Hm0PXhUQ6NuXZlB8
 Icj8/96eQb+Ez9SoyLdptd71jG+/SDnnYDqA2z/wrN02vGXOsY4lztYcHCNlYoQGsMpp
 3ub3/MGI6vo8w+VBjJ4ZeASCSqC4W8IilGNPx0PBmQxGdLPB+91vNQPMCJnvSEiWB6f2
 a5cl9P+nPWmAEcf7PS83R+WO5f1vU+VY0uUqJLmJK1TbgLXu9qU1rrit2Rrg4Zp3HkRN
 Y0PvK2AMx5yYNRl+G12aGl1iKAf6uCvc0EDKKi6GmA/j4GZ0fg+lJcDynjaZ3/UwKfuQ
 Onbw==
X-Gm-Message-State: AOAM530jklz+YY7yukM9N9nclfTfivDawam7aZheYxbSiyFeA6PYgHz+
 IJYo7mOzRiip5bvKuk3+LwsPPGE+YRD6j44tQ1kIBYSXYwS3KA==
X-Google-Smtp-Source: ABdhPJwNzWyBfh33zXMNhGRVYgUtAWXT1i4jATgZs4wB1FPJuxml6FDA4r1HwVuYDuE/6qhvY3wbKklLKaBd0DbwGek=
X-Received: by 2002:a5d:4c83:0:b0:1ed:e255:2c5 with SMTP id
 z3-20020a5d4c83000000b001ede25502c5mr7717405wrs.649.1645831873398; Fri, 25
 Feb 2022 15:31:13 -0800 (PST)
MIME-Version: 1.0
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 25 Feb 2022 16:31:02 -0700
Message-ID: <CAANLjFqHOKWZWdtjwgAs0aq2hmU5bHWRJy2-mL2uusnXxuPdtw@mail.gmail.com>
Subject: GRUB PXE not requesting formatted configs automatically
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000002ca2a505d8e0184c"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::432
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=robert@leblancnet.us; helo=mail-wr1-x432.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, PDS_HP_HELO_NORDNS=0.659,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 25 Feb 2022 23:31:19 -0000

--0000000000002ca2a505d8e0184c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I've been struggling with getting GRUB PXE to request the automatic list of
config files, but nothing is working (I'm sniffing the network traffic). I
can get GRUB to load the config just fine if I specify
```
configfile (tftp,192.168.100.10)/grub.cfg/$net_pxe_mac
```
in an embedded config file. I'm using proxyDHCP so I have to embed the
target here instead of leveraging $net_default_server or
$net_pxe_next_server which have the DHCP server listed.

After grub loads the modules from TFTP, it immediately jumps to loading
`/boot/grub/grub.cfg` and not the list specified in the documentation [1]
as
```
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-7726a678-7fc0-4853-a4f6-c85ac36a120a
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-52-54-00-ec-33-81
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000082
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00008
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A0000
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A0
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0
=E2=80=98(FWPATH)=E2=80=99/grub.cfg
```
According to a comment in `main.c`, it appears that it only tries this code
path when entering normal mode from rescue mode. I've tried typing `normal`
from the GRUB command line without any luck. I've set `debug=3Dall` and I
don't get any messages from `net.c` and only `disk.c` saying that `Opening
'tftp,192.168.100.10' failed`.

I'm at a loss here and hope someone can shed some light since my searching
is turning up empty.

Thank you,
Robert LeBlanc

[1] https://www.gnu.org/software/grub/manual/grub/grub.html#Network
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

--0000000000002ca2a505d8e0184c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;ve been struggling with getting GRUB PXE to request =
the automatic list of config files, but nothing is working (I&#39;m sniffin=
g the network traffic). I can get GRUB to load the config just fine if I sp=
ecify<br>```<div>configfile (tftp,192.168.100.10)/grub.cfg/$net_pxe_mac</di=
v><div>```</div><div>in an embedded=C2=A0config file. I&#39;m using proxyDH=
CP so I have to embed the target here instead of leveraging=C2=A0$net_defau=
lt_server or $net_pxe_next_server which have the DHCP server listed.</div><=
div><br></div><div>After grub loads the modules from TFTP, it immediately=
=C2=A0jumps to loading `/boot/grub/grub.cfg` and not the list specified in =
the documentation [1] as=C2=A0<br>```</div><div>=E2=80=98(FWPATH)=E2=80=99/=
grub.cfg-7726a678-7fc0-4853-a4f6-c85ac36a120a<br>=E2=80=98(FWPATH)=E2=80=99=
/grub.cfg-52-54-00-ec-33-81<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000082=
<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00008<br>=E2=80=98(FWPATH)=E2=80=
=99/grub.cfg-0A0000<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000<br>=E2=80=
=98(FWPATH)=E2=80=99/grub.cfg-0A00<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0=
A0<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A<br>=E2=80=98(FWPATH)=E2=80=99/=
grub.cfg-0<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg<br></div><div>```</div><d=
iv>According to a comment in `main.c`, it appears that it only tries this c=
ode path when entering normal mode from rescue mode. I&#39;ve tried typing =
`normal` from the GRUB command line without any luck. I&#39;ve set `debug=
=3Dall` and I don&#39;t get any messages from `net.c` and only `disk.c` say=
ing that `Opening &#39;tftp,192.168.100.10&#39; failed`.</div><div><br></di=
v><div>I&#39;m at a loss here and hope someone can shed some light since my=
 searching is turning up empty.</div><div><br></div><div>Thank you,</div><d=
iv>Robert LeBlanc</div><div><br></div><div>[1]=C2=A0<a href=3D"https://www.=
gnu.org/software/grub/manual/grub/grub.html#Network">https://www.gnu.org/so=
ftware/grub/manual/grub/grub.html#Network</a><br clear=3D"all"><div><div di=
r=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signature">----=
------------<br>Robert LeBlanc<br>PGP Fingerprint 79A2 9CA4 6CC4 45DD A904 =
=C2=A0C70E E654 3BB2 FA62 B9F1</div></div></div></div>

--0000000000002ca2a505d8e0184c--

