Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtqNK-0005zD-Gd
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 17:41:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtqNI-0005z0-NG
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:41:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtqNE-0005yo-5S
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:41:00 -0400
Received: from [199.232.76.173] (port=53037 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtqNE-0005yl-2e
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:40:56 -0400
Received: from fed1rmmtao103.cox.net ([68.230.241.43]:58303)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LtqND-00087E-Kq
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:40:55 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao103.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP
	id <20090414214052.UKYE4363.fed1rmmtao103.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 17:40:52 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id fZgr1b0071Wz6ty04ZgrfF; Tue, 14 Apr 2009 17:40:51 -0400
X-Authority-Analysis: v=1.0 c=1 a=A94SNzUAiAkA:10 a=_0E9lToBiFoA:10
	a=mDV3o1hIAAAA:8 a=kIjquZZXi4KzJXUgUsgA:9 a=CmCINLkUHhVluk3NztgA:7
	a=Y5AwGeXbGzIIDe1ZMH4rXmUcTkoA:4 a=7mayv77iRtYA:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id F164A806BA72
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 21:40:50 +0000 (UTC)
References: <1239486733.3685.3.camel@fz.local>
	<1239623075.3747.16.camel@fz.local>
	<7abf96460904140121v309ae45dj9ee782221b3c2a77@mail.gmail.com>
Message-ID: <cone.1239745250.835145.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 14 Apr 2009 14:40:50 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] remove BSD partition number from
 install_drive/grub_drive in grub-install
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
X-List-Received-Date: Tue, 14 Apr 2009 21:41:00 -0000

You can checkout the code via:
svn co svn://svn.savannah.gnu.org/grub/trunk/grub2 

Then use the autocompile.sh 
script that was posted earlier to make builds of grub2 or 
you can wait for the nightly autobuilder to be set-up and just download its 
results (from wherever they will be announced).

GRUB2 is not making frequent stable releases yet.

-joey

 Chip Panarchy writes:

> Awesome.
> 
> BTW: How do these update to GRUB2 work, I mean to the patches, once
> proven automatically get integrated into GRUB2 (and released to the
> official website)?
> 



