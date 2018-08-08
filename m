Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnWYn-0008CA-4G
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 18:04:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pinskia@gmail.com>) id 1fnW4n-0007GS-Qw
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:33:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pinskia@gmail.com>) id 1fnW4m-0006bg-O9
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:33:05 -0400
Received: from mail-oi0-x243.google.com ([2607:f8b0:4003:c06::243]:36915)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pinskia@gmail.com>) id 1fnW4m-0006b6-Hg
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:33:04 -0400
Received: by mail-oi0-x243.google.com with SMTP id j205-v6so6351028oib.4
	for <grub-devel@gnu.org>; Wed, 08 Aug 2018 14:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=LNYtNc2F/64YKkBoxtVceIJ/vcsnMx3hC1F0JVaVZig=;
	b=m9WCS4mD7xS/Y0ajKK80v5CK9wYIDQMYU5mTAImic/dW1ZLi/yjgbqdgbJJ/LWlpsW
	GR0Jcb9HjbZycdBHZgLotWbvdRzIePCM5EHtAjFSChNL8k5pfW7hivG9VOGiEF4iL2eb
	C9gu750IlYSRCWeLYxcKH1yCjQ/Mxw/gRq6pNIqV2jtEM/BFLmC8TQj2Sj2guCW7I/kJ
	/MNCzwQyl5YF9elhBtKyk9XD0r++YXAnxLl1LNl8qlAyRP0Tx+Nz6HZ6KednmaxR0Gup
	0A8GBh9FCL4QpTPmePC1aXNzbYb81sXovg4941WhcEb2AD9MvxYe63D1qKT4/dB7XyPQ
	NbDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=LNYtNc2F/64YKkBoxtVceIJ/vcsnMx3hC1F0JVaVZig=;
	b=Lpf6Q98DIsA8FZqP9v0ZAzXhs10NReeCZt+LQY8L4UnwRDCUCXxU8T4pYGM5HHp8Ci
	OWLc27eh4+g7r85D6zY93iGliMgnyELvqwSN4nO8PyXN0oQY6iFjLQ5gEXnnFeyc0uMF
	75YvYhK8cCh4d1bDIS7u/PXkAZ5aHPAXf70zcxzmk4ESm2tYePO8VKOgWNGB2AcBsvmX
	3wW77EAff4Jk7GAdxoxFIw9yP0JL+XHfNtk7pOPNuHP3Y0uCyXxU3vgm21TTcIeFaWyr
	MaiEsbZ2cwSzYDMcQwsso+lP53wc+v70M1oen0qF16j2Yl7IC4GwURWD1ykVbtBgmlhK
	moiQ==
X-Gm-Message-State: AOUpUlEKa5XcfCc4wpQQjwxlwkiQRhSbzea06J5qDdDVOwOs28utW4/T
	t1+LMx3+BpS9xaWOT6/YnBxOzafnY8VutYSh9fo=
X-Google-Smtp-Source: AA+uWPxJlt7juQ8EMLpyR06BtAWUzrrDQYd9qwwHxOAjnsdEItEsJYo0JqvdT8O7/qE0VLPIqEWS2Fql8sIpzrReMU0=
X-Received: by 2002:aca:aacb:: with SMTP id
	t194-v6mr4933266oie.168.1533763983368; 
	Wed, 08 Aug 2018 14:33:03 -0700 (PDT)
MIME-Version: 1.0
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
	<20180808015529.GP26457@bubble.grove.modra.org>
	<a6b5b9d3-b30c-deff-7496-5ff21e34f549@physik.fu-berlin.de>
	<20180808131659.GA1544@bubble.grove.modra.org>
	<643f686e-d568-978d-07ab-31a62336966f@physik.fu-berlin.de>
	<CAJimCsF6t4Py4wdAt0FevvO=E8RAEmfpKh0zFGLE5z12yxd7qA@mail.gmail.com>
	<91ae25c5-4af2-575f-b167-7e46027de7df@physik.fu-berlin.de>
	<CAJimCsG4ZhU0ftFGhPtAzpss7eE+D4YGFEH0rKOKEFMA5rckHQ@mail.gmail.com>
	<f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
	<alpine.LFD.2.21.1808081919380.18023@eddie.linux-mips.org>
	<e52e64e1-c770-e7bd-3877-2c409bec92d9@physik.fu-berlin.de>
In-Reply-To: <e52e64e1-c770-e7bd-3877-2c409bec92d9@physik.fu-berlin.de>
From: Andrew Pinski <pinskia@gmail.com>
Date: Wed, 8 Aug 2018 14:32:51 -0700
Message-ID: <CA+=Sn1=p0BXpyxqKsmG_dTsSo2fvZD5Yi+u9Dh_G_D4zBbMQ0Q@mail.gmail.com>
Subject: Re: Recent removal of a.out and COFF support for sparc
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: "Maciej W. Rozycki" <macro@linux-mips.org>,
	Cary Coutant <ccoutant@gmail.com>, 
	Alan Modra <amodra@gmail.com>, binutils <binutils@sourceware.org>,
	grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::243
X-Mailman-Approved-At: Wed, 08 Aug 2018 18:04:04 -0400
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
X-List-Received-Date: Wed, 08 Aug 2018 21:33:08 -0000

On Wed, Aug 8, 2018 at 2:23 PM John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> On 08/08/2018 08:27 PM, Maciej W. Rozycki wrote:
> > On Wed, 8 Aug 2018, John Paul Adrian Glaubitz wrote:
> >
> >>> Gold supports only a small fraction of the platforms that BFD does,
> >>
> >> Which of the platforms that are still relevant for commercial applications
> >> are supported by BFD which are not supported by Gold?
> >>
> >> As far as I know, Gold support x86*, POWER*, ARM*, s390* and MIPS* which
> >> covers all of the targets that distributions like Fedora, openSUSE and
> >> Debian consider as supported release architectures.
> >
> >  We have dozens of bare metal targets which only have support in BFD.
>
> Which is my whole point. If you remove all these targets from BFD, what
> would be the point of still using it over Gold or LLVM's LLD?
>
> It's the same argument I see with gcc. One of it's huge selling points
> is the plethora of targets it supports. If you go ahead now and cut
> out all targets except for the current mainstream targets, you are
> removing one huge advantage that gcc has over LLVM.

If people would step up, it would not be such an issue.
Take a look at https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86772 .
All of the unconfirmed bug reports linked against this meta-bug about
a possible security in generated code.
Yes most of the targets that are left are in-order and won't have this
issue but it just shows which targets are not being maintained.
This bug report shows what targets are have actual maintainace.  And
people can't complain about their favorite target getting removed if
it has an obvious possible security hole happening.
Also you can see there are some "non-mainstream" targets which have
been fixed including m68k and xstormy16.

Thanks,
Andrew


>
> > Some of these architectures happen to have Linux support too, for embedded
> > applications.  All the world is not Linux.  And all the world are not
> > distributions either.  Freescale S12Z is the most recent addition I
> > believe, and has no gold support AFAICT.
>
> Yep. And that's why I think it's better to keep BFD useful for various
> targets and not bother about potential vulnerabilities which don't really
> pose a threat in the real world, e.g. the threat that someone is sending
> a user a manipulated object file and asking them to open it with "readelf"
> or "objcopy" running as root.
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

