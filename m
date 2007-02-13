Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HGo1Z-0003rW-S5
	for mharc-grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HGo1Z-0003rR-7g
	for grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HGo1W-0003rF-M2
	for grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HGo1W-0003rC-EI
	for grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:06 -0500
Received: from pop-gadwall.atl.sa.earthlink.net ([207.69.195.61])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HGo1V-0007DE-TV
	for grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:06 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=[192.168.0.2])
	by pop-gadwall.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1HGo1U-0004xa-00
	for grub-devel@gnu.org; Mon, 12 Feb 2007 22:08:04 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ef4cc8c10702081125g72b0a681k347e1f2a2d33186a@mail.gmail.com>
References: <ef4cc8c10702081125g72b0a681k347e1f2a2d33186a@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 12 Feb 2007 21:08:03 -0600
Message-Id: <1171336083.14991.1.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.2.1 (2.8.2.1-3.fc6) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Solaris 8 (1)
Subject: Re: Adapting GRUB to boot directly from RAM in protected mode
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
X-List-Received-Date: Tue, 13 Feb 2007 03:08:09 -0000

On Thu, 2007-02-08 at 11:25 -0800, Patrick Connolly wrote:
> Can anyone think of a straightforward way to modify GRUB to boot a
> linux kernel directly from RAM in protected mode?
> 
> We have an embedded system with a special BIOS that places a file (any
> file) at a fixed location in RAM and executes it (in protected mode)
> starting at that same fixed location.  We'd like the file to be a
> linux kernel (with boot code) and we're wondering if GRUB could be
> adapted to do this.  We realize that some assembly-level modifications
> would be needed but we aren't sure how extensive those modifications
> might be expected to be.  

You should be able to easily write a simple loader for GRUB2. No idea
about GRUB Legacy.

-Hollis



