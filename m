Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B7iV3-0006mp-2N
	for mharc-grub-devel@gnu.org; Sun, 28 Mar 2004 17:11:25 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B7iV0-0006mB-He
	for grub-devel@gnu.org; Sun, 28 Mar 2004 17:11:22 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B7iUS-0006O3-QZ
	for grub-devel@gnu.org; Sun, 28 Mar 2004 17:11:20 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B7iUS-0006My-9j
	for grub-devel@gnu.org; Sun, 28 Mar 2004 17:10:48 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 10BA98873
	for <grub-devel@gnu.org>; Mon, 29 Mar 2004 00:10:55 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 26837-02 for <grub-devel@gnu.org>;
	Mon, 29 Mar 2004 00:10:54 +0200 (CEST)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 04405886B
	for <grub-devel@gnu.org>; Mon, 29 Mar 2004 00:10:54 +0200 (CEST)
Received: from marco.marco-g.com (1Cust155.tnt29.rtm1.nld.da.uu.net
	[213.116.152.155]) by mail.han.nl (Postfix) with ESMTP id 81BA9C046
	for <grub-devel@gnu.org>; Mon, 29 Mar 2004 00:10:45 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 29 Mar 2004 00:12:28 +0200
Message-ID: <87zna0mxir.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: PPC Port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 28 Mar 2004 22:11:23 -0000

Hi,

Some minutes ago I've committed the PPC port of GRUB 2.  It is not
completely done yet, this mail is to describe some bugs and short
comings of it.

- After the configure test the endian in config.h is not correct, you
  need to manually correct this after running configure.

- There is some problem with linking, for some weird reason only
  cross compiling works for me.

- It allocates memory that should not be allocated. (resulting in a
  crash in some cases).

- There is no loader yet.  I have written a linux loader, but it is
  far from done.

- Some things in the firmware are not clear to me yet.  I marked those
  with XXX.

- Modules.

But there is a lot that does work.  And that is just as important:

- Johan's ieee1275 functions.

- Accessing the disks like "cd", "hd" "ultra0", etc.  Just by using
  aliases instead of stupid device paths. :)

- Apple partition support.

- Console support (Capable of displaying the menu).


If someone has a question about this port, please ask me.
Unfortunately I won't have much time for GRUB hacking next months
because I'm quite busy with some other projects.  Do not worry, I will
come back and implement all missing features and every required
feature one can think of. :)

Thanks,
Marco




