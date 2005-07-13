Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsoEs-0005Tq-W7
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 16:53:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsoEI-0005Gg-R7
	for grub-devel@gnu.org; Wed, 13 Jul 2005 16:53:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsoE2-00059m-4L
	for grub-devel@gnu.org; Wed, 13 Jul 2005 16:53:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsoE1-00056i-UA
	for grub-devel@gnu.org; Wed, 13 Jul 2005 16:53:01 -0400
Received: from [217.12.11.35] (helo=smtp004.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsoB8-0002Cg-2F
	for grub-devel@gnu.org; Wed, 13 Jul 2005 16:50:02 -0400
Received: (qmail 82203 invoked from network); 13 Jul 2005 20:40:51 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=WwWyFnYq0A/tbj9XGXMwrCK9sB9mjXsFrUUvNJME732bONSszHhGbVZIyahyxbut7AW04aYBNDzOna90BxoP3Xk4KgHPtGs3juXw+9B8eHMo/8vgR70nmQfX/tINzgRn3ZluZvn9OWw+UKFrAk2va9Xo7PHafKZ7YdjjpVvW5yU=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.220 with
	plain)
	by smtp004.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 20:40:50 -0000
Message-ID: <42D57C51.9080302@yahoo.fr>
Date: Wed, 13 Jul 2005 22:40:49 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl>	<42D3C877.3040607@yahoo.fr>	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>	<877jfwowlo.fsf@student.han.nl>
	<42D41013.4040601@yahoo.fr>	<87y88bolt3.fsf@student.han.nl>
	<42D42CC1.80301@yahoo.fr> <87oe96ae86.fsf@student.han.nl>
In-Reply-To: <87oe96ae86.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: sparc64 port : diffs to powerpc branches
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Jul 2005 20:53:52 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> In that case the usparc port needs a GRUB_IEEE1275_FLAG_... to
> indicate it is not possible to change colors or that it works
> differently.

Good idea.

> Perhaps...  Can you put the bug report on the wiki so we will not
> forget about it?

Done. Btw, I hope my wiki clean up (pages full of links) is ok. I
wondered if it was worth the noise it made in the change log...

> You did not load ext2 as a module, but linked it into the binary.
> I assume you did not use grub-mkimage yet...

Oh, I thought you meant it was used to add them statically in grubof.

> Ok, cool.  I am looking forwards to that patch.

I think patches should be applied in this order :
- - Apply file moving patch for ieee1275 common files.
- - Apply the general patchs I sent (so we have a clean status to add the
sparc64 port, like grub_get_rtc prototype change, the already-applied
mm.c patch to correct behaviour on 64 bits archs, ...)
- - Finally apply the sparc64 specific adds (should be only file additions
at this step, excepts for changes in configure[.ac] and ChangeLog :) ).

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1XxRFEQoKRQyjtURAgciAKCYAeqt7PGpx85WOj0iciC4P49FLwCffFMe
wwtEclilaG6A8+SUUO4KIGQ=
=NR2U
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



