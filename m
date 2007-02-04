Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HDatP-0003mq-Q1
	for mharc-grub-devel@gnu.org; Sun, 04 Feb 2007 01:30:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HDatN-0003ma-Sm
	for grub-devel@gnu.org; Sun, 04 Feb 2007 01:30:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HDatM-0003mN-8H
	for grub-devel@gnu.org; Sun, 04 Feb 2007 01:30:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HDatM-0003mK-60
	for grub-devel@gnu.org; Sun, 04 Feb 2007 01:30:24 -0500
Received: from smtp6-g19.free.fr ([212.27.42.36])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HDatL-00065E-Se
	for grub-devel@gnu.org; Sun, 04 Feb 2007 01:30:24 -0500
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp6-g19.free.fr (Postfix) with ESMTP id D11474329A
	for <grub-devel@gnu.org>; Sun,  4 Feb 2007 07:30:22 +0100 (CET)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1HDaxO-000182-00
	for <grub-devel@gnu.org>; Sun, 04 Feb 2007 07:34:34 +0100
Date: Sun, 4 Feb 2007 07:34:34 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070204063434.GB4326@saphi>
References: <20060419-172735.sv33391.66041@savannah.gnu.org>
	<20070102212114.GF4946@bouh.residence.ens-lyon.fr>
	<20070103120925.GJ25718@fencepost.gnu.org>
	<200701261946.59422.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200701261946.59422.okuji@enbug.org>
User-Agent: Mutt/1.5.9i
From: Tristan Gingold <tgingold@free.fr>
X-detected-kernel: Linux 2.4-2.6
Subject: Re: Xen vs. GRUB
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
X-List-Received-Date: Sun, 04 Feb 2007 06:30:26 -0000

On Fri, Jan 26, 2007 at 07:46:59PM +0100, Yoshinori K. Okuji wrote:
> On Wednesday 03 January 2007 13:09, Thomas Schwinge wrote:
> > Is there a consensus that GRUB (or rather GRUB2) should be ported to
> > allow them to run in a Xen environment?
> 
> Sorry for my late response. Personally, I think it is a good idea to port GRUB 
> 2 to Xen. Xen is just a firmware from GRUB's point of view, so it should not 
> be very difficult to do.
Humm, you have to write a few device drivers...

What is the point in porting grub to xen ?  Xen directly loads the kernel and
Xen comes with pygrub (a grub clone in python) which allows the user to
choose kernel and set parameters.  (Although I have never tried it).

Tristan.


