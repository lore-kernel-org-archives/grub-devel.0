Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jbbv2-0002zc-7d
	for mharc-grub-devel@gnu.org; Tue, 18 Mar 2008 09:31:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jbbv0-0002zR-T0
	for grub-devel@gnu.org; Tue, 18 Mar 2008 09:31:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jbbuz-0002z7-6z
	for grub-devel@gnu.org; Tue, 18 Mar 2008 09:31:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jbbuz-0002z4-2a
	for grub-devel@gnu.org; Tue, 18 Mar 2008 09:31:53 -0400
Received: from [67.55.143.10] (helo=thinix-laptop.local.rdi1.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <albrecht@rdi1.com>) id 1Jbbuy-00033e-NK
	for grub-devel@gnu.org; Tue, 18 Mar 2008 09:31:52 -0400
Received: from thinix-laptop.local.rdi1.com (localhost [127.0.0.1])
	by thinix-laptop.local.rdi1.com (8.14.1/8.14.1/Debian-8ubuntu1) with
	ESMTP id m2IDVn7g009804
	for <grub-devel@gnu.org>; Tue, 18 Mar 2008 08:31:49 -0500
Received: (from thinix@localhost)
	by thinix-laptop.local.rdi1.com (8.14.1/8.14.1/Submit) id
	m2IDVmK1009803
	for grub-devel@gnu.org; Tue, 18 Mar 2008 08:31:48 -0500
X-Authentication-Warning: thinix-laptop.local.rdi1.com: thinix set sender to
	albrecht@rdi1.com using -f
From: Paul Albrecht <albrecht@rdi1.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <b80f61010803171509o461b85bfqf4eed2ac3a8ae31d@mail.gmail.com>
References: <1205785592.12352.1.camel@thinix-laptop>
	<1205788836.7778.0.camel@dv> <1205791169.12850.4.camel@thinix-laptop>
	<b80f61010803171509o461b85bfqf4eed2ac3a8ae31d@mail.gmail.com>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Date: Tue, 18 Mar 2008 08:31:47 -0500
Message-Id: <1205847107.9480.1.camel@thinix-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: Does grub have to write to the boot device to boot a system?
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
X-List-Received-Date: Tue, 18 Mar 2008 13:31:55 -0000


On Mon, 2008-03-17 at 22:09 +0000, ardoRic wrote:
> On Mon, Mar 17, 2008 at 9:59 PM, Paul Albrecht <albrecht@rdi1.com> wrote:
> >
> >  On Mon, 2008-03-17 at 17:20 -0400, Pavel Roskin wrote:
> >  > On Mon, 2008-03-17 at 15:26 -0500, Paul Albrecht wrote:
> >  > > Hi,
> >  > >
> >  > > A question: Does grub have to write to the boot device to boot a system?
> >  >
> >  > No.
> >  >
> >
> >  I'm booting linux with grub and have setup a separate boot partition.
> >  After I boot the system, I md5sum'ed the boot device and compared it
> >  with one saved from a prior boot. They're always different.
> >
> >  Any idea why the md5sums for the boot device differ?
> >
> 
> if it was mounted and it's not a read-only filesystem it's quite
> probable that your OS changed something in the filesystem meta data.
> Example would be updating last mount time.
> 

That's it ... the boot partition was mounted by nautilus so at least the
mount time was updated. Thanks!

> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
-- 

Paul Albrecht


