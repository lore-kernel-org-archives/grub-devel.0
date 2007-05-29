Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HtA45-00061V-I9
	for mharc-grub-devel@gnu.org; Tue, 29 May 2007 18:21:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HtA44-00061D-00
	for grub-devel@gnu.org; Tue, 29 May 2007 18:21:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HtA43-00060z-1V
	for grub-devel@gnu.org; Tue, 29 May 2007 18:21:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HtA42-00060w-T4
	for grub-devel@gnu.org; Tue, 29 May 2007 18:21:14 -0400
Received: from smtp01.maxnet.net.nz ([202.89.32.6])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1HtA42-00041R-Da
	for grub-devel@gnu.org; Tue, 29 May 2007 18:21:14 -0400
Received: from [192.168.0.50] (202-78-151-54.cable.telstraclear.net
	[202.78.151.54])
	by smtp01.maxnet.net.nz (Postfix) with ESMTP id 7741472ADE6
	for <grub-devel@gnu.org>; Wed, 30 May 2007 10:21:12 +1200 (NZST)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <pan.2007.05.29.11.00.24@robots.org.uk>
References: <1180320551.24543.8.camel@xerces>
	<1180406222.19258.55.camel@localhost.localdomain>
	<pan.2007.05.29.11.00.24@robots.org.uk>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Wed, 30 May 2007 10:21:11 +1200
Message-Id: <1180477271.5050.41.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Re: patch for partmap probing on RAID/LVM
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
X-List-Received-Date: Tue, 29 May 2007 22:21:16 -0000

On Tue, 2007-05-29 at 11:00 +0000, Sam Morris wrote:
> On Tue, 29 May 2007 14:37:02 +1200, Centurion Computer Technology (2005)
> Ltd wrote:
> 
> > On Mon, 2007-05-28 at 03:49 +0100, Sam Morris wrote:
> >> Here's the beginning of a patch for grub-probe itself to make it handle
> >> RAID/LVM more intelligently. This will work for the most common
> >> use-cases; the comments describe an idea to make the probing process
> >> recursive to handle more interesting situations such as LVM-on-RAID.
> > 
> > I assume this isn't complete or working yet.
> 
> Well, it works well enough for me at the moment, but it's not complete. 
> _How_ complete it will get depends on how thoroughly you want grub to 
> search for possible partition maps, lvm and raid layouts, etc...

I patched built and installed the debian package however I still
couldn't get it to detect the raided disks.  Are there other files that
need to be patched as well??



-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



