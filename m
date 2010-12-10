Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PR4TN-0001Lu-HU
	for mharc-grub-devel@gnu.org; Fri, 10 Dec 2010 10:01:25 -0500
Received: from [140.186.70.92] (port=47286 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PR4T7-0001C9-Vq
	for grub-devel@gnu.org; Fri, 10 Dec 2010 10:01:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PR4T5-0003kG-Ue
	for grub-devel@gnu.org; Fri, 10 Dec 2010 10:01:09 -0500
Received: from mta4.srv.hcvlny.cv.net ([167.206.4.199]:65227)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PR4T5-0003jx-SS
	for grub-devel@gnu.org; Fri, 10 Dec 2010 10:01:07 -0500
Received: from turki.gavron.org (ool-45702956.dyn.optonline.net [69.112.41.86])
	by mta4.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0LD700LOEWDU7WD0@mta4.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Fri, 10 Dec 2010 10:01:06 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1PR4T3-0004Zj-O8	for grub-devel@gnu.org;
	Fri, 10 Dec 2010 10:01:05 -0500
Date: Fri, 10 Dec 2010 10:01:05 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <20101210101815.227310@gmx.net>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20101210150105.GC13462@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
References: <20101210101815.227310@gmx.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: grub-cd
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
X-List-Received-Date: Fri, 10 Dec 2010 15:01:11 -0000

On Fri, Dec 10, 2010 at 05:18:15AM EST, thanos migosch wrote:
> -------- Original-Nachricht --------
> Datum: Tue, 07 Dec 2010 14:53:19 +0100
> Von: "thanos migosch" <thanos1@gmx.at>
> An: help-grub@gnu.org
> Betreff: cd
>=20
> I am missing a tutorial for making a "Grub-CD"=20
> which is useful because=20
> 1. its big enough to save your (unpacked)kernel on it.=20
> 2. Todays laptop don't have floppy drives.

Not sure if that's what you want:

$ apt-get install grub-rescue-pc
$ less /usr/share/doc/grub-rescue-pc/README.debian

This is on =E2=80=98lenny=E2=80=98 - name of the package may be diffe=
rent in squeeze
etc.

cj



