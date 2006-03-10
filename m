Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHkDR-0005us-En
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 11:11:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHkDN-0005tK-NV
	for grub-devel@gnu.org; Fri, 10 Mar 2006 11:11:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHkDI-0005qN-Il
	for grub-devel@gnu.org; Fri, 10 Mar 2006 11:11:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHk6M-0001oX-Ck
	for grub-devel@gnu.org; Fri, 10 Mar 2006 11:04:26 -0500
Received: from [132.67.192.248] (helo=cs.tau.ac.il)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FHju0-0005WG-8l
	for grub-devel@gnu.org; Fri, 10 Mar 2006 10:51:40 -0500
Received: from localhost.localdomain (soul.cs.tau.ac.il [132.67.192.131])
	by cs.tau.ac.il (Postfix) with ESMTP id 4E87587BAA8
	for <grub-devel@gnu.org>; Fri, 10 Mar 2006 17:45:11 +0200 (IST)
Received: by localhost.localdomain (Postfix, from userid 3759)
	id 0BF43822612; Fri, 10 Mar 2006 17:45:10 +0200 (IST)
Date: Fri, 10 Mar 2006 17:45:10 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060310154510.GA11141@soul.cs.tau.ac.il>
References: <44100C67.6000402@itwm.fraunhofer.de> <878xriwfyv.fsf@xs4all.nl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <878xriwfyv.fsf@xs4all.nl>
User-Agent: Mutt/1.5.6+20040907i
From: didi@tau.ac.il (Yedidyah Bar-David)
Subject: Re: Status of UNDI Support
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
X-List-Received-Date: Fri, 10 Mar 2006 16:11:44 -0000

On Fri, Mar 10, 2006 at 03:07:36PM +0100, Marco Gerards wrote:
> Martin Vogt <vogt@itwm.fraunhofer.de> writes:
> > Isnt it possible to re-use some UNDI support from pxelinux and put it
> > into grub2?

While I do not know the internals of grub2, I guess some parts of it run
in protected mode, while pxelinux is realmode only. I think this means
it won't be easy to use parts of it.

> 
> I don't know.  I think it is better that we write it ourselves, it
> does not appear too hard to implement...

Looking at the sources of pxelinux, it seems somewhat more complex than
what you can tell from reading the specs, mainly because you want, as
reasonably as possible, to support also buggy PXE stacks etc. So while
it's probably not that hard, it would make sense to look at pxelinux for
reference if not for the code.

I personally was a user of both etherboot, grub with etherboot drivers
and grub with undi (which indeed did not work well for me back then - I
did not try it recently), and I agree it would make more sense for grub2
to support undi only, unlike grub legacy which tried to support
everything etherboot supported, which was probably too much
synchronization work and therefore did not work well.
-- 
Didi



