Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dpun7-0007Xr-QP
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2005 17:17:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dpun5-0007We-Ku
	for grub-devel@gnu.org; Tue, 05 Jul 2005 17:17:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dpun3-0007VL-VI
	for grub-devel@gnu.org; Tue, 05 Jul 2005 17:17:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dpulm-0006YV-4F
	for grub-devel@gnu.org; Tue, 05 Jul 2005 17:15:54 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Dpu6Z-0004dd-1g
	for grub-devel@gnu.org; Tue, 05 Jul 2005 16:33:19 -0400
Received: (qmail 30715 invoked from network); 5 Jul 2005 20:26:38 -0000
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.39.81 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 5 Jul 2005 20:26:38 -0000
Message-ID: <42CAECFD.1050907@yahoo.fr>
Date: Tue, 05 Jul 2005 22:26:37 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42BFED32.9000300@inma.ucl.ac.be> <877jg5tfas.fsf@student.han.nl>
	<200507051832.17241.okuji@enbug.org>
In-Reply-To: <200507051832.17241.okuji@enbug.org>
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
X-List-Received-Date: Tue, 05 Jul 2005 21:17:16 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> I won't go

Oh no :( .
I was planning to make a surprise : I've implemented last night a "play"
command in grub that plays on the standard buzzer a tune read from an
on-disk file.

I grabbed some code from hurd's generic-speaker driver, and some from
grub 2 itself (outb, inb, used skeleton of 'cat' command).

I have 7 tunes this far, most taken from the hurd file :) :
FSF song
Indiana Jones theme
I Feel Pretty
Summertime
Star Trek: The Next Generation
Beverly Hills Cop.
Tetris theme <- home-made from a mid file

I had the idea when I was talking with Marco who reminded me his idea
about a tetris module for grub. I asked if the tetris theme would be
played while gaming, and I realized that it was possible, because of the
internal speaker...

To handle the note length, I use grub_get_rtc, so it would be easy to do
something else while waiting for the timeout (like handling tetris blocs
:) )

Now I don't know if it is pertinent to submit it as a patch...
On the one hand, there is no space to loose, and making it a module
would make it noticeable.
On the other hand, having the FSF song as an easter egg (and maybe
others) could be fun.

Another problem would be the portability. Although the hurd code says it
can be used in a wide range of architectures, I think the won't like my
inb & outb...

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCyuz9FEQoKRQyjtURAvbiAKCovyHF5rWviJhDwcSg+R2JJxN8fwCeNDgZ
ZtmDemX9tQiq1aI+T0AQjRM=
=LVNE
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



