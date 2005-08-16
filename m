Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4vO5-0000zD-Pt
	for mharc-grub-devel@gnu.org; Tue, 16 Aug 2005 02:57:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4vNz-0000xc-Rk
	for grub-devel@gnu.org; Tue, 16 Aug 2005 02:57:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4vNw-0000vQ-Jm
	for grub-devel@gnu.org; Tue, 16 Aug 2005 02:57:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4vNv-0000ly-BG
	for grub-devel@gnu.org; Tue, 16 Aug 2005 02:57:19 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E4vTu-0005sc-1K
	for grub-devel@gnu.org; Tue, 16 Aug 2005 03:03:30 -0400
Received: (qmail 28053 invoked from network); 16 Aug 2005 06:47:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=MzjTFQMw4/6JcrH2y3Fr+MmGeDwr/gDcND3o41H+NkmDXoudQO23GAALQzZvw6YNaXxPy80ROLJenLn+Vg5fbCz59oK18Ti1qm1Z1UlMvkVbhcUo9SqTRWK6i8be0r98U191kESccjSDo1vi1iLFZvdFwKUFUUojk0Dqr2Io7yE=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.176.112 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 16 Aug 2005 06:47:31 -0000
Message-ID: <43018C03.8000003@yahoo.fr>
Date: Tue, 16 Aug 2005 08:47:31 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42FF3097.7030904@nic.fi>
	<4300B36B.2000602@yahoo.fr>	<4300BD9E.9030708@gmail.com>
	<200508151919.01579.okuji@enbug.org>
In-Reply-To: <200508151919.01579.okuji@enbug.org>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 7bit
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Tue, 16 Aug 2005 06:57:26 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> A pluggable menu might sound good, but it's not so easy to maintain multiple 
> menu interfaces.

I think we should only maintain some kind of API interface with an
example module, and let the community develop on it if it finds it
interesting.

> like CSS in HTML.

I like the CSS idea.
From-menu edition of the CSS sound to me as a requirement, to avoid
rebooting each time a change is made. It could be at first with
read-only from device, and maybe a hard-copy print function.

The "HTML" would be grub.cfg, but the "CSS" ?
Another file ? In the same ?
We might need to improve the grub.cfg format to handle something like
css classes. Even if we don't implement class support in our graphic
menu, I bet users will be happy to find it supported when writing their
module.
On the other hand, the "worse is better" rule would say that if the
grub.cfg format is too bad, the users will write another that would best
fit their needs.
It might be good to separate menu definition from environment
initialisation, in case the first gets redesigned they wouldn't have to
care about the second.

> USB mouse support
[...]
> Vesa

On the IEEE1275 point of view, I saw framebuffer graphic primitives in
the standard, so it *should* be easy too. And on my sun, there is a
mouse device in the OB tree.

Marco Gerards wrote:
> Right, but it would be the best if we think now and design the
> interfaces.

Maybe should we design a test-case. I'm thinking of 2~3 buttons bouncing
around the screen, with selection & click events handled (including
<tab>, <return>, <space>). That would test :
- -drawing
- -timer events (I think it's worth the implementation)
 and their regularity among different systems
- -user interaction

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDAYwDFEQoKRQyjtURAi83AJ99xcSmesFJL9zdC5jwiH+Pc8SiEACfeDyd
96z51HGlPugXg65G1aPhMoI=
=6hcN
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



