Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d3L6c-0001wR-98
	for mharc-grub-devel@gnu.org; Wed, 26 Apr 2017 07:27:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39329)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d3L6Z-0001ox-4A
	for grub-devel@gnu.org; Wed, 26 Apr 2017 07:27:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d3L6Y-0000q9-0u
	for grub-devel@gnu.org; Wed, 26 Apr 2017 07:27:31 -0400
Received: from mail-yw0-x22c.google.com ([2607:f8b0:4002:c05::22c]:36820)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d3L6X-0000pm-Qu
	for grub-devel@gnu.org; Wed, 26 Apr 2017 07:27:29 -0400
Received: by mail-yw0-x22c.google.com with SMTP id l18so49533255ywh.3
	for <grub-devel@gnu.org>; Wed, 26 Apr 2017 04:27:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=AHD8Jx06B8rOXpK0JDkh9dXISEvMWetgJcM4M4RBIn0=;
	b=U5VcIa3tWjRRfd/MAuet9m9cchiQAiIDCXJjuDdGqPQtGjdgNGvTj9z2lSqX1XjbF3
	iCHZG/liptKtg5xRCLENfjpXbgxE5ii9ob8+dYfdV4bEfgFPhi8lBSVrG9zTI/N9O7rn
	eqrnbtkEGW3g4mkWKS0H/s164/heyujdmRXmmtPtCRl9PjFKHW4qsPk1nwXGaiwLzsOj
	4vvPaZC3pDnX86UzNSrlP6wKZ6A/YRUJ8FIpSurC0Rw5hr0eBsyszfboNqhuHDh1f98v
	dFQNNjPRiiX2JMI3cGKHHTC2fy4Lw9lEgY5VttfN0ATaJXhrAO7NECbl4tv9CCPcQQdA
	vJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=AHD8Jx06B8rOXpK0JDkh9dXISEvMWetgJcM4M4RBIn0=;
	b=q76at+NA+yh5BH6M2ECXTRhW56sKE7GP/kr88dG2jiYY2CqKtz3lHKU4GAHbC72z0E
	7e2qmWfkeectpJFi2Y3ltcZnwgIua7BAP58S6Lc2mkNtZdmsnUC3N7ZBsNLVJbq69Z/q
	yhcEPeX2VMH38VBmTXeYo3bsBzw8oY/Grp74juiVEuuIWY5t1Oav2dBE9fTwlfa/o8na
	lG9koFv26ZIR97RstaHlmEB7S7mQniYtn8WKZSbgQhkovRf10asoSLVQ5XZipzsIw9d0
	AcwbUwykamz8AzAIBAnCtny22GxunxHKBgN9xxsRAVf4Ym4l2/uWQNGxV6fRmJdwRDtr
	tVbg==
X-Gm-Message-State: AN3rC/71/WCXygtuSbjo5rnE628vIDbx26LLIZcdN0dCnzysKfSoQ1Q2
	Zy4/DedrlT1n+2dDBlc3wBxqGqMrx6aR
X-Received: by 10.129.74.212 with SMTP id x203mr13906147ywa.297.1493206048941; 
	Wed, 26 Apr 2017 04:27:28 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 26 Apr 2017 11:27:18 +0000
Message-ID: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
Subject: GRUB 2.02 release
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114d79781fabf5054e1020be
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22c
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
X-List-Received-Date: Wed, 26 Apr 2017 11:27:32 -0000

--001a114d79781fabf5054e1020be
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Hello everyone. GRUB maintainers team is proud to announce GRUB 2.02 that
we have just released. This release contains fixes for bugs uncovered in
2.02~rc2 and updated translations.

Full list of new features since release 2.00 is available in NEWS file.
This includes improvements to GUI system originally introduced several
versions ago. You just need to enable gfxmenu. We also introduced new
platforms like arm, arm64, Xen and improved coreboot support.

We would like to thank all the people who have contributed to the project.

The tarball is available at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz
and signature at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz.sig

Release is signed with the following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209

It's also available as a signed tag grub-2.02 in official git repository.

If you don't have xz support alternatively you may consider files
http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz and signature at
http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz.sig

If you want a binary version for windows (i386-pc, i386-efi and x86_64-efi
flavours) it=E2=80=99s available under
http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip
and signature at
http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip.sig
-----BEGIN PGP SIGNATURE-----

iHUEAREKAB0WIQTlPUl/P6Qq2Mm00eg1qTt06C5CCQUCWQCDFgAKCRA1qTt06C5C
CZ+SAP0bKc6USuTTg4g34K3f/BqAkbt+UMpRBIxJQyagWHOi4wD9HVRW82RcoFab
X/EMfBOdn+9geZI2NCYLrFSIWg8vU3I=3D
=3Dby2N
-----END PGP SIGNATURE-----

--001a114d79781fabf5054e1020be
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>-----BEGIN PGP SIGNED MESSAGE-----</div><div>Hash: SH=
A512</div><div><br></div><div>Hello everyone. GRUB maintainers team is prou=
d to announce GRUB 2.02 that we have just released. This release contains f=
ixes for bugs uncovered in 2.02~rc2 and updated translations.</div><div><br=
></div><div>Full list of new features since release 2.00 is available in NE=
WS file. This includes improvements to GUI system originally introduced sev=
eral versions ago. You just need to enable gfxmenu. We also introduced new =
platforms like arm, arm64, Xen and improved coreboot support.</div><div><br=
></div><div>We would like to thank all the people who have contributed to t=
he project.</div><div><br></div><div>The tarball is available at <a href=3D=
"http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz">http://ftp.gnu.org/gnu/grub/=
grub-2.02.tar.xz</a> and signature at <a href=3D"http://ftp.gnu.org/gnu/gru=
b/grub-2.02.tar.xz.sig">http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz.sig</a=
></div><div><br></div><div>Release is signed with the following fingerprint=
:</div><div>=C2=A0E53D 497F 3FA4 2AD8 C9B4 =C2=A0D1E8 35A9 3B74 E82E 4209</=
div><div><br></div><div>It&#39;s also available as a signed tag grub-2.02 i=
n official git repository.</div><div><br></div><div>If you don&#39;t have x=
z support alternatively you may consider files</div><div><a href=3D"http://=
ftp.gnu.org/gnu/grub/grub-2.02.tar.gz">http://ftp.gnu.org/gnu/grub/grub-2.0=
2.tar.gz</a> and signature at <a href=3D"http://ftp.gnu.org/gnu/grub/grub-2=
.02.tar.gz.sig">http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz.sig</a></div><=
div><br></div><div>If you want a binary version for windows (i386-pc, i386-=
efi and x86_64-efi flavours) it=E2=80=99s available under <a href=3D"http:/=
/ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip">http://ftp.gnu.org/gnu/gru=
b/grub-2.02-for-windows.zip</a></div><div>and signature at</div><div><a hre=
f=3D"http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip.sig">http://ftp.=
gnu.org/gnu/grub/grub-2.02-for-windows.zip.sig</a></div><div>-----BEGIN PGP=
 SIGNATURE-----</div><div><br></div><div>iHUEAREKAB0WIQTlPUl/P6Qq2Mm00eg1qT=
t06C5CCQUCWQCDFgAKCRA1qTt06C5C</div><div>CZ+SAP0bKc6USuTTg4g34K3f/BqAkbt+UM=
pRBIxJQyagWHOi4wD9HVRW82RcoFab</div><div>X/EMfBOdn+9geZI2NCYLrFSIWg8vU3I=3D=
</div><div>=3Dby2N</div><div>-----END PGP SIGNATURE-----</div></div>

--001a114d79781fabf5054e1020be--

