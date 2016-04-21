Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atEyh-0007qi-JY
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 09:49:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46982)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEyc-0007iE-Lp
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:49:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEyX-0003BJ-3c
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:49:02 -0400
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:35521)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEyW-0003BF-Nd
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:48:57 -0400
Received: by mail-lb0-x235.google.com with SMTP id os9so27338413lbb.2
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 06:48:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=P66XtlGBDCjquECumkM9tNwhP0Rie64CnpA7azfQRKY=;
	b=zCdiZAgjxHPaHXnMDwqiLocCmeNjfimbmor9YEqKG40N/BLVzoSfNVzaWqh8Tulgrm
	tjDhSTN/krXKpJT6rn9kKy6HhgK53ysAzE8mCfIIOuaGFJ2Wbi1SyFEXJ2xIQTcp9WOd
	8dcQWuI4yPPCmHDUbUiKMwk8Ey3Conc7dVEEVFrcydS56LP5S91nynFuDycipH60GUZD
	g+FzA697ixWPI0qP0eJa+Ov611N56pTp1wEuHPqeDUbHXtna1D8jV3ybSW/aJUWKk7S0
	5tyBKxfyEy0aE5ZJ8K3Ju+NimEjTShkRSinp8zZ2H+ZfZWrAC9OTLw2qz3jyPj12Pf0Z
	xoMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=P66XtlGBDCjquECumkM9tNwhP0Rie64CnpA7azfQRKY=;
	b=TxUTOwVdjHDGnNIVeO/Z0VD+JYyxdpXrwfFcyqsC2AokCthKu9IUraRywjn/yffNiS
	O2vYD9aw4Mx5MjoRXnrHrdoL099KbavX6nHlOPtCefOUTGQwhDe9ZONmNWUsBBxJVXrR
	EPJrGtn4gg725aIDhSv7l0uDFZSi+nmd4Jw1JJTRaZvU91YsLvZwNi7pA5ACohSfXvmL
	RKZAKNpnG87R+cWENexvdTRBREvejp1/G+pSBo17cYefPE4qpJNP566idCLc6xAg1vfn
	LjdoEc2F0bdVKAN5jUOA6wn9SG3zWlOlzxpodAxiEVlhbDOb0XnMvB4z3CE/LGsu5Z67
	bgNQ==
X-Gm-Message-State: AOPr4FXYKKLAwd9kK7AIufbVnSxPoc/5CF4KcJBFPUYJ0YglCbNmKPHw63vwAsXm1sIjax41MjAipKSyIpJ8fg==
MIME-Version: 1.0
X-Received: by 10.112.37.10 with SMTP id u10mr5568020lbj.28.1461246535417;
	Thu, 21 Apr 2016 06:48:55 -0700 (PDT)
Received: by 10.114.237.194 with HTTP; Thu, 21 Apr 2016 06:48:55 -0700 (PDT)
Date: Thu, 21 Apr 2016 15:48:55 +0200
Message-ID: <CACsYzEAtqRbwS-EWMzaGy1ERNBoX_sdazZXcs=x437gaK700Yw@mail.gmail.com>
Subject: hdparm --security-unlock with password prompt
From: W K <wmknapik@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11348416ac48170530fef8e6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Apr 2016 13:49:05 -0000

--001a11348416ac48170530fef8e6
Content-Type: text/plain; charset=UTF-8

Hi

I'd like grub to prompt me for a password and unlock my hw encrypted drive.

I found a few threads about it dating back a few years, even a few patches,
but I see the functionality is not there in the most recent grub version
from git. It seems the patch is pretty simple (e.g.
https://www.unixadm.org/software/grub2/0999-ATA-Security-Unlock.patch).

Is there a reason this was not merged ? Can I expect the functionality to
be added in the future ?

Thanks,
WK

--001a11348416ac48170530fef8e6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span style=3D"font-size:12.8px">Hi</span><div style=3D"fo=
nt-size:12.8px"><br></div><div style=3D"font-size:12.8px">I&#39;d like grub=
 to prompt me for a password and unlock my hw encrypted drive.</div><div st=
yle=3D"font-size:12.8px"><br></div><div style=3D"font-size:12.8px">I found =
a few threads about it dating back a few years, even a few patches, but I s=
ee the functionality is not there in the most recent grub version from git.=
 It seems the patch is pretty simple (e.g.=C2=A0<a href=3D"https://www.unix=
adm.org/software/grub2/0999-ATA-Security-Unlock.patch" target=3D"_blank">ht=
tps://www.unixadm.org/software/grub2/0999-ATA-Security-Unlock.patch</a>).</=
div><div style=3D"font-size:12.8px"><br></div><div style=3D"font-size:12.8p=
x">Is there a reason this was not merged ? Can I expect the functionality t=
o be added in the future ?</div><div style=3D"font-size:12.8px"><br></div><=
div style=3D"font-size:12.8px">Thanks,</div><div style=3D"font-size:12.8px"=
>WK</div></div>

--001a11348416ac48170530fef8e6--

