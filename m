Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uz1Dn-0003ca-VY
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 05:07:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1Uz1Dj-0003XN-U1
	for grub-devel@gnu.org; Tue, 16 Jul 2013 05:06:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1Uz1Di-0000Hw-Iz
	for grub-devel@gnu.org; Tue, 16 Jul 2013 05:06:55 -0400
Received: from mx3-out.mindef.nl ([217.169.229.19]:63952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1Uz1Di-0000GO-Cj
	for grub-devel@gnu.org; Tue, 16 Jul 2013 05:06:54 -0400
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
From: <J.Witvliet@mindef.nl>
To: <grub-devel@gnu.org>
Date: Tue, 16 Jul 2013 11:06:33 +0200
Subject: encrypted /boot
Accept-Language: en-US, nl-NL
Content-Language: en-US
x-cr-puzzleid: {CE5AB077-6359-43A3-BE1C-4963AE9E4F39}
x-cr-hashedpuzzle: ADBp Ac4n C5T5 EYAt IGT+ I6y5 LsFU MJR7 NJML N1w+ QXsC
	Q8j2 R420 R8KT U3Jn VnuE; 2;
	ZwByAHUAYgAtAGQAZQB2AGUAbABAAGcAbgB1AC4AbwByAGcAOwBoAHcAaQB0AEAAYQAtAGQAbwBtAGEAbgBpAC4AbgBsAA==;
	Sosha1_v1; 7; {CE5AB077-6359-43A3-BE1C-4963AE9E4F39};
	agAuAHcAaQB0AHYAbABpAGUAdABAAG0AaQBuAGQAZQBmAC4AbgBsAA==; Tue,
	16 Jul 2013 09:06:33 GMT;ZQBuAGMAcgB5AHAAdABlAGQAIAAvAGIAbwBvAHQA
acceptlanguage: en-US, nl-NL
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Message-Id: <20130716090641.6734C17CCA2@mx3-out.mindef.nl>
X-detected-operating-system: by eggs.gnu.org: Mac OS X 10.x
X-Received-From: 217.169.229.19
Cc: hwit@a-domani.nl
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
X-List-Received-Date: Tue, 16 Jul 2013 09:06:57 -0000

Hi all,

A message on one of the distro-lists got my attention.
Someone wanted to include /boot in their encrypted area.

Normally one makes a separate partition for /boot, and put everything else =
in a LUKS volume-group.

But I remembered that someone claimed that he/she succeeded with grub2, to =
protect /boot also.
Unfortunately, google only comes up with dead references.

Only thing I remembered of it, that it uses a number of disk blocks, not be=
longing to any partition.
Anyone around to refresh my memory ?


Hw



______________________________________________________________________
Dit bericht kan informatie bevatten die niet voor u is bestemd. Indien u ni=
et de geadresseerde bent of dit bericht abusievelijk aan u is toegezonden, =
wordt u verzocht dat aan de afzender te melden en het bericht te verwijdere=
n. De Staat aanvaardt geen aansprakelijkheid voor schade, van welke aard oo=
k, die verband houdt met risico's verbonden aan het electronisch verzenden =
van berichten.

This message may contain information that is not intended for you. If you a=
re not the addressee or if this message was sent to you by mistake, you are=
 requested to inform the sender and delete the message. The State accepts n=
o liability for damage of any kind resulting from the risks inherent in the=
 electronic transmission of messages.

