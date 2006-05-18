Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fgif6-0000Ik-Jw
	for mharc-grub-devel@gnu.org; Thu, 18 May 2006 09:35:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fgif5-0000IC-81
	for grub-devel@gnu.org; Thu, 18 May 2006 09:35:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fgif3-0000HY-7l
	for grub-devel@gnu.org; Thu, 18 May 2006 09:35:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fgif3-0000HU-4Z
	for grub-devel@gnu.org; Thu, 18 May 2006 09:35:29 -0400
Received: from [207.69.195.70] (helo=pop-borzoi.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fgii9-0000HQ-10
	for grub-devel@gnu.org; Thu, 18 May 2006 09:38:41 -0400
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.103])
	by pop-borzoi.atl.sa.earthlink.net with esmtp (Exim 3.36 #10)
	id 1Fgif1-0000tp-00
	for grub-devel@gnu.org; Thu, 18 May 2006 09:35:27 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20060518122702.GA60590@meta.morph.sk>
References: <20060512132007.GA88582@meta.morph.sk>
	<200605130638.26578.okuji@enbug.org>
	<20060518122702.GA60590@meta.morph.sk>
Content-Type: text/plain
Date: Thu, 18 May 2006 08:35:25 -0500
Message-Id: <1147959325.23666.3.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 (2.6.0-1) 
Content-Transfer-Encoding: 7bit
Subject: Re: Debugging GRUB2 with GDB and QEMU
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
X-List-Received-Date: Thu, 18 May 2006 13:35:31 -0000

On Thu, 2006-05-18 at 14:27 +0200, Lubomir Kundrak wrote:
> On Sat, May 13, 2006 at 06:38:26AM +0200, Yoshinori K. Okuji wrote:
> 
> On i386 GCC generates full stack frames even with -O optizations.
> It only omits frame pointer on architectures on which it doesn't
> interfere with debugging.
> 
> I started a small HOWTO recently, so here is it: [1]. Enjoy :o)
> [1] http://NetBSD.sk/~lkundrak/misc/grub2-gdb/howto.html

This looks like very interesting stuff, but wouldn't it be better to put
this in the wiki? Please see http://grub.enbug.org.

-Hollis



