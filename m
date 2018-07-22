Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fhGJ1-0005oH-U7
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2018 11:29:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60324)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vaidas.boqsc@gmail.com>) id 1fhGJ0-0005nK-C3
	for grub-devel@gnu.org; Sun, 22 Jul 2018 11:29:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vaidas.boqsc@gmail.com>) id 1fhGIz-0000Uq-9S
	for grub-devel@gnu.org; Sun, 22 Jul 2018 11:29:54 -0400
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:33950)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <vaidas.boqsc@gmail.com>)
	id 1fhGIy-0000H2-Ub
	for grub-devel@gnu.org; Sun, 22 Jul 2018 11:29:53 -0400
Received: by mail-oi0-x22d.google.com with SMTP id 13-v6so29181230ois.1
	for <grub-devel@gnu.org>; Sun, 22 Jul 2018 08:29:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=FkVK09eNE7RMs8aVEb3OHktrUayMRxC6o/7pc2bYPMs=;
	b=CSyjN0Fao9OsTgEqcs80jHWidI4YX100iO+QczXAxmBSBsfTPhbRqR41gHRYCtG9no
	mh/r2mJyLcCfCdCNmPTQZLFBt46sPSu2VTHb87i6Yqwka2N+s2zC0ntY/sT6o90q6sxI
	rBx3EbuD6KWpdbr6liAScoebyLBoUZWLfSOk/2F4ezMfgnwSQ0gpzjtkQrEMvAcljp1W
	k8X4/Y6Dxj32iZPd7eip8zHiA8McZ3Uo7xAHFLGNpWyPKyHyXNApWadEr2TFMqkybBSR
	oZCDajfDJkgejcHQcW8H3FyxnJBw6WMMZUCSIS2Sk/OPuAK+73wd03Rfi5awih9qWqGA
	hDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=FkVK09eNE7RMs8aVEb3OHktrUayMRxC6o/7pc2bYPMs=;
	b=oS5zo3TGH7Htiw+P/SAGITQewT1O/Bugha9O0pjYKs8JrcNHUez4TYkcBBTILd6ma5
	z813TP85+39LbzlDxkVQOBSdK0XQ1Wi7tRREnO4wzIFP+exg/IeSrTkAmuobxknjtxew
	qXo8+Cqqwo7MX4PZJCEAYz9FaIFvpLisX+CRLfBCmYwbnCJTF5XlA29yV93RYIupW6wF
	DOELS4r1+QWUapf0Vtpom0w3ZIuHpQQuCwqaxnp54PN3SISZ0CGf/hHq8cDmJ052pymL
	b8VTYoabNlB8bTbeRFh9/M8WhwtyhxoIgKIVOeNSHpiatWYWDV9ti53cHZ7hDG970nrU
	jesw==
X-Gm-Message-State: AOUpUlGnMh+BznyG8SAC30dPDCEmfYdPxD5VkYQRH/09WTVlwnpFZuhm
	Z2+jS0MfwsDeD+EXpwlXJc1PxxouhFlh0Yg0v0iZ7Z5+
X-Google-Smtp-Source: AAOMgpfTZbergvXKYzgEHsqgC4lKSOadztCye2HC8pxJq2ZV5lK1NPNFdhz7TixwO+7mdDwAfEReCSzodJew1G1MAdc=
X-Received: by 2002:aca:41d7:: with SMTP id
	o206-v6mr5245502oia.172.1532273391388; 
	Sun, 22 Jul 2018 08:29:51 -0700 (PDT)
MIME-Version: 1.0
From: Vaidas BoQsc <vaidas.boqsc@gmail.com>
Date: Sun, 22 Jul 2018 18:29:15 +0300
Message-ID: <CAB+qc9CNv2k9THkQ74WCecS8yQaDh9w6B0Gh8GQQw=mN8GYRrw@mail.gmail.com>
Subject: BUG | grub-2.02~rc2-for-windows | grub-install.exe | File system
	`fat' doesn't support embedding
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000314ce0057198334f"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Sun, 22 Jul 2018 15:29:55 -0000

--000000000000314ce0057198334f
Content-Type: text/plain; charset="UTF-8"

I haven't used mailing lists before and I have problem with installing
grub2 from Windows operating system.

I have an USB3 16GB drive where I want Grub2 to be installed.
But I constantly get these warnnings and errors:

*grub-install.exe  --boot-directory="F:\." --target="i386-pc" "\\?\F:"*

> Installing for i386-pc platform.
> grub-install.exe: warning: File system `fat' doesn't support embedding.
> grub-install.exe: warning: Embedding is not possible.  GRUB can only be
> installed in this setup by using blocklists.  However, blocklists are
> UNRELIABLE and their use is discouraged..
> grub-install.exe: error: will not proceed with blocklists.


Is there something I have to do before installing Grub2 into my USB3 flash
drive? Please advise.

The operating system is: Windows 10 Home

--000000000000314ce0057198334f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I haven&#39;t used mailing lists before and I have problem=
 with installing grub2 from Windows operating system.<br><br>I have an USB3=
 16GB drive where I want Grub2 to be installed.<br>But I constantly get the=
se warnnings and errors:<br><br><b>grub-install.exe=C2=A0 --boot-directory=
=3D&quot;F:\.&quot; --target=3D&quot;i386-pc&quot; &quot;\\?\F:&quot;</b><b=
r><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex">Installing for i386-pc =
platform.<br>grub-install.exe: warning: File system `fat&#39; doesn&#39;t s=
upport embedding.<br>grub-install.exe: warning: Embedding is not possible.=
=C2=A0 GRUB can only be installed in this setup by using blocklists.=C2=A0 =
However, blocklists are UNRELIABLE and their use is discouraged..<br>grub-i=
nstall.exe: error: will not proceed with blocklists.</blockquote><div><br>I=
s there something I have to do before installing Grub2 into my USB3 flash d=
rive? Please advise.<br><br>The operating system is: Windows 10 Home</div><=
/div>

--000000000000314ce0057198334f--

