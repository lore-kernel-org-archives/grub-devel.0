Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZuaA-0004HS-BG
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2017 02:16:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46255)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZua7-0004H5-OX
	for grub-devel@gnu.org; Sat, 04 Feb 2017 02:16:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZua6-00085r-AZ
	for grub-devel@gnu.org; Sat, 04 Feb 2017 02:16:23 -0500
Received: from mail-vk0-x22b.google.com ([2607:f8b0:400c:c05::22b]:34702)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cZua6-00085P-4u
	for grub-devel@gnu.org; Sat, 04 Feb 2017 02:16:22 -0500
Received: by mail-vk0-x22b.google.com with SMTP id r136so27356706vke.1
	for <grub-devel@gnu.org>; Fri, 03 Feb 2017 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=rCVyUOBVA7yqRV/LTDgHkKdzhOgcOrDvk5aQeSuBwn8=;
	b=jHiAEQo8bkyqqL/xKe1VrNb2bhuuSqi69CSjbB1DA89wqkwm4cVNRu5Sfh8ePnAHR/
	GbPTE77+TxYNMsZFcaznSPpkInu/tw4gEuInMk7tvlM/34fBwxZzLbFICVVkfuF217Nb
	bHJgZj6t5wCgL35G+Bx0/vISVVau3maP+uIO05Ioke6xi+/kNh5U6O4wJoj2tdFXoz+E
	LyEOJvn5luzS+lLYc7RlH0FpoJ7M98YjxsuiLxTfJk0VIjsty4wbX8nJkwqS8HKsPVrT
	f6yvOvXtTmBnrQgsrNlzcVm+kTONbamL8CWXQV0B6e1PiRcxaYhlwVnlwirmpwGsOUpN
	8JrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=rCVyUOBVA7yqRV/LTDgHkKdzhOgcOrDvk5aQeSuBwn8=;
	b=QHdI4rpic8QL7DBZZJzPjWVBkw0FF0N0zKU8lm92aYHCgCkSSQ0VQnEskdgkLGwC91
	JbgPWdV42XdIoWxCiruIUPDeKRKlXSDhhTQ6hRCDUNul0lvD9JIUsS+A/5ic7pzGJRFZ
	B+VrvFLqVJqOoB/rQyKuOTp5ZFMJFFtZe/A+u0KojyS+Rp4iOvwXoOHNfCNs0+mGW4W3
	NLRZslsGjXmvK7xhP+4qsF59XzB0pIv+LvhSCghLv070wcr1tlDqv7mYlsS0WP+LMe2K
	5026cVJ5gEc4yjNGX/XJGCb/duEccj+FzfZaH8kSNz/BDi4RA+ZPiG4CCOFBoy9xdHt3
	6JZw==
X-Gm-Message-State: AMke39mzpMXfmA4g/iTsMdWRXigJGk5WlMekQHRdM/+CyBizMVJDPruOd+r19pGZog3dDafxS5VK1XCTy+hzDA==
X-Received: by 10.31.2.2 with SMTP id 2mr319309vkc.33.1486192581263; Fri, 03
	Feb 2017 23:16:21 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 04 Feb 2017 07:16:10 +0000
Message-ID: <CAEaD8JOzG2uNRO3sBfPz1D9wrZ7oMBJwNwnuidX8A-qm7BTY2A@mail.gmail.com>
Subject: GRUB 2.02~rc1 release candidate
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113dd902dfc7220547af2cca
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22b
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
X-List-Received-Date: Sat, 04 Feb 2017 07:16:24 -0000

--001a113dd902dfc7220547af2cca
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Hello, everyone. GRUB maintainers team is proud to announce 2.02~rc1 that
we have just released. We=E2=80=99re not aware of any of the release-critic=
al bugs
but we=E2=80=99re sure that there are some so we need your help finding the=
m.

We would like to thank to all the people who have contributed to the
project.

The tarball is available at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz.sig

Signed with the following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209

It's also available as a signed tag grub-2.02-rc1 in official git
repository.

If you don't have xz support alternatively you may consider files
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz.sig

If you want a binary version for windows (i386-pc, i386-efi and x86_64-efi
flavours) it=E2=80=99s available under
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1-for-windows.zip
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~rc1-for-windows.zip.sig
-----BEGIN PGP SIGNATURE-----

iF4EAREKAAYFAliVfbcACgkQNak7dOguQgmMpwEAoo6L3fjcMjYpKUDFqu/SbZ20
2bgLWdNkkFbKDUZoX50A/RpXc2VKQBkCtOQmQ/Q5nVMW4y5WoCy3AbkSb59JjEDP
=3D1Tny
-----END PGP SIGNATURE-----

--001a113dd902dfc7220547af2cca
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>-----BEGIN PGP SIGNED MESSAGE-----</div><div>Hash: SH=
A512</div><div><br></div><div>Hello, everyone. GRUB maintainers team is pro=
ud to announce 2.02~rc1 that we have just released. We=E2=80=99re not aware=
 of any of the release-critical bugs but we=E2=80=99re sure that there are =
some so we need your help finding them.</div><div><br></div><div>We would l=
ike to thank to all the people who have contributed to the project.</div><d=
iv><br></div><div>The tarball is available at <a href=3D"http://alpha.gnu.o=
rg/gnu/grub/grub-2.02~rc1.tar.xz">http://alpha.gnu.org/gnu/grub/grub-2.02~r=
c1.tar.xz</a> and signature at <a href=3D"http://alpha.gnu.org/gnu/grub/gru=
b-2.02~rc1.tar.xz.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz.s=
ig</a></div><div><br></div><div>Signed with the following fingerprint:</div=
><div>=C2=A0E53D 497F 3FA4 2AD8 C9B4 =C2=A0D1E8 35A9 3B74 E82E 4209</div><d=
iv><br></div><div>It&#39;s also available as a signed tag grub-2.02-rc1 in =
official git repository.</div><div><br></div><div>If you don&#39;t have xz =
support alternatively you may consider files</div><div><a href=3D"http://al=
pha.gnu.org/gnu/grub/grub-2.02~rc1.tar.xz">http://alpha.gnu.org/gnu/grub/gr=
ub-2.02~rc1.tar.xz</a> and signature at <a href=3D"http://alpha.gnu.org/gnu=
/grub/grub-2.02~rc1.tar.xz.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~rc1=
.tar.xz.sig</a></div><div><br></div><div>If you want a binary version for w=
indows (i386-pc, i386-efi and x86_64-efi flavours) it=E2=80=99s available u=
nder <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~rc1-for-windows.zip=
">http://alpha.gnu.org/gnu/grub/grub-2.02~rc1-for-windows.zip</a></div><div=
>and signature at</div><div><a href=3D"http://alpha.gnu.org/gnu/grub/grub-2=
.02~rc1-for-windows.zip.sig">http://alpha.gnu.org/gnu/grub/grub-2.02~rc1-fo=
r-windows.zip.sig</a></div><div>-----BEGIN PGP SIGNATURE-----</div><div><br=
></div><div>iF4EAREKAAYFAliVfbcACgkQNak7dOguQgmMpwEAoo6L3fjcMjYpKUDFqu/SbZ2=
0</div><div>2bgLWdNkkFbKDUZoX50A/RpXc2VKQBkCtOQmQ/Q5nVMW4y5WoCy3AbkSb59JjED=
P</div><div>=3D1Tny</div><div>-----END PGP SIGNATURE-----</div></div>

--001a113dd902dfc7220547af2cca--

