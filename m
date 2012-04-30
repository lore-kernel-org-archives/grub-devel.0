Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOvHQ-0006CJ-1r
	for mharc-grub-devel@gnu.org; Mon, 30 Apr 2012 14:25:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51717)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SOvHN-0006CD-4P
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:24:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SOvHL-0004NK-Hy
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:24:56 -0400
Received: from solo.fdn.fr ([80.67.169.19]:43243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SOvHL-0004Kp-Bi
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:24:55 -0400
Received: from type.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 1CF304424D;
	Mon, 30 Apr 2012 20:24:43 +0200 (CEST)
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1SOvH8-0005BB-64; Mon, 30 Apr 2012 20:24:42 +0200
Date: Mon, 30 Apr 2012 20:24:42 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Svante Signell <svante.signell@telia.com>
Subject: Re: grub2
Message-ID: <20120430182442.GP11980@type.famille.thibault.fr>
Mail-Followup-To: Svante Signell <svante.signell@telia.com>,
	debian-hurd@lists.debian.org, grub-devel@gnu.org
References: <1335651781.1819.3.camel@x60>
 <1335688206.1819.19.camel@x60>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <1335688206.1819.19.camel@x60>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 80.67.169.19
Cc: debian-hurd@lists.debian.org, grub-devel@gnu.org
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
X-List-Received-Date: Mon, 30 Apr 2012 18:24:58 -0000

Svante Signell, le Sun 29 Apr 2012 10:30:06 +0200, a =E9crit :
> Adding grub-devel as Cc: maybe you can help me?

Well, grub-devel does not handle Debian scripts

> This is what I've found so far:
> Installing the latest grub2, from debian-ports:
> /var/lib/dpkg/info/grub-pc.postinst: line 557:   668 Segmentation fault

In that file on my system, that line is

for i in `echo $RET | sed -e 's/, / /g'` ; do

> grub-install --force --no-floppy $real_device

is the above line 557 in your system?

As I mentioned in my other mail, simplest is to use an installation CD
as a rescue CD.

Samuel

