Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CeA77-0008BD-Ng
	for mharc-grub-devel@gnu.org; Tue, 14 Dec 2004 05:41:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CeA6v-0008AO-Qu
	for grub-devel@gnu.org; Tue, 14 Dec 2004 05:40:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CeA6R-00089E-TG
	for grub-devel@gnu.org; Tue, 14 Dec 2004 05:40:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CeA6Q-000894-7h
	for grub-devel@gnu.org; Tue, 14 Dec 2004 05:40:22 -0500
Received: from [217.12.11.35] (helo=smtp004.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Ce9u6-0002wT-DC
	for grub-devel@gnu.org; Tue, 14 Dec 2004 05:27:38 -0500
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.33.228 with
	plain)
	by smtp004.mail.ukl.yahoo.com with SMTP; 14 Dec 2004 10:27:37 -0000
Message-ID: <41BEC01B.9020709@yahoo.fr>
Date: Tue, 14 Dec 2004 11:27:39 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Mozilla Thunderbird 0.9 (X11/20041124)
X-Accept-Language: fr, en
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.89.0.0
X-Enigmail-Supports: pgp-inline, pgp-mime
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: [BUG] grub2 menu : freeze while initial drawing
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
X-List-Received-Date: Tue, 14 Dec 2004 10:40:56 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hi.
I've noticed that problem some days ago, but as I still can't find the
cause I report it. I'm running it on an x86, freezes in bochs, qemu and
on a real computer.

The menu border is drawn (btw : the top border isn't drawn, the bottom
one is drawn below screen, and the right one has 2 empty columns on its
right. I'm not reporting it as a bug since Marco Gerards told me there
may already be a patch for that), the top message too (GRUB version...)
and then it freezes.
Once border drawing disabled, the second message was drawn (Press enter
to boot the selected OS...) and the cursor was still visible. I saw it
stop blinking (tested in bochs only).

I think it should be a timer-related problem, maybe only on x86 - I
don't have any other architecture family here.

Vincent Pelletier

PS: my previous patch had a signature problem because I sent it with the
wrong address. I can send it again if there is any problem about that.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://enigmail.mozdev.org

iD8DBQFBvsAaFEQoKRQyjtURAo0cAKCC0EljlsClUQBGplBKaSwjFQ9DVQCghzwS
T6OCZt4VIw+lckIDmKXkKfs=
=9ZS5
-----END PGP SIGNATURE-----


