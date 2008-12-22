Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LEkQ9-0000lc-S3
	for mharc-grub-devel@gnu.org; Mon, 22 Dec 2008 08:02:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LEkQ7-0000ib-Nk
	for grub-devel@gnu.org; Mon, 22 Dec 2008 08:02:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LEkQ6-0000hR-Sj
	for grub-devel@gnu.org; Mon, 22 Dec 2008 08:02:03 -0500
Received: from [199.232.76.173] (port=39822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LEkQ6-0000hG-NI
	for grub-devel@gnu.org; Mon, 22 Dec 2008 08:02:02 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:43569 helo=jenni1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LEkQ4-0003Wx-HD
	for grub-devel@gnu.org; Mon, 22 Dec 2008 08:02:00 -0500
Received: from [84.249.165.26] (84.249.165.26) by jenni1.inet.fi (8.5.014)
	id 48FC59C702DACED1 for grub-devel@gnu.org;
	Mon, 22 Dec 2008 15:01:55 +0200
Message-ID: <494F8FC0.8050107@nic.fi>
Date: Mon, 22 Dec 2008 15:01:52 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.18 (Windows/20081105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: incoming font engine update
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
X-List-Received-Date: Mon, 22 Dec 2008 13:02:03 -0000

Hi All,

I am about to integrate Colin's new Font Engine with additional changes
to gfxterm.

This means that current font tool chain will be obsolete and there will
be new font commands to load fonts and so on. These will be detailed in
more detail in later emails about the change. Side effects will be that
font file format will change thus invaliding old fonts and it will
affect font sizes too. Principal idea is to convert BDF fonts to GRUB 2
fonts. Normally used GNU Unifont is already provided in BDF form.

This will open the needed path for GRUB 2 Graphical Menu developed by
Colin. There are sill some patches that will need attention, but
basically almost all ground work is after that ready.

Next I will do some cleanup for the patch and try to commit it withing
couple of days.

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen


