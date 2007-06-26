Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I37La-0000NP-Nj
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2007 05:28:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I37LY-0000MQ-FM
	for grub-devel@gnu.org; Tue, 26 Jun 2007 05:28:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I37LW-0000Li-OU
	for grub-devel@gnu.org; Tue, 26 Jun 2007 05:28:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I37LW-0000Ld-CW
	for grub-devel@gnu.org; Tue, 26 Jun 2007 05:28:26 -0400
Received: from os.inf.tu-dresden.de ([141.76.48.99])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adam@os.inf.tu-dresden.de>) id 1I37LV-0005wu-Ro
	for grub-devel@gnu.org; Tue, 26 Jun 2007 05:28:26 -0400
Received: from erwin.inf.tu-dresden.de ([141.76.48.80])
	by os.inf.tu-dresden.de with esmtps (TLSv1:AES256-SHA:256) (Exim 4.67)
	id 1I37LR-000133-Nu
	for grub-devel@gnu.org; Tue, 26 Jun 2007 11:28:21 +0200
Received: from adam by erwin.inf.tu-dresden.de with local (Exim 4.63)
	(envelope-from <adam@erwin.inf.tu-dresden.de>) id 1I37LR-0003Yq-GX
	for grub-devel@gnu.org; Tue, 26 Jun 2007 11:28:21 +0200
Date: Tue, 26 Jun 2007 11:28:21 +0200
From: Adam Lackorzynski <adam@os.inf.tu-dresden.de>
To: grub-devel@gnu.org
Message-ID: <20070626092821.GD14071@os.inf.tu-dresden.de>
References: <20070626055844.GA29262@aragorn>
	<20070626090126.GA2579@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20070626090126.GA2579@ws3.vdp.com>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: netboot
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
X-List-Received-Date: Tue, 26 Jun 2007 09:28:28 -0000


On Tue Jun 26, 2007 at 17:01:26 +0800, Bean wrote:
> On Tue, Jun 26, 2007 at 07:58:44AM +0200, Robert Millan wrote:
> > 
> > In the wiki there's a link titled "GRUB2 netboot development" that points
> > to:
> > 
> >   http://www.inma.ucl.ac.be/~guffens/grub2_netboot/index.html
> > 
> >   (broken link)
> > 
> > Anyone knows what did this contain?  Is there uncommitted work for network
> > support there?  Who's guffens?
> 
> I found an old article on this subject:
> 
> http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00020.html
> 
> It seems that vincent guffens has ported a glue to bind grub2 and etherboot
> together. However, it's no longer maintained, and the patch is nowhere to be
> found.
> 
> But porting etherboot to grub2 may not be that difficult after all, we can
> use the driver from etherboot, and the glue code from Grub Legacy. The problem
> is etherboot used in Grub Legacy is very old (5.0.5). The data structure has
> changed a lot since then, so the glue code needs to be modified accordingly.
> 
> There is another method, that is to rely on PXE sevice. I have written a
> PXE driver for grub4dos, it uses real mode service provided by PXE stack to
> access remote files, for example, to load a kernel from server, uses:
> 
> kernel (pd)/vmlinuz
> init (pd)/initrd
> 
> The advantage of this methid is that it doesn't rely on network card, the PXE
> stack handles difference internally. The disadvantage is that the stack is
> present only when booting from PXE ROM (hardware rom or software rom from
> etherboot).

There's also the PXE implementation in my patched grub1 version:

http://os.inf.tu-dresden.de/~adam/grub/0.97/

The grub-0.97-os.3.README has some more infos, version os.5 is the current
released version.


Adam
-- 
Adam                 adam@os.inf.tu-dresden.de
  Lackorzynski         http://os.inf.tu-dresden.de/~adam/


