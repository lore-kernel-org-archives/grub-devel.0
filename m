Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DgWKa-0003Pr-3L
	for mharc-grub-devel@gnu.org; Thu, 09 Jun 2005 19:21:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DgWKE-0003KT-55
	for grub-devel@gnu.org; Thu, 09 Jun 2005 19:20:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DgWK9-0003Hh-7Y
	for grub-devel@gnu.org; Thu, 09 Jun 2005 19:20:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DgWJy-0003D6-R9
	for grub-devel@gnu.org; Thu, 09 Jun 2005 19:20:23 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DgWAF-0006Ar-3N
	for grub-devel@gnu.org; Thu, 09 Jun 2005 19:10:19 -0400
Received: from inma.ucl.ac.be (localhost.localdomain [127.0.0.1])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 6E16019C8230
	for <grub-devel@gnu.org>; Fri, 10 Jun 2005 01:09:57 +0200 (CEST)
From: "Vincent Guffens" <guffens@inma.ucl.ac.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 10 Jun 2005 01:09:57 +0200
Message-Id: <20050609230545.M85450@auto.ucl.ac.be>
In-Reply-To: <87acm0prkj.fsf@student.han.nl>
References: <429C6B12.4080608@inma.ucl.ac.be> <429C949E.1080700@inma.ucl.ac.be>
	<871x7ncoh6.fsf@student.han.nl> <42A41F7E.6040403@inma.ucl.ac.be>
	<87acm0prkj.fsf@student.han.nl>
X-Mailer: Open WebMail 2.51 20050228
X-OriginatingIP: 65.166.121.198 (guffens)
MIME-Version: 1.0
Content-Type: text/plain;
	charset=iso-8859-1
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: Re: network support : memory management problem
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
X-List-Received-Date: Thu, 09 Jun 2005 23:20:40 -0000

On Wed, 08 Jun 2005 21:38:20 +0200, Marco Gerards wrote
> Vincent Guffens <guffens@inma.ucl.ac.be> writes:
> 
> > I have tested three different card: Tulip, e1000, nforce2 as well as
> > three compilers: gcc-2.95, gcc-3.0, gcc-3.3 However, the memory
> > problem is still there, and I have no idea where it comes from. It
> > varies depending on the compiler, the optimization flag, and some very
> > small changes in the code. But it is always possible to find one
> > combination of these for which the problem appears after loading a
> > linux kernel or after the command boot or after a cat of a text file
> > in the loopback device.
> 
> It can even be in some other code you did not write...  If you can
> reproduce this problem easily, it would be very nice.

yes, it is easy to reproduce, if you want to try by yourslef, you can find 
the code here:

http://www.auto.ucl.ac.be/~guffens/grub2_netboot/index.html

I will try again next week to find where the problem comes from.

> 
> --
> Marco
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel




--
         Vincent Guffens
         UCL/CESAME  +32 10 47 80 30 
         Euler Building A017



