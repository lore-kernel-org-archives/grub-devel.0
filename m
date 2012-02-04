Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rtnrf-0001hu-7u
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 17:13:47 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48978)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rtnrb-0001fe-Bx
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:13:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rtnra-00035q-2H
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:13:43 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:57667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1RtnrZ-00035T-Sr
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:13:42 -0500
Received: from mail-pw0-f41.google.com (mail-pw0-f41.google.com
	[209.85.160.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id BEC441B4003
	for <grub-devel@gnu.org>; Sat,  4 Feb 2012 22:13:40 +0000 (UTC)
Received: by pbaa12 with SMTP id a12so4374138pba.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2012 14:13:39 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.73.6 with SMTP id h6mr31224286pbv.116.1328393619280; Sat,
	04 Feb 2012 14:13:39 -0800 (PST)
Received: by 10.142.132.3 with HTTP; Sat, 4 Feb 2012 14:13:39 -0800 (PST)
In-Reply-To: <1328391682.5007.35.camel@watermelon.coderich.net>
References: <4F2D8D69.8040101@gentoo.org> <4F2D8FD8.40604@gmail.com>
	<4F2D9912.5040702@gentoo.org>
	<1328391682.5007.35.camel@watermelon.coderich.net>
Date: Sat, 4 Feb 2012 17:13:39 -0500
Message-ID: <CAJ0EP43mck_hmTe=uMxMsf+hHJC_7Wv5aEH44r9pROWyK+Kuhg@mail.gmail.com>
Subject: Re: [MERGE] Add a --disable-zfs configure flag.
From: Mike Gilbert <floppym@gentoo.org>
To: Richard Laager <rlaager@wiktel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sat, 04 Feb 2012 22:13:44 -0000

On Sat, Feb 4, 2012 at 4:41 PM, Richard Laager <rlaager@wiktel.com> wrote:
> Additionally in the case of libzfs specifically:
> =C2=A0A) There have been compatibility breakages in the past and it's not
> =C2=A0 =C2=A0versioned.
> =C2=A0B) GRUB has an alternate method of working with ZFS (using the
> =C2=A0 =C2=A0command-line tools).
>
> I support* the patch if modified to name the option --disable-libzfs
> instead of --disable-zfs.
>

In that case, --without-libzfs sounds better to me than --disable-libzfs.

