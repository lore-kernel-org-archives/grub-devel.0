Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnoqD-0008Hb-3F
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnoqB-0008Fk-1f
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnoqA-0008FQ-HX
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnoqA-0008FN-EH
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:34 -0500
Received: from [207.69.195.66] (helo=pop-canoe.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GnoqA-00033j-4Z
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:34 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-canoe.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1Gnoq9-0003rE-00
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:08:33 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200611250446.13574.okuji@enbug.org>
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250410.21561.okuji@enbug.org> <1164425610.3827.20.camel@diesel>
	<200611250446.13574.okuji@enbug.org>
Content-Type: text/plain
Date: Fri, 24 Nov 2006 22:08:32 -0600
Message-Id: <1164427712.3827.33.camel@diesel>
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
X-List-Received-Date: Sat, 25 Nov 2006 04:08:35 -0000

On Sat, 2006-11-25 at 04:46 +0100, Yoshinori K. Okuji wrote:
> On Saturday 25 November 2006 04:33, Hollis Blanchard wrote:
> > That's exactly the point: there will be no difference. Both
> > architectures will use 64-bit types.
> 
> No. Both should use 32-bit, because GRUB transfers control in 32-bit mode. 
> Passing 64-bit addresses would be useless in this case. Note that the memory 
> map information is 64-bit even in the previous version of Multiboot Spec.

OK, I don't have a problem with this. We should clarify the spec. 
It will limit e.g. module sizes and addresses to less than 4GB, but
practically speaking I don't think that is too big a deal.

However, there are 32-bit architectures that support 36-bit addressing
(PowerPC is one of them). In some cases, physical IO is above 4GB, so
some other data structure would be required to identify those devices.
So we must remember that multiboot will not be adequate to describe an
entire system like the Open Firmware device tree does.

Do we really need x86_64-pc's "bit 17", which specifies that 64-bit
addresses are required?

-Hollis



