Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S02ne-0000Kl-Jn
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 22:23:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50130)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S02nc-0000KW-9X
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:23:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S02nb-000106-5n
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:23:24 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:60726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S02nb-0000zz-0i
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:23:23 -0500
Received: from mail-pz0-f41.google.com (mail-pz0-f41.google.com
	[209.85.210.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id E71051B4041
	for <grub-devel@gnu.org>; Wed, 22 Feb 2012 03:23:21 +0000 (UTC)
Received: by dadv6 with SMTP id v6so7950161dad.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 19:23:20 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.216.134 as permitted sender) client-ip=10.68.216.134; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.216.134 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.216.134])
	by 10.68.216.134 with SMTP id oq6mr83442134pbc.118.1329881000639
	(num_hops = 1); Tue, 21 Feb 2012 19:23:20 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.216.134 with SMTP id oq6mr68579396pbc.118.1329881000621;
	Tue, 21 Feb 2012 19:23:20 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Tue, 21 Feb 2012 19:23:20 -0800 (PST)
In-Reply-To: <4F445A7B.9050209@fifthhorseman.net>
References: <87aa4biwp1.fsf@pip.fifthhorseman.net>
	<CAJ0EP40JhujEzMPR5ED0Qs24p1p_LJZpeLHRvP9Az4uwswkWmw@mail.gmail.com>
	<4F445A7B.9050209@fifthhorseman.net>
Date: Tue, 21 Feb 2012 22:23:20 -0500
Message-ID: <CAJ0EP43x45Y63+_Pnnyvb=LqbcPvHu8LZK6oetYkM_cgW7SPDg@mail.gmail.com>
Subject: Re: cruft left over from "make uninstall" [was: failed to build bzr
	head on powerpc (ieee1275)]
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
X-List-Received-Date: Wed, 22 Feb 2012 03:23:25 -0000

On Tue, Feb 21, 2012 at 10:01 PM, Daniel Kahn Gillmor
<dkg@fifthhorseman.net> wrote:
> =C2=A0make install
> =C2=A0make uninstall
>
> That appears to have left a few files in /usr/local that i think it
> shouldn't have.

This is why I use my package manger (portage) to install *everything*.

