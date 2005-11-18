Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ed6tu-0000PV-1l
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 09:07:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ed6tp-0000Oq-HE
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:07:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ed6tn-0000OD-An
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:07:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ed6tm-0000O0-JT
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:07:30 -0500
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ed6tm-00035v-EG
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:07:30 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id CCA8819C8070
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 15:07:29 +0100 (CET)
Received: from sprbodj.inma.ucl.ac.be ([127.0.0.1])
	by localhost (sprbodj.inma.ucl.ac.be [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 25689-03 for <grub-devel@gnu.org>;
	Fri, 18 Nov 2005 15:07:25 +0100 (CET)
Received: from inma.ucl.ac.be (localhost.localdomain [127.0.0.1])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 3728019C811F
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 15:07:24 +0100 (CET)
From: "Vincent Guffens" <guffens@inma.ucl.ac.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 18 Nov 2005 15:07:24 +0100
Message-Id: <20051118140204.M73167@inma.ucl.ac.be>
In-Reply-To: <87lkzm3w3e.fsf@student.han.nl>
References: <200511181223.25566.okuji@enbug.org>
	<873blu5e97.fsf@student.han.nl>
	<20051118133128.M34488@inma.ucl.ac.be>
	<87lkzm3w3e.fsf@student.han.nl>
X-Mailer: Open WebMail 2.51 20050228
X-OriginatingIP: 155.198.117.225 (guffens)
MIME-Version: 1.0
Content-Type: text/plain;
	charset=iso-8859-1
X-Virus-Scanned: amavisd-new at csam.ucl.ac.be
Subject: Re: FOSDEM 2006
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
X-List-Received-Date: Fri, 18 Nov 2005 14:07:34 -0000

ok, here is the status :
http://www.inma.ucl.ac.be/~guffens/grub2_netboot/index.html

you can see there that it is possible to cat file and I was able to boot with
it. Also it is very easy to use the driver from etherboot. The problems are :

1) it has not changed since the 23rd of june and grub has changed a lot since
2) the code does not intgrate vey well into grub as I used a lot of code from
etherboot directly.

I should rewrite every sub component and send them one by one.


On Fri, 18 Nov 2005 14:48:53 +0100, Marco Gerards wrote
> "Vincent Guffens" <guffens@inma.ucl.ac.be> writes:
> 
> > for me, and if I find time to improve the work before that, it would be great
> > to discuss with everyone the merge from etherboot with grub2 for netboot
support.
> 
> Cool!  What's the status of netboot support?  Perhaps it would be 
> nice if at least some part of it can be merged or so?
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



