Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BPGKx-0000hB-Vv
	for mharc-grub-devel@gnu.org; Sun, 16 May 2004 03:45:32 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BPGKv-0000eM-Dz
	for grub-devel@gnu.org; Sun, 16 May 2004 03:45:29 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BPGKP-0000EM-Hp
	for grub-devel@gnu.org; Sun, 16 May 2004 03:45:28 -0400
Received: from [61.1.128.45] (helo=bgl1mr1-a-fixed.sancharnet.in)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BPGKO-0000CP-NF
	for grub-devel@gnu.org; Sun, 16 May 2004 03:44:57 -0400
Received: from conversion-daemon.bgl1mr1-a-fixed.sancharnet.in by
	bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	id <0HXS00D01QN19W@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Sun, 16 May 2004 13:14:54 +0530 (IST)
Received: from 61.1.74.4 ([61.1.74.4]) by bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	with ESMTPA id <0HXS007OUQUR1W@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Sun, 16 May 2004 13:14:54 +0530 (IST)
Date: Sun, 16 May 2004 13:14:47 +0530
From: Shivram Khandeparker <shivramk@sancharnet.in>
In-reply-to: <87y8ntzbmb.fsf@marco.marco-g.com>
Sender: shivramk@sancharnet.in
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <200405161314.47778.shivramk@sancharnet.in>
MIME-version: 1.0
Content-type: text/plain; charset=iso-8859-1
Content-transfer-encoding: 7BIT
Content-disposition: inline
User-Agent: KMail/1.5
References: <200405160119.11048.shivramk@sancharnet.in>
	<87y8ntzbmb.fsf@marco.marco-g.com>
Subject: Re: Issues in implementing VESA support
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
X-List-Received-Date: Sun, 16 May 2004 07:45:30 -0000

On Sunday 16 May 2004 01:49, Marco Gerards wrote:

> If there are no copyright issues, you can just copy them.  I am not
> sure if the person that wrote that code assigned his copyrights to the
> FSF.  If you know that, just copy it.  Otherwise Okuji can tell us.
>

The copyright is with the FSF (AFAIK). But the real question was  
where do i put the code - in startup.S or my own .S file?

Since you mentioned assigning the copyright to FSF. How do i do that?

> It looks to me that this is a bitmap font.  Please have a look at
> `write_font' in grub2/term/i386/pc/vga.c.  Hopefully this code is
> clear to you.  I hope the plan switching code does not confuse you, I
> am not sure if you need that for VESA (or some VESA modes).

Hmmm.. looks like we are using pff coz i see this ruby script called
unifont2pff in util directory. Googling about pff did not return anything
useful. Though i did find info on unifont. I think i can figure out this
pff thing from the code, but any help would really be useful.

Il get back if i have any problems.

regdards
Shivram


