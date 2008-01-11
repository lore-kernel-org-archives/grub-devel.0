Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDN4i-0004wF-4Q
	for mharc-grub-devel@gnu.org; Fri, 11 Jan 2008 11:49:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDN4g-0004vg-9k
	for grub-devel@gnu.org; Fri, 11 Jan 2008 11:49:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDN4e-0004uv-HG
	for grub-devel@gnu.org; Fri, 11 Jan 2008 11:49:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDN4e-0004uq-9P
	for grub-devel@gnu.org; Fri, 11 Jan 2008 11:49:40 -0500
Received: from wp050.webpack.hosteurope.de ([80.237.132.57])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <uwe@hermann-uwe.de>) id 1JDN4d-0000N1-Us
	for grub-devel@gnu.org; Fri, 11 Jan 2008 11:49:40 -0500
Received: from dslb-084-056-027-160.pools.arcor-ip.net ([84.56.27.160]
	helo=greenwood); authenticated
	by wp050.webpack.hosteurope.de running ExIM using esmtpsa
	(TLSv1:DES-CBC3-SHA:168)
	id 1JDN4b-0008WR-Dn; Fri, 11 Jan 2008 17:49:37 +0100
Date: Fri, 11 Jan 2008 17:49:40 +0100
From: Uwe Hermann <uwe@hermann-uwe.de>
Sender: Uwe Hermann <uwe@hermann-uwe.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080111164940.GC20696@greenwood>
References: <94a0ccbc0801080808t3cca167bg6ceea43e791ef56e@mail.gmail.com>
	<20080108202645.GB22878@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080108202645.GB22878@thorin>
User-Agent: Mutt/1.5.17 (2007-12-11)
X-bounce-key: webpack.hosteurope.de;uwe@hermann-uwe.de;1200070179;5b30f25d;
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: Grub Security Modules :)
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
X-List-Received-Date: Fri, 11 Jan 2008 16:49:42 -0000

On Tue, Jan 08, 2008 at 09:26:45PM +0100, Robert Millan wrote:
> On Tue, Jan 08, 2008 at 04:08:35PM +0000, Oleg Strikov wrote:
> > Good Day!
> > I'm gonna create some grub2 security extensions to make fully functional High
> > Assurance Bootloader. Now a have some pre-alpha code, but it seems to be
> > functional in short time.
> > I'm exporting some code from gnupg (gpl v.3) project (RSA and MD5 impl). Is
> > it correct?
> > 
> > Will it be usable for grub2 development?
> 
> Hi Oleg!
> 
> What is a High Assurance Bootloader ?

Yep, good question.

Is this related to TPMs and stuff? If so, please check

  http://sourceforge.net/projects/trustedgrub
  http://trousers.sourceforge.net/grub.html

Does the functionality overlap? What's the status of
TrustedGRUB? Should the projects be merged? etc. etc.


Uwe.
-- 
http://www.hermann-uwe.de  | http://www.holsham-traders.de
http://www.crazy-hacks.org | http://www.unmaintained-free-software.org


