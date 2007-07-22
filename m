Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICcXd-0008VP-PJ
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 10:36:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICcXb-0008Ux-EE
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:36:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICcXY-0008TY-Db
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:36:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICcXY-0008TC-87
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:36:08 -0400
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ICcXX-0002pN-O1
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:36:08 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id l6MEa6Bl057481
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 16:36:07 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710141052.GB8909@aragorn>
	<20070710192627.GA21168@nubol.oskuro.net>
	<20070713221616.GB20231@aragorn> <20070722093342.GA14583@aragorn>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 22 Jul 2007 16:37:41 +0200
In-Reply-To: <20070722093342.GA14583@aragorn> (Robert Millan's message of
	"Sun, 22 Jul 2007 11:33:42 +0200")
Message-ID: <87wswscxmy.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: OF disk naming scheme (Re: another regression on Efika)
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
X-List-Received-Date: Sun, 22 Jul 2007 14:36:12 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Sat, Jul 14, 2007 at 12:16:16AM +0200, Robert Millan wrote:
>> On Tue, Jul 10, 2007 at 09:26:27PM +0200, Jordi Mallach wrote:
>> > On Tue, Jul 10, 2007 at 04:10:52PM +0200, Robert Millan wrote:
>> > > What naming/numbering scheme does this follow when you add more disks?
>> > 
>> > hd, hd1, hd2. Luckily Mozillion has Firewire disks.
>> 
>> My Efika counts: hd, hd0 ...
>> 
>> IEEE 1275 does not seem to cover this.  What scheme should we follow when
>> generating device.map ?
>
> Since "hd, hd1, hd2 ..." seems to be much more common, I propose we use that
> and let user override it via device.map in case of disparity (which may only
> happen in systems with more than 1 disk).

Can we actually read via /proc or so how this mapping in reality is
realised?

--
Marco




