Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ophbg-0002nB-92
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2010 09:07:32 -0400
Received: from [140.186.70.92] (port=56260 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ophbd-0002mT-Lw
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:07:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Ophbc-0002ym-FN
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:07:29 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:34897)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Ophbc-0002yg-9V
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:07:28 -0400
Received: by wwb24 with SMTP id 24so1806992wwb.30
	for <grub-devel@gnu.org>; Sun, 29 Aug 2010 06:07:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=NoJXLSjx3SLPL/Av9FNVDPN01VGa5mRgv4Jw0UJiMAw=;
	b=NF6d/w3A01XZ0HnkcbuR8KKwrSp2T4QtcxUA3j4Fh3WV665MciZmihVy+zCUba2Wk6
	VrxeLnhP/t9P2pcbYQdxyQuic2SAERSpjf+o2gs3xH+JikkgOygOD6sWIspptkOKwqZ5
	0mEQuXxhvASTvIXR9taONk/mWdGtxeWoir6q8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=TAfPzf0kkhMlN1soMS9kdsCkxuxTkcS6pk3LLSXMdESdVch6JwNi+G5pRHKKNGpDqI
	yhaJCyCgE/F4rzGvDGDmqrWbYoBH+wFc1pEB0HV1sNssdOL1XatFqlMseHlnXImTumoP
	YSFRl/sAoxCAeGel73w1KBRoomA7ogYyjk3EI=
Received: by 10.227.134.206 with SMTP id k14mr3491306wbt.121.1283087247199;
	Sun, 29 Aug 2010 06:07:27 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Sun, 29 Aug 2010 06:07:07 -0700 (PDT)
In-Reply-To: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
References: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 29 Aug 2010 18:37:07 +0530
Message-ID: <AANLkTikB=sBytjczXHBJaMFgSFutUNBEj6RsjFG3i5TE@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Build system improvements
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Aug 2010 13:07:31 -0000

One small question - is ruby still required to build grub2 from
mainline or newreloc? Currently I have included the following programs
as makedepends for my grub2-efi (using rev 2627 snapshot tarball, not
1.98 tarball) package in archlinux

ruby
bison
python (version 2, not 3)
binutils
autoconf'
automake
autogen
texinfo
ncurses
flex
help2man
gettext

All the packages have devel libraries included? Which of these
packages are "not needed" for the new automake build system?

Regards.

Keshav

On Sun, Aug 29, 2010 at 17:45, BVK Chaitanya <bvk.groups@gmail.com> wrote:
> Hi,
>
>
> Attached patch has few more improvements for automake build system:
>
> 1. =C2=A0It removes the need to create def-* and und-* list files for
> creating moddep.lst
>
> 2. =C2=A0It removes gencmdlist.sh, genfslist.sh etc. scripts and creates
> commands.lst files only using make rules.
>
> 3. =C2=A0It uses objcopy command to add .modname and .moddeps sections to
> modules, and removes the need to create mod-* files.
>
> With these improvements, number of files created in grub build is
> brought down to 1500+ from earlier 3000+.
>
>
>
> --
> bvk.chaitanya
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

