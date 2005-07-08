Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dqttp-0005uX-51
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2005 10:32:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dqtq2-0004SD-Gw
	for grub-devel@gnu.org; Fri, 08 Jul 2005 10:28:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dqtpu-0004NS-PS
	for grub-devel@gnu.org; Fri, 08 Jul 2005 10:28:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dqtps-0004CI-W8
	for grub-devel@gnu.org; Fri, 08 Jul 2005 10:28:13 -0400
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DqthR-0006vS-5F
	for grub-devel@gnu.org; Fri, 08 Jul 2005 10:19:29 -0400
Received: (qmail 71606 invoked from network); 8 Jul 2005 14:12:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=oHSba8F8pf9GSoyC3RamhmfJl80HIUGpwZGFDjilQuuKOpJjbm8UDIJOd0OKVbOFK22CXZ/eECprMnsxhnqCHpi7SNeCgolD9Rec7G05B2EHtIhii1wB7LwaPT6chTTjpGjuPHJOnVd5/+xdgA1AXA7qH1klD6iDMMCFeZCTgco=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.191.162 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 8 Jul 2005 14:12:31 -0000
Message-ID: <42CE89D4.7080001@yahoo.fr>
Date: Fri, 08 Jul 2005 16:12:36 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42BFED32.9000300@inma.ucl.ac.be>	<200507051832.17241.okuji@enbug.org>
	<42CAECFD.1050907@yahoo.fr> <200507080730.35483.okuji@enbug.org>
In-Reply-To: <200507080730.35483.okuji@enbug.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: rmll - grub2 presentation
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
X-List-Received-Date: Fri, 08 Jul 2005 14:32:12 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> Sorry. This sounds funny.

If you want to test it, you can download an i386 core.img here :
http://www.sysif.net/~vincent/grub2/core.img
(built with *.mod)
And some other related things around it :

$ l grub2/
total 92
- -rw-r--r--  1 vincent vincent  5376 2005-07-05 12:35 common.h
- -rw-r--r--  1 vincent vincent 63372 2005-07-05 12:33 core.img
- -rw-r--r--  1 vincent vincent  9103 2005-07-05 12:35 main.c
drwxr-xr-x  2 vincent vincent  4096 2005-07-05 12:35 songs

common.h & main.c are used to convert the songs (hard-coded in main.c)
into files readable by the play command.

$ l grub2/songs/
total 28
- -rw-r--r--  1 vincent vincent 216 2005-07-05 12:35 Beverly Hills Cop.
- -rw-r--r--  1 vincent vincent 188 2005-07-05 12:35 FSF_Song
- -rw-r--r--  1 vincent vincent 144 2005-07-05 12:35 I_Feel_Pretty
- -rw-r--r--  1 vincent vincent 228 2005-07-05 12:35 Indiana_Jones_Theme
- -rw-r--r--  1 vincent vincent 152 2005-07-05 12:35 Star Trek: The Next
Generation
- -rw-r--r--  1 vincent vincent 224 2005-07-05 12:35 Summertime
- -rw-r--r--  1 vincent vincent 736 2005-07-05 12:35 Tetris_Theme

The songs have to be grub2-readable : on a floppy, on a partition...

Would it enter the grub 2 cvs if I send a patch ?
Or maybe another project or cvs branch could be started, containing
less-interesting modules like this one.

> somebody might port it to other architectures

About porting (not especially "play" command), Marco introduced me to
Jeff Bailey, and we will start porting grub 2 to usparc (aka sparc 64,
aka sparc v9) architecture. I discussed with some #hurdfr people at the
LSM and they were interested in such port (Manuel Menal told me l4 works
on usparc :) ).
As a reminder of the current port status :
- - argument-less commands (like "exit") work
- - others lead to Fast Data Access MMU Miss

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCzonUFEQoKRQyjtURAt5tAJ0X+7Z6cQ827q7n/x0DUb2WiF6m8ACeJIvH
p2Ox7SQJmRprLuW4PUr43Hs=
=p2A2
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



