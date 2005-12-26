Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EqhF8-0001OS-Jp
	for mharc-grub-devel@gnu.org; Sun, 25 Dec 2005 20:33:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EqhF6-0001Nr-PB
	for grub-devel@gnu.org; Sun, 25 Dec 2005 20:33:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EqhF4-0001MD-AF
	for grub-devel@gnu.org; Sun, 25 Dec 2005 20:33:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EqhF3-0001M3-1i
	for grub-devel@gnu.org; Sun, 25 Dec 2005 20:33:37 -0500
Received: from [81.228.11.98] (helo=pne-smtpout1-sn1.fre.skanova.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EqhEm-0002EN-NG
	for grub-devel@gnu.org; Sun, 25 Dec 2005 20:33:20 -0500
Received: from [80.222.173.234] (80.222.173.234) by
	pne-smtpout1-sn1.fre.skanova.net (7.2.069.1)
	id 43ABF3300008E423 for grub-devel@gnu.org;
	Mon, 26 Dec 2005 02:32:20 +0100
Message-ID: <43AF483C.2080102@nic.fi>
Date: Mon, 26 Dec 2005 03:32:44 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 1.4.1 (Windows/20051006)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
Subject: Need for VBE helper functions?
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
X-List-Received-Date: Mon, 26 Dec 2005 01:33:41 -0000

Hi,

I have been making video driver for VBE and currently at beginning of
that file there are codes for those VBE helpers defined in
(include/grub/i386/pc/vbe.h). As I had some issues with mixing them with
each other I renamed all kernel stubs like from grub_vbe_* to
grub_vbe_bios_* so they cannot be easily mixed.

I was thinking that is there a still need to have those helper functions
at all there? If they will be there I will use them from driver code, if
not, I will integrate the functionality to driver code. By integrating
the code to driver it would make that driver file more easier to read,
but then we lose option to use those helpers directly. One option is to
move them elsewhere, but then there is a problem what is the module name
and where.

I will update shortly (tomorrow most likely) wiki with results of the
newest API design round. After I think it is correct I will concentrate
on enhancing the terminal code to make use of newly added functionality.

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen


