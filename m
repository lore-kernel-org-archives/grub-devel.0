Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E8DiQ-0000pO-La
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2005 05:08:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E8DiM-0000n0-42
	for grub-devel@gnu.org; Thu, 25 Aug 2005 05:08:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E8DiJ-0000lT-Rf
	for grub-devel@gnu.org; Thu, 25 Aug 2005 05:08:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E8DiI-0000e2-Vv
	for grub-devel@gnu.org; Thu, 25 Aug 2005 05:07:59 -0400
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E8DcQ-0004Q6-Tq
	for grub-devel@gnu.org; Thu, 25 Aug 2005 05:01:55 -0400
Received: (qmail 49406 invoked from network); 25 Aug 2005 08:26:26 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=PvgJt5oQajWlipokoMtX0O/yt2b/rX8xDO70IhIjzGowtzicLZDQSNZnKjuYefa3kYWbN/sYq5KUofV6QI7rxPfbyr/5V+bTeHx8OqXTwdwwMESvi4KupUzE0Nycouzr0m3C+yvyIHuGJtzRG6yYPhUOGCTnXNYzQSZaf0NjTOg=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.190.198 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 25 Aug 2005 08:26:21 -0000
Message-ID: <430D8079.1020103@yahoo.fr>
Date: Thu, 25 Aug 2005 10:25:29 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
Subject: Mouse support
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
X-List-Received-Date: Thu, 25 Aug 2005 09:08:03 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

I added basic mouse support for ieee1275.
It's really, really basic :
- -Only works with serial mice
- -Only works with Microsoft 2 buttons protocol (might work for 3 buttons
without wheel)
- -One has to set the serial speed from OpenFirmware command line
- -I only use what the mouse give me : button pushed or not, x & y deltas
(nothing like [double] click handling).
- -For some reason, the mouse is very choppy, like 3 updates per second,
and it sometimes has strange moves - but I guess the second is because
it's an old, old retired mouse.

And for now it doesn't return (I should add a key press detection or
something...).

I'm writing a clean patch to add both Mandelbrot & mousetest commands -
IEEE1275 only for now.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDDYB4FEQoKRQyjtURAqxKAJ9hwo0cIZ9VNgZQjg0uiS6hrAkziwCgiJ7H
r5h6IFSQ1F11PhdAhbBfF3Q=
=kJDp
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



