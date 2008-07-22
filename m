Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLIQf-0001Du-Eu
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 10:01:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLIQe-0001Dc-Fa
	for grub-devel@gnu.org; Tue, 22 Jul 2008 10:01:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLIQc-0001Cs-Uq
	for grub-devel@gnu.org; Tue, 22 Jul 2008 10:01:24 -0400
Received: from [199.232.76.173] (port=54697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLIQc-0001Cm-Q8
	for grub-devel@gnu.org; Tue, 22 Jul 2008 10:01:22 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:62904)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KLIQc-0004QA-8d
	for grub-devel@gnu.org; Tue, 22 Jul 2008 10:01:22 -0400
Received: from fz (e180032098.adsl.alicedsl.de [85.180.32.98])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KLIQO0Jm9-0000jN; Tue, 22 Jul 2008 16:01:10 +0200
Message-ID: <3FA357AE49694559941A663191155DE2@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080722133416.GB5524@archvile>
	<20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
Date: Tue, 22 Jul 2008 16:01:07 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-Mimeole: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+eUfBQKBSGQZL6Jaa74Itm8x/RNJ+UdAwD7K9
	EYxAYb1cLN1mkjAbaFtw2C+8drhEjW7Z27QS00qnycEDpK/AQB
	oXjsIcQf+r3d2Yo9RMtJNJZNakkuVyP
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: Issue with boot != root and chainloading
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
X-List-Received-Date: Tue, 22 Jul 2008 14:01:24 -0000

From: "Pavel Roskin" <proski@gnu.org>


> I've seen that fd1 somewhere, but I don't remember where.  I guess  
> GRUB just defaults to that value if it cannot figure out the real  
> device number of the root device.
> 

Maybe this Debian bug ? :)
For the reporter fd0 wasn't in device.map

http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=467501 


