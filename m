Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnoIS-00078T-Pj
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnoIQ-00078G-Mu
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnoIN-000784-4J
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnoIN-000781-0A
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:39 -0500
Received: from [207.69.195.61] (helo=pop-gadwall.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GnoIM-0004oy-P8
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:38 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-gadwall.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GnoIJ-0002PB-00
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:33:35 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200611250410.21561.okuji@enbug.org>
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<4564B959.10102@sun.com> <1164420570.3827.16.camel@diesel>
	<200611250410.21561.okuji@enbug.org>
Content-Type: text/plain
Date: Fri, 24 Nov 2006 21:33:30 -0600
Message-Id: <1164425610.3827.20.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Sat, 25 Nov 2006 03:33:43 -0000

On Sat, 2006-11-25 at 04:10 +0100, Yoshinori K. Okuji wrote:
> On Saturday 25 November 2006 03:09, Hollis Blanchard wrote:
> > On Wed, 2006-11-22 at 12:55 -0800, Joe Bonasera wrote:
> > > If grub2 really needs to make the
> > > format/content variant, I would much rather see it vary based on the
> > > target OS type. Or better yet, just always use the larger size data
> > > types/content - even for 32 bit booting.
> >
> > I agree; I think experience has shown that not changing the data size at
> > all is the best solution. That will also simplify the GRUB
> > implementation, and I will make that change (to code and spec) soon.
> 
> I disagree. Please don't make such a change. I'm not willing to make 
> difference between i386 and x86_64 in the Multiboot Specification.

That's exactly the point: there will be no difference. Both
architectures will use 64-bit types.

The wording in question is this:
        "a boot loader must follow natural address size which is defined
        on each architecture"
        
        "a boot loader must define the address size as 32-bit and 64-bit
        for ELF32 and ELF64, respectively"
        
        etc.

-Hollis



