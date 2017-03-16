Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1coMjp-0005Ko-Th
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 00:10:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1coMjn-0005JL-EF
	for grub-devel@gnu.org; Thu, 16 Mar 2017 00:10:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1coMjm-0004SR-Cb
	for grub-devel@gnu.org; Thu, 16 Mar 2017 00:10:07 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:34415)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1coMjm-0004Rj-7h
	for grub-devel@gnu.org; Thu, 16 Mar 2017 00:10:06 -0400
Received: by mail-yw0-x241.google.com with SMTP id o4so3455765ywd.1
	for <grub-devel@gnu.org>; Wed, 15 Mar 2017 21:10:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=D6ELIKosgZB1hVqbk8lSxWMe1eyLImlXQKmwdkNnmGU=;
	b=FbS3nJ1hrW1s/q2mjDAmbNUJ723c2j78OB4ldHUozuyk2VWwiiCVmYcybuTbGCGuIf
	1bMVNNQQ1UBWN3w4XHYE+cXoKw6KUSdp4CXlaIzaX6Gm3soZo+EFvWM/KmEHashORVzM
	w6GEtKZ9zfcWzrm3FoIUKxlFmIUfXT0cVd2GpAC7L3AfO0w04Xhis1evnwB3nV8KpeIw
	fzoIfwcjN4Y/yZWMq12UkIafQdgyxqL3sCG9sM5QF9S9rmG0/18jX6Ah6iwA5wMcyVVm
	SP2qSJ3d8UOxPlBAASw0MTgM1Nl1byo+R8pfq1/SCWXaPoKUnwz2L+VTFiOdXNKdO8ca
	IGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=D6ELIKosgZB1hVqbk8lSxWMe1eyLImlXQKmwdkNnmGU=;
	b=dyPwX2xbiFzwRyUs1OlpfQqvGtFwc6JHyronzhMkXWZKjrd79ciVA91Pb5By1tBZZL
	CUAxNLFS7oO4LJf9T69T0LA0ONynTDxgdM2SW+wgFJProWn02Sw1yfA7di4EsX2BiV68
	M8qZuYiWtpZyz2z4vT5CqC+Jck6mCbwnLt3vi+okDcQQT3WmTdqwG1Ig+L8mXJPOukNR
	olEcpJE8YZDJigFpXb4dOlExd2WeGw2mABR8EuYJyhsI7RyigdmlNAq59mOGR5xWJiN2
	/5XZ9GvBG5xk92b+gf3x/tj1fm1TuqR1YjyWHJdY4egvXlSQOE6FszPlTfNiFWJJUyIN
	9qDw==
X-Gm-Message-State: AFeK/H3yVfAuTZiFO8a3GCcL+LkpCD1MR25lMOQUTY0aQx2VecPlRNbR4qe4Fi/MNvQfgO/PFeZZZ/bqms3vaQ==
X-Received: by 10.129.163.139 with SMTP id a133mr5766843ywh.28.1489637405057; 
	Wed, 15 Mar 2017 21:10:05 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 16 Mar 2017 04:09:54 +0000
Message-ID: <CAEaD8JNxkEdzFeid7Cec6D9L49u9cTUge_QJfMrzTB-ya6erXA@mail.gmail.com>
Subject: GRUB 2.02~rc2 release candidate
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c1295a25f6773054ad13c5c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Thu, 16 Mar 2017 04:10:08 -0000

--94eb2c1295a25f6773054ad13c5c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Hello everyone. GRUB maintainers team is proud to announce 2.02~rc2 that we
have just released. This release contains a lot of fixes for bugs uncovered
in 2.02~rc1 and updated translations.

At this point we don't do any non-critical commits and we aim to release in
2 weeks.

We would like to thank all the people who have contributed to the project.

The tarball is available at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz.sig

Release is signed with the following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209

It's also available as a signed tag grub-2.02-rc2 in official git
repository.

If you don't have xz support alternatively you may consider files
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz.sig

If you want a binary version for windows (i386-pc, i386-efi and x86_64-efi
flavours) it=E2=80=99s available under
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2-for-windows.zip
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc2-for-windows.zip.sig

-----BEGIN PGP SIGNATURE-----

iHUEAREKAB0WIQTlPUl/P6Qq2Mm00eg1qTt06C5CCQUCWMoPxwAKCRA1qTt06C5C
CW6lAP48Ix88kMBvzaUtjkRkSRKdxOcjV/4geU2UOfqLGZVuAAD8CXkbg9LwJBMw
CWVfEcfdHP+nXlNYEML74GK18l5OLx4=3D
=3Da0HM
-----END PGP SIGNATURE-----

--94eb2c1295a25f6773054ad13c5c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>-----BEGIN PGP SIGNED MESSAGE-----</div><div>Hash: SH=
A512</div><div><br></div><div>Hello everyone. GRUB maintainers team is prou=
d to announce 2.02~rc2 that we have just released. This release contains a =
lot of fixes for bugs uncovered in 2.02~rc1 and updated translations.</div>=
<div><br></div><div>At this point we don&#39;t do any non-critical commits =
and we aim to release in 2 weeks.</div><div><br></div><div>We would like to=
 thank all the people who have contributed to the project.</div><div><br></=
div><div>The tarball is available at <a href=3D"http://alpha.gnu.org/gnu/gr=
ub/grub-2.02~rc2.tar.xz">http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz=
</a> and signature at <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~rc=
2.tar.xz.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz.sig</a></d=
iv><div><br></div><div>Release is signed with the following fingerprint:</d=
iv><div>=C2=A0E53D 497F 3FA4 2AD8 C9B4 =C2=A0D1E8 35A9 3B74 E82E 4209</div>=
<div><br></div><div>It&#39;s also available as a signed tag grub-2.02-rc2 i=
n official git repository.</div><div><br></div><div>If you don&#39;t have x=
z support alternatively you may consider files</div><div><a href=3D"http://=
alpha.gnu.org/gnu/grub/grub-2.02~rc2.tar.xz">http://alpha.gnu.org/gnu/grub/=
grub-2.02~rc2.tar.xz</a> and signature at <a href=3D"http://alpha.gnu.org/g=
nu/grub/grub-2.02~rc2.tar.xz.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~r=
c2.tar.xz.sig</a></div><div><br></div><div>If you want a binary version for=
 windows (i386-pc, i386-efi and x86_64-efi flavours) it=E2=80=99s available=
 under <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~rc2-for-windows.z=
ip">http://alpha.gnu.org/gnu/grub/grub-2.02~rc2-for-windows.zip</a></div><d=
iv>and signature at</div><div><a href=3D"http://alpha.gnu.org/gnu/grub/grub=
-2.02~rc2-for-windows.zip.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~rc2-=
for-windows.zip.sig</a></div><div><br></div><div>-----BEGIN PGP SIGNATURE--=
---</div><div><br></div><div>iHUEAREKAB0WIQTlPUl/P6Qq2Mm00eg1qTt06C5CCQUCWM=
oPxwAKCRA1qTt06C5C</div><div>CW6lAP48Ix88kMBvzaUtjkRkSRKdxOcjV/4geU2UOfqLGZ=
VuAAD8CXkbg9LwJBMw</div><div>CWVfEcfdHP+nXlNYEML74GK18l5OLx4=3D</div><div>=
=3Da0HM</div><div>-----END PGP SIGNATURE-----</div><div><br></div></div>

--94eb2c1295a25f6773054ad13c5c--

