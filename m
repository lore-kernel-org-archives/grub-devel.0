Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BZ6By-0003Xc-OR
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2004 06:56:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BZ6Bw-0003X2-Gp
	for grub-devel@gnu.org; Sat, 12 Jun 2004 06:56:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BZ6Bu-0003WX-Ty
	for grub-devel@gnu.org; Sat, 12 Jun 2004 06:56:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BZ6Bu-0003WD-SB
	for grub-devel@gnu.org; Sat, 12 Jun 2004 06:56:50 -0400
Received: from [193.77.5.150] (helo=guardian.hermes.si)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BZ6Ai-0003BP-E6
	for grub-devel@gnu.org; Sat, 12 Jun 2004 06:55:37 -0400
Received: from primus.hermes.si (primus.hermes.si [193.77.5.98])
	by guardian.hermes.si (8.9.3/8.9.3) with ESMTP id MAA22845
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 12:55:23 +0200 (METDST)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by primus.hermes.si (Postfix) with ESMTP id C5B0D73C6F
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 12:55:18 +0200 (CEST)
Received: from primus.hermes.si ([127.0.0.1])
	by localhost (primus.hermes.si [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 18197-09 for <grub-devel@gnu.org>;
	Sat, 12 Jun 2004 12:55:18 +0200 (CEST)
Received: from piramida.hermes.si (piramida.hermes.si [10.49.197.3])
	by primus.hermes.si (Postfix) with ESMTP id 76A0D73C6C
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 12:55:18 +0200 (CEST)
Received: by piramida.hermes.si with Internet Mail Service (5.5.2657.72)
	id <MT4R7JP6>; Sat, 12 Jun 2004 12:55:20 +0200
Message-ID: <600B91D5E4B8D211A58C00902724252C01BC06C7@piramida.hermes.si>
From: David Balazic <david.balazic@hermes.si>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Sat, 12 Jun 2004 12:55:20 +0200
MIME-Version: 1.0
X-Mailer: Internet Mail Service (5.5.2657.72)
Content-Type: text/plain
X-Virus-Scanned: by amavisd-new at hermes.si (internal)
Subject: RE: Grub 1 troubleshooting, linux boot delayed problem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Sat, 12 Jun 2004 10:56:52 -0000



> ----------
> From:
> grub-devel-bounces+david.balazic=hermes.si@gnu.org[SMTP:grub-devel-bounces
> +david.balazic=hermes.si@gnu.org] on behalf of Yoshinori K.
> Okuji[SMTP:okuji@enbug.org]
> Reply To: 	The development of GRUB 2
> Sent: 	11. junij 2004 16:56
> To: 	The development of GRUB 2
> Subject: 	Re: Grub 1 troubleshooting, linux boot delayed problem
> 
> On Friday 11 June 2004 16:30, David Balazic wrote:
> > I found nothing useful on the web site. I also read the manual and
> > found nothing
> > useful. I will read the source code as next, but I hoped someone can
> > give some hints
> > here first ...
> 
> http://www.gnu.org/software/grub/grub.html#bugs
> 
> Could you tell me how you interpreted this paragraph? I'd like to know 
> this to improve the paragraph. I guess there must be something bad in 
> the web site, since so many people misunderstand it.
> 
I checked the Bug Tracking System  and the FAQ and the manual, none of it
helped,
so I decided to ask someone. And that someon it this mail list since no
better choice
was mentioned on the web site.

Improvement :
 - in text "read the chapter Reporting bugs in the manual." the words
"Reporting bugs"
  could be a link to the corresponding part of the manual

"Once you have realized ..." interesting choice of words ;-)


Besides, I tried a to boot another, older kernel and it does not have the
described problem,
so you can all calm down, this is not a grub problem, but a linux kernel
problem.

Sorry for wasting your time.
Regards,
David


