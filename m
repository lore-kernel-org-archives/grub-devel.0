Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMQly-0006ik-3U
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 17:26:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55122)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMQlv-0006hr-7V
	for grub-devel@gnu.org; Mon, 23 Apr 2012 17:26:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMQlt-0008Hu-Lu
	for grub-devel@gnu.org; Mon, 23 Apr 2012 17:26:10 -0400
Received: from toccata.ens-lyon.fr ([140.77.166.68]:35682
	helo=toccata.ens-lyon.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMQlt-0008Hm-FA
	for grub-devel@gnu.org; Mon, 23 Apr 2012 17:26:09 -0400
Received: from localhost (localhost [127.0.0.1])
	by toccata.ens-lyon.org (Postfix) with ESMTP id 939FC84084
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 23:26:07 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at toccata.ens-lyon.org
Received: from toccata.ens-lyon.org ([127.0.0.1])
	by localhost (toccata.ens-lyon.org [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id IM39kLd9GgKE for <grub-devel@gnu.org>;
	Mon, 23 Apr 2012 23:26:07 +0200 (CEST)
Received: from type.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by toccata.ens-lyon.org (Postfix) with ESMTPSA id 52D2E84081
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 23:26:07 +0200 (CEST)
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMQlq-0004Hh-Cs
	for grub-devel@gnu.org; Mon, 23 Apr 2012 23:26:06 +0200
Date: Mon, 23 Apr 2012 23:26:06 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
Message-ID: <20120423212606.GV4755@type.famille.thibault.fr>
References: <20120422182439.GE4755@type.famille.thibault.fr>
	<4F951839.4070309@gmail.com>
	<20120423094030.GB4755@type.famille.thibault.fr>
	<4F9532B5.9050701@gmail.com>
	<20120423110627.GL4755@type.famille.thibault.fr>
	<4F953A3B.3000708@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F953A3B.3000708@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 140.77.166.68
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
X-List-Received-Date: Mon, 23 Apr 2012 21:26:12 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Mon 23 Apr 2012 13:17:15 +=
0200, a =C3=A9crit :
> On 23.04.2012 13:06, Samuel Thibault wrote:
> > Our need is to iterate over all disks that GRUB sees, to match that w=
ith
> > where the file resides.
> It looks like you have missed some of 2.00 developement.

I don't really follow GRUB development.

> This function has nothing to do with the rest of GRUB.

Right.  That's not how we were considering things due to more
possibilites on the Hurd, but I won't try to fight against that, I have
other things to spend time on :)

Samuel

