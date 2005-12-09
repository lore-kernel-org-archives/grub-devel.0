Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkrLp-0000av-JS
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2005 18:08:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkrLn-0000aH-9a
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:08:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkrLl-0000Zp-Tc
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:08:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkrLl-0000Zh-OG
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:08:25 -0500
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkrN2-0001tT-IV
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:09:44 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id jB9N7tBu027637;
	Fri, 9 Dec 2005 18:07:55 -0500
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id jB9N7tV13807; 
	Fri, 9 Dec 2005 18:07:55 -0500
Received: from localhost.localdomain (vpn83-126.boston.redhat.com
	[172.16.83.126])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	jB9N7t7q009557; Fri, 9 Dec 2005 18:07:55 -0500
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.13.5/8.13.4) with ESMTP id jB9N7mg2005375; 
	Fri, 9 Dec 2005 18:07:52 -0500
From: Peter Jones <pjones@redhat.com>
To: Hollis Blanchard <hollis@penguinppc.org>
In-Reply-To: <200512091649.19820.hollis@penguinppc.org>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
	<200512091649.19820.hollis@penguinppc.org>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Fri, 09 Dec 2005 18:07:47 -0500
Message-Id: <1134169667.4975.10.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.4.2 (2.4.2-2) 
Content-Transfer-Encoding: 7bit
Cc: grub-devel@gnu.org
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Fri, 09 Dec 2005 23:08:27 -0000

On Fri, 2005-12-09 at 16:49 -0600, Hollis Blanchard wrote:
> On Thursday 08 December 2005 10:27, Peter Jones wrote:
> >
> > That being said, what's the reasoning for using this uncommon and
> > lossely defined extension in the first place?  The way GRUB (both 2 and
> > Legacy) uses nested functions, it's no better than just having a method
> > vector, and certainly not easier to read.
> 
> I do find nested functions very easy to read...
> 
> What do you mean by "method vector"?

Something along the lines of linux's "struct file_operations".

> > Would you be amicable to patches which
> > change code from using nested functions to a more C-like implementation?
> > (I don't mean like the patch in my current GRUB Legacy package;
> > something cleaner than that hacky approach.)
> 
> Do you have any specific ideas? I'm very interested, but I honestly don't know 
> how it could be done (other than the method you described of creating custom 
> structs and passing pointers to those).

Why other than that?  It works very cleanly in a great many programs...

> > > Enable the executable stack using:
> > > 1) Set some bit in the ELF file so the OS knows we want this
> > >   (that's what linux does).
> > > 2) Enable it using some function.
> > > 3) Creating our own stack.
> >
> > There's a major point of contention being ignored here.  OS vendors
> > don't want to ship executables which require an executable stack.  Full
> > stop.
> 
> Would be alright if we could enable execute permission only on the specific 
> pages needed (as known by GCC)? GCC provides an ENABLE_EXECUTE_STACK macro, 
> but it seems that is not currently used on Linux. It is used on the various 
> BSDs.

It would be functional, but again we'd have security concerns.

Sure, we're maybe being a little paranoid, but "they" really are out to
get us, and being paranoid has worked very well for us so far.

-- 
  Peter



