Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XxfIA-0004dw-AA
	for mharc-grub-devel@gnu.org; Sun, 07 Dec 2014 12:06:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54783)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XxfHy-0004dj-UV
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:06:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XxfHp-0006bp-T8
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:06:30 -0500
Received: from dev.gentoo.org ([2001:470:ea4a:1:214:c2ff:fe64:b2d3]:58532
	helo=smtp.gentoo.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XxfHp-0006bQ-O0
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:06:21 -0500
Received: from mail-ig0-f169.google.com (mail-ig0-f169.google.com
	[209.85.213.169])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 8B9BD34050C
	for <grub-devel@gnu.org>; Sun,  7 Dec 2014 17:06:19 +0000 (UTC)
Received: by mail-ig0-f169.google.com with SMTP id hl2so3122873igb.4
	for <grub-devel@gnu.org>; Sun, 07 Dec 2014 09:06:15 -0800 (PST)
MIME-Version: 1.0
X-Received: by 10.42.194.17 with SMTP id dw17mr23110845icb.4.1417971975484;
	Sun, 07 Dec 2014 09:06:15 -0800 (PST)
Received: by 10.64.111.132 with HTTP; Sun, 7 Dec 2014 09:06:15 -0800 (PST)
In-Reply-To: <20141206095951.269bdf8c@opensuse.site>
References: <1417836143-14836-1-git-send-email-floppym@gentoo.org>
	<20141206095951.269bdf8c@opensuse.site>
Date: Sun, 7 Dec 2014 12:06:15 -0500
Message-ID: <CAJ0EP42eH78qA+0cddueT5ZuFoKozw4cWy_=y80K9hAe5zcgpQ@mail.gmail.com>
Subject: Re: [PATCH] bash-completion: Remove obsolete usage of 'have' function
From: Mike Gilbert <floppym@gentoo.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2001:470:ea4a:1:214:c2ff:fe64:b2d3
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 07 Dec 2014 17:06:40 -0000

On Sat, Dec 6, 2014 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
> =D0=92 Fri,  5 Dec 2014 22:22:23 -0500
> Mike Gilbert <floppym@gentoo.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> Recent versions of bash-completion do not provide the 'have' function.
>
> It still does as of today GIT.

Right, sorry. I should have said it is marked as deprecated.

