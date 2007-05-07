Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkzVE-0005Xh-Cg
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 05:27:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkzVC-0005W5-T2
	for grub-devel@gnu.org; Mon, 07 May 2007 05:27:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkzV9-0005Vk-6z
	for grub-devel@gnu.org; Mon, 07 May 2007 05:27:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkzV9-0005Vh-1W
	for grub-devel@gnu.org; Mon, 07 May 2007 05:27:27 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HkzO9-0004LS-Ja
	for grub-devel@gnu.org; Mon, 07 May 2007 05:20:14 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HkzO0-0008AD-FQ
	for grub-devel@gnu.org; Mon, 07 May 2007 11:20:04 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HkzPC-0000zL-LR
	for grub-devel@gnu.org; Mon, 07 May 2007 11:21:18 +0200
Date: Mon, 7 May 2007 11:21:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070507092118.GB3628@aragorn>
References: <8f1791d20705061539s71ece81dj84919b6c92b75216@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8f1791d20705061539s71ece81dj84919b6c92b75216@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Feature Request: menu.lst should be split into smaller conf
	files for the convenience and safety of distro-specific
	kernel package maintainers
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
X-List-Received-Date: Mon, 07 May 2007 09:27:31 -0000

On Sun, May 06, 2007 at 03:39:07PM -0700, Dustin Harriman wrote:
> Hello,
> 
> I use Ubuntu Linux 6.10, which comes with grub.

Please note that this list is targetted at development of GRUB 2, not GRUB
Legacy.  If you really want to discuss about the old GRUB Legacy implementation,
bug-grub is the list you need.

OTOH, note that grub.cfg (equivalent of menu.lst) handling in GRUB 2 is
dramaticaly improved in comparison with the update-grub script that Debian
provides for GRUB Legacy.  You should really check the latest developments
and propose improvements there if you find something suitable to improve.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


