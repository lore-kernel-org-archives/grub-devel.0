Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XioNW-0004Xs-7O
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 13:46:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XioNP-0004Vi-IH
	for grub-devel@gnu.org; Mon, 27 Oct 2014 13:46:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XioNK-0005a8-AY
	for grub-devel@gnu.org; Mon, 27 Oct 2014 13:46:43 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:39217)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XioNK-0005Zy-4m
	for grub-devel@gnu.org; Mon, 27 Oct 2014 13:46:38 -0400
Received: from mail-ie0-f172.google.com (mail-ie0-f172.google.com
	[209.85.223.172])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 6A362340453
	for <grub-devel@gnu.org>; Mon, 27 Oct 2014 17:46:36 +0000 (UTC)
Received: by mail-ie0-f172.google.com with SMTP id rl12so4908681iec.17
	for <grub-devel@gnu.org>; Mon, 27 Oct 2014 10:46:34 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.107.130.98 with SMTP id e95mr3632460iod.87.1414431994744;
	Mon, 27 Oct 2014 10:46:34 -0700 (PDT)
Received: by 10.64.111.135 with HTTP; Mon, 27 Oct 2014 10:46:34 -0700 (PDT)
In-Reply-To: <20141027062419.26221a73@opensuse.site>
References: <F68DA301-E98C-48C7-BA53-4FB56B1801B2@colorremedies.com>
	<20141027062419.26221a73@opensuse.site>
Date: Mon, 27 Oct 2014 13:46:34 -0400
Message-ID: <CAJ0EP43xy6t5x1KOBXBfh3BoQyg10UB35MO4hXH1nndrF-50fA@mail.gmail.com>
Subject: Re: building grub2 on a Mac, possible bug
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
Cc: Chris Murphy <lists@colorremedies.com>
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
X-List-Received-Date: Mon, 27 Oct 2014 17:46:48 -0000

On Sun, Oct 26, 2014 at 11:24 PM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> =D0=92 Sun, 26 Oct 2014 21:00:18 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> This is on a macbookpro9,2, running Fedora 20, and I've git cloned from =
git://git.savannah.gnu.org/grub.git and I'm in master branch.
>>
>> $ ./configure
>> checking build system type... x86_64-unknown-linux-gnu
>> checking host system type... x86_64-unknown-linux-gnu
>> checking target system type=E2=80=A6 x86_64-unknown-linux-gnu
>>
>
> This is normal; I get the same on openSUSE and IIRC it had always been
> the case.
>

autoconf does not attempt to guess the vendor on Linux.

Pass --build to configure with your toolchain's vendor tuple to
resolve this quirk. For example:

./configure --build=3Dx86_64-pc-linux-gnu

checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu


This probably will not help with the efi auto-selection issue as
Fedora probably does not use 'apple' in the vendor field.

