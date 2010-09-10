Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtyK2-0006tr-FN
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2010 03:46:58 -0400
Received: from [140.186.70.92] (port=43806 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtyK0-0006tk-42
	for grub-devel@gnu.org; Fri, 10 Sep 2010 03:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lode_leroy@hotmail.com>) id 1OtyJz-0000Tc-2E
	for grub-devel@gnu.org; Fri, 10 Sep 2010 03:46:56 -0400
Received: from col0-omc4-s6.col0.hotmail.com ([65.55.34.208]:36346)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lode_leroy@hotmail.com>)
	id 1OtyJy-0000Sa-Us; Fri, 10 Sep 2010 03:46:55 -0400
Received: from COL109-W24 ([65.55.34.201]) by col0-omc4-s6.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Fri, 10 Sep 2010 00:46:53 -0700
Message-ID: <COL109-W249AB66129C3295EEE2DA5FF740@phx.gbl>
X-Originating-IP: [81.243.68.116]
From: lode leroy <lode_leroy@hotmail.com>
To: <grub-devel@gnu.org>, <rmh@gnu.org>
Date: Fri, 10 Sep 2010 09:46:53 +0200
Importance: Normal
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 10 Sep 2010 07:46:53.0828 (UTC)
	FILETIME=[5611EC40:01CB50BC]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Cc: 
Subject: Re: future of grub commands setup and install ?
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
X-List-Received-Date: Fri, 10 Sep 2010 07:46:57 -0000


> GRUB lacks filesystem write support (intentionally).  Therefore=2C instal=
ling
> GRUB from GRUB is not possible.  Given that setup command can only
> perform part of this=2C it is unrealistic to pretend setup command is use=
ful.
> This is why it was removed.
>=20
> --=20
> Robert Millan

I think it would be helpful if a command existed to install grub from grub=
=2C=20
given a directory /boot/grub/ already present=2C i.e. Write boot sector+sta=
ge1=20
to the disk. It may be easy to copy files onto the filesystem=2C but not-so=
-easy
to create a working native grub.

-- lode



 		 	   		  =

