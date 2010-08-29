Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OpiZN-00036z-Jk
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2010 10:09:13 -0400
Received: from [140.186.70.92] (port=33334 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OpiZK-00034u-Ow
	for grub-devel@gnu.org; Sun, 29 Aug 2010 10:09:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpiZJ-0001dh-Am
	for grub-devel@gnu.org; Sun, 29 Aug 2010 10:09:10 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:37296)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpiZJ-0001dU-57
	for grub-devel@gnu.org; Sun, 29 Aug 2010 10:09:09 -0400
Received: by eyh5 with SMTP id 5so2933232eyh.0
	for <grub-devel@gnu.org>; Sun, 29 Aug 2010 07:09:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=6Vg2nhF/kfSr6YiCHNFLQIVqrFfKr56UTK7LLm15uVQ=;
	b=fKWDx1RCSGmb0+69tYoFUv+yyiCU8nLz/Vf1u0DScJ/BV0seWsz32CBr3ZSwh1QRGt
	MTZ52GgAheka6Cv9YCnW4wlVDxOTXdLO2qX60Ri34BrMuSD7PkOjO71CuPLIIJCFy6nh
	23kgZ4n5ilsBHmGwNZqhCXH8wiDcHOUjEfYqE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Ex/EWYpaRmsJoQMQo/orKYr0jP3wABbHjN0A6CcxlS2GPwElJlowy9CxY5nOlVyjBM
	+RaQ1Otmo3LR6Jczbh9Kibo0CwPFerRj2hcvHMRHFgmZgoqBfdEwdomXobmiScTfWKSm
	HZSMRVqGBs9i4pM3ZizHw/rhq5KcEwoYyq1jQ=
MIME-Version: 1.0
Received: by 10.213.4.73 with SMTP id 9mr6385097ebq.5.1283090948243; Sun, 29
	Aug 2010 07:09:08 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Sun, 29 Aug 2010 07:09:08 -0700 (PDT)
In-Reply-To: <AANLkTikB=sBytjczXHBJaMFgSFutUNBEj6RsjFG3i5TE@mail.gmail.com>
References: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
	<AANLkTikB=sBytjczXHBJaMFgSFutUNBEj6RsjFG3i5TE@mail.gmail.com>
Date: Sun, 29 Aug 2010 19:39:08 +0530
Message-ID: <AANLkTikvg=+boBq-uXpsutxpsUK0U1t9TXcamZSWubjZ@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Sun, 29 Aug 2010 14:09:11 -0000

On Sun, Aug 29, 2010 at 6:37 PM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> One small question - is ruby still required to build grub2 from
> mainline or newreloc?

Ruby is not required for mainline anymore.  I am not sure newreloc
branch is syned with mainline yet, so it may need it.  You can look up
build requirements in the INSTALL file.

> Currently I have included the following programs
> as makedepends for my grub2-efi (using rev 2627 snapshot tarball, not
> 1.98 tarball) package in archlinux
>
> ruby
> bison
> python (version 2, not 3)
> binutils
> autoconf'
> automake
> autogen
> texinfo
> ncurses
> flex
> help2man
> gettext
>
> All the packages have devel libraries included? Which of these
> packages are "not needed" for the new automake build system?
>

Ruby is not needed. Python alone is sufficient, its devel variant is
not required.  Please look in INSTALL file.

Why do you say *not* python 3?  Did you see build failing with python
3? (I havn't tried it myself, just asking)



-- 
bvk.chaitanya

