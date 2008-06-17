Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8iPg-0007jA-MQ
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 17:08:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8iPb-0007eF-CJ
	for grub-devel@gnu.org; Tue, 17 Jun 2008 17:08:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8iPW-0007Xg-4r
	for grub-devel@gnu.org; Tue, 17 Jun 2008 17:08:14 -0400
Received: from [199.232.76.173] (port=32882 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8iPU-0007X9-J1
	for grub-devel@gnu.org; Tue, 17 Jun 2008 17:08:12 -0400
Received: from gateway13.websitewelcome.com ([67.18.137.85]:58273)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1K8hxw-0002aR-T4
	for grub-devel@gnu.org; Tue, 17 Jun 2008 16:39:45 -0400
Received: (qmail 10296 invoked from network); 17 Jun 2008 20:43:20 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 17 Jun 2008 20:43:20 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:34951
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1K8hxp-0005aG-Gk
	for grub-devel@gnu.org; Tue, 17 Jun 2008 15:39:37 -0500
Date: Tue, 17 Jun 2008 13:39:10 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080617133910.6858ac56@gibibit.com>
In-Reply-To: <1213731972.31285.13.camel@dv>
References: <20080617105123.6547c227@gibibit.com>
	<1213731972.31285.13.camel@dv>
X-Mailer: Claws Mail 3.4.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix grub-install to use prefix for modules dir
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
X-List-Received-Date: Tue, 17 Jun 2008 21:08:22 -0000

On Tue, 17 Jun 2008 15:46:12 -0400
Pavel Roskin <proski@gnu.org> wrote:

> On Tue, 2008-06-17 at 10:51 -0700, Colin D Bennett wrote:
> > I fixed ``grub-install`` so it can function when installed
> > to a prefix other than ``/usr/local``.  This simply meant adding
> > 
> >   --directory="${pkglibdir}
> > 
> > to the command line arguments for grub_mkimage.
> 
> The default is GRUB_LIBDIR, which is set to pkglibdir at the compile
> time.  Your patch would have no effect if anything is compiled and
> installed properly.


Ok, I tried it again with current GRUB CVS and it works.  I was working
with a CVS version from a couple of weeks ago; maybe the problem was
related to that.

Anyway, it sounds like my patch is unnecessary, so you can ignore it
now.

Regards,
Colin


