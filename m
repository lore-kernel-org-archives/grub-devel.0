Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S01yE-00047A-Hk
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 21:30:18 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40063)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S01yB-00046m-Hy
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:30:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S01y8-0000b4-3i
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:30:14 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:56641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S01y7-0000ae-Tk
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:30:12 -0500
Received: from mail-pw0-f41.google.com (mail-pw0-f41.google.com
	[209.85.160.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 5CF8F641F7
	for <grub-devel@gnu.org>; Wed, 22 Feb 2012 02:30:07 +0000 (UTC)
Received: by pbcwz17 with SMTP id wz17so8470619pbc.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 18:30:04 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.216.40 as permitted sender) client-ip=10.68.216.40; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.216.40 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.216.40])
	by 10.68.216.40 with SMTP id on8mr82087822pbc.97.1329877804917
	(num_hops = 1); Tue, 21 Feb 2012 18:30:04 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.216.40 with SMTP id on8mr67488838pbc.97.1329877804903; Tue,
	21 Feb 2012 18:30:04 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Tue, 21 Feb 2012 18:30:04 -0800 (PST)
In-Reply-To: <87aa4biwp1.fsf@pip.fifthhorseman.net>
References: <87aa4biwp1.fsf@pip.fifthhorseman.net>
Date: Tue, 21 Feb 2012 21:30:04 -0500
Message-ID: <CAJ0EP40JhujEzMPR5ED0Qs24p1p_LJZpeLHRvP9Az4uwswkWmw@mail.gmail.com>
Subject: Re: failed to build bzr head on powerpc (ieee1275)
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Feb 2012 02:30:17 -0000

On Tue, Feb 21, 2012 at 6:38 PM, Daniel Kahn Gillmor
<dkg@fifthhorseman.net> wrote:
> In trying to test phcoder's patch for http://bugs.debian.org/611588 , i
> pulled the bzr head and built it (using --disable-werror to work around
> several remaining warnings about loop unrolling). =C2=A0I'm running into =
a
> failure with the translations, i think:
>
> 0 dkg@hollywood:~/src/grub/grub$ bzr info
> Standalone tree (format: 2a)
> Location:
> =C2=A0branch root: .
>
> Related branches:
> =C2=A0parent branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
>
> 0 dkg@hollywood:~/src/grub/grub$ ./autoreconf
> =C2=A0[...]
> 0 dkg@hollywood:~/src/grub/grub$ ./configure --enable-grub-mkfont --with-=
platform=3Dieee1275 --disable-werror
> =C2=A0[...]
> 0 dkg@hollywood:~/src/grub/grub$ make
> =C2=A0[...]
> Making all in po
> make[2]: Entering directory `/home/dkg/src/grub/grub/po'
> make grub.pot-update
> make[3]: Entering directory `/home/dkg/src/grub/grub/po'
> make[3]: *** No rule to make target `.././grub-core/kern/emu/console.c', =
needed by `grub.pot-update'. =C2=A0Stop.
> make[3]: Leaving directory `/home/dkg/src/grub/grub/po'
> make[2]: *** [grub.pot] Error 2
> make[2]: Leaving directory `/home/dkg/src/grub/grub/po'
> make[1]: *** [all-recursive] Error 1
> make[1]: Leaving directory `/home/dkg/src/grub/grub'
> make: *** [all] Error 2
> 2 dkg@hollywood:~/src/grub/grub$ find . -name console.c
> ./grub-core/term/ieee1275/console.c
> ./grub-core/term/efi/console.c
> ./grub-core/term/i386/pc/console.c
> ./grub-core/term/arc/console.c
> ./grub-core/term/emu/console.c
> 0 dkg@hollywood:~/src/grub/grub$
>
> Let me know if i can provide more useful information.
>

I ran into that myself this weekend. Solution: regenerate POTFILES.in.

find . -name '*.c' -print | sort > po/POTFILES.in

