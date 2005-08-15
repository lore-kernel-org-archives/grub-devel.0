Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4gR7-0000P1-Io
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 10:59:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4gOv-0000CA-KD
	for grub-devel@gnu.org; Mon, 15 Aug 2005 10:57:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4gOi-00006O-VS
	for grub-devel@gnu.org; Mon, 15 Aug 2005 10:57:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4gOi-0008SH-NA
	for grub-devel@gnu.org; Mon, 15 Aug 2005 10:57:08 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4gOH-0005o4-Bk
	for grub-devel@gnu.org; Mon, 15 Aug 2005 10:56:41 -0400
Received: from inma.ucl.ac.be (localhost.localdomain [127.0.0.1])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 3F6C419C8135
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 16:40:49 +0200 (CEST)
From: "Vincent Guffens" <guffens@inma.ucl.ac.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 15 Aug 2005 16:40:49 +0200
Message-Id: <20050815143155.M53460@auto.ucl.ac.be>
In-Reply-To: <d83f949a8d6aa2ca3a0b89be42c73a1e@penguinppc.org>
References: <42FB1DF1.5030400@inma.ucl.ac.be>
	<d83f949a8d6aa2ca3a0b89be42c73a1e@penguinppc.org>
X-Mailer: Open WebMail 2.51 20050228
X-OriginatingIP: 213.213.238.70 (guffens)
MIME-Version: 1.0
Content-Type: text/plain;
	charset=iso-8859-1
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: Re: [PATCH] set correct gcc version in INSTALL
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
X-List-Received-Date: Mon, 15 Aug 2005 14:59:36 -0000

On Sun, 14 Aug 2005 22:29:41 -0500, Hollis Blanchard wrote
> On Aug 11, 2005, at 4:44 AM, Vincent Guffens wrote:
> 
> > The first reference I could find in the gcc doc about unnamed union  
> > was in 3.1.1,
> >
> > http://gcc.gnu.org/onlinedocs/gcc-3.1.1/gcc/Unnamed- 
> > Fields.html#Unnamed%20Fields
> >
> > If someone is however interrested, I have a version of grub (at least  
> > 6 months old) which compiles with 2.95.
> 
> I can check this in, but it seems like it would be even better to 
> avoid  unnamed unions. How big was the patch? I guess it was mostly 
> filesystem  code?
>

yes it was. In fact I realize that I sent the patch already to the list. The
previous post is there :
http://lists.gnu.org/archive/html/grub-devel/2005-03/msg00001.html

Nothing was changed at that time. Maybe having the support for 2.95 isn't
worth the change ?

 
> -Hollis
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel




--
         Vincent Guffens
         UCL/CESAME  +32 10 47 80 30 
         Euler Building A017



