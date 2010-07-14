Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OZ1Ia-00012z-2i
	for mharc-grub-devel@gnu.org; Wed, 14 Jul 2010 08:42:52 -0400
Received: from [140.186.70.92] (port=38169 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OZ1IU-00010s-SU
	for grub-devel@gnu.org; Wed, 14 Jul 2010 08:42:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1OZ1IT-0007Yd-Jb
	for grub-devel@gnu.org; Wed, 14 Jul 2010 08:42:46 -0400
Received: from web113208.mail.gq1.yahoo.com ([98.136.164.161]:38573)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1OZ1IT-0007YS-CK
	for grub-devel@gnu.org; Wed, 14 Jul 2010 08:42:45 -0400
Received: (qmail 45595 invoked by uid 60001); 14 Jul 2010 12:42:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1279111363; bh=3B+ahdWBuJPBlQjEf/nDXyE0BJCRjJ5R0UpqnwQ2v18=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=IHZXIzKZ+iIcNv2tt7oiwjwcZXTHhpnnkl8jeMZcHKU955MvNTSq+hVDH7fDDK0I+Oi1fTRqYXX9qQnqS0xUCq0HJQJyTxvb9wuzfQnxVu3xSxDGxJD0J3lOE5peR3JGfSB/VPM4m+o9Db4BRkVrAKexByNpATUX2UziOgLsBX4=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=kOewRKkq3ZpSUGhWASXrR7Gab7oPUgYSB1+Ez6bZwjwHQLzKMVkSx0H1MOH7L39OzZGuZD0uaUBnrbJ4F2CYF6YNogqyoEhKanhaHqcwaXbviE9BtqL603ddJyi5JcFAuFzB9AJMUVI84HQS3B7cpNjKDghIcqL8I7WvgM6StSg=;
Message-ID: <740755.45576.qm@web113208.mail.gq1.yahoo.com>
X-YMail-OSG: iMeW5bAVM1n90tdVszNiFuSHNbfKl57aMj6aFD4iq09PG6K
	vKOYU3S_SAS0hvfcGrB81dQZnXiItUGiCFuG0B1uu_mDuZxCTwv9r29GrgZE
	P5.08YCKoyPt17VbZffcflnLpZZeY6FiaM2IzVhPLlCRyB7fQhZe9J68W9Dv
	PNK_u_7Vkp9nP1qY2KWj6mnqbwkcr73ewj9j5g.RpEIrxfmjqYigtJZkr9yD
	cdG.8Y0FHv0jUOcwqgSsbZsepBAsuTrVPYQDTzOWgVyQZ5cdSsim4KnSKyre
	dRyYrty3wdNb3bjCZNXfdIiM4sUaAvqjmwLkj7rM-
Received: from [86.123.128.64] by web113208.mail.gq1.yahoo.com via HTTP;
	Wed, 14 Jul 2010 05:42:43 PDT
X-Mailer: YahooMailRC/420.4 YahooMailWebService/0.8.104.276605
References: <86571.91888.qm@web58308.mail.re3.yahoo.com>
Date: Wed, 14 Jul 2010 05:42:43 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <86571.91888.qm@web58308.mail.re3.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Grub IA64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Jul 2010 12:42:48 -0000


Hi, Diana.

First of all, the Multiboot specification doesn't (yet) support Itanium and that 
is definetely something that needs work before we can say that GRUB has full 
support for this architecture. What do you mean by network chainloading, how do 
you expect to boot loader to behave exactly?

Cheers,
Bogdan

________________________________
From: Chinces Diana <chincesdiana@yahoo.com>
To: grub-devel@gnu.org
Sent: Wed, July 14, 2010 3:39:33 PM
Subject: Grub IA64




 




Hi all,
 
We would be very interested in replacing elilo  (the current Itanium boot 
loader) with grub. 

 
Could you help us with answering a few questions  about this boot loader?
1.       Can you tell us if this type of architecture is supported or will be 
supported? 

2.       Is there a way in which we could contribute on making this happen?
3.       How does chainloading behave on network boot? Is this possible?
 
Thanks, 
Diana chinces  


      

