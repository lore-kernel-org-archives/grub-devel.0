Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBxUD-0000jn-Ef
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 16:27:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBxUA-0000h3-4x
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:27:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBxU5-0000e4-1j
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:27:13 -0500
Received: from [199.232.76.173] (port=57512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBxU4-0000e0-Vm
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:27:08 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:57352
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NBxU4-0005FV-Ie
	for grub-devel@gnu.org; Sat, 21 Nov 2009 16:27:08 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 2CF702890654F
	for <grub-devel@gnu.org>; Sat, 21 Nov 2009 22:27:07 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 645387D21; Sat, 21 Nov 2009 21:27:12 +0000 (GMT)
Date: Sat, 21 Nov 2009 21:27:12 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091121212712.GA25254@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: merging of gettext branch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 21:27:14 -0000


Hello,

My gettext branch:
bzr.savannah.gnu.org/srv/bzr/grub/people/cpina/gettext/

Is currently synchronized with Robert's changes and working.

To test it I usually do:
-----
cp po/ca.mo ../img/boot/grub/locale
rm /tmp/grub-rescue-cdrom.iso
./grub-mkrescue --override-directory=`pwd` --output=/tmp/grub-rescue-cdrom.iso ../img/
qemu -cdrom /tmp/grub-rescue-cdrom.iso
-----

And the sentence "Use the %C and %C keys to select which entry is
highlighted." appears in catalan, if the grub.cfg contains:
-----
set locale_dir=/boot/grub/locale
set lang=ca
insmod gettext
-----

(mmm... locale_dir could be hard coded)

Some suggestions before merging? Once merged I will gettize more string
in the loader and other utilities. And fix whatever is needed that we
have not spotted :-/

-- 
Carles Pina i Estany
	http://pinux.info


