Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gnpfs-0008Pd-0e
	for mharc-grub-devel@gnu.org; Sat, 25 Nov 2006 00:02:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gnpfp-0008PU-Bp
	for grub-devel@gnu.org; Sat, 25 Nov 2006 00:01:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gnpfm-0008PI-S7
	for grub-devel@gnu.org; Sat, 25 Nov 2006 00:01:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gnpfm-0008PF-N8
	for grub-devel@gnu.org; Sat, 25 Nov 2006 00:01:54 -0500
Received: from [207.69.195.72] (helo=pop-sarus.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnpfm-0002ww-5M
	for grub-devel@gnu.org; Sat, 25 Nov 2006 00:01:54 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-sarus.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1Gnpfl-0002Ea-00
	for grub-devel@gnu.org; Sat, 25 Nov 2006 00:01:53 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200611250536.24471.okuji@enbug.org>
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250446.13574.okuji@enbug.org> <1164427712.3827.33.camel@diesel>
	<200611250536.24471.okuji@enbug.org>
Content-Type: text/plain
Date: Fri, 24 Nov 2006 23:01:52 -0600
Message-Id: <1164430912.3827.36.camel@diesel>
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
X-List-Received-Date: Sat, 25 Nov 2006 05:01:57 -0000

On Sat, 2006-11-25 at 05:36 +0100, Yoshinori K. Okuji wrote:
> On Saturday 25 November 2006 05:08, Hollis Blanchard wrote:
> > OK, I don't have a problem with this. We should clarify the spec.
> > It will limit e.g. module sizes and addresses to less than 4GB, but
> > practically speaking I don't think that is too big a deal.
> 
> I agree, although I don't know what will happen in the future. ;) 

In the future we can provide tags like "MODULE64", which will use 64-bit
values instead of 32-bit. (Maybe a bad example, but you get the idea. :)

Along that line of thinking, we should explicitly identify data widths
in each tag, rather than a generic "everything is 32-bit unless
specified otherwise".

-Hollis



