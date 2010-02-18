Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ni9hB-0003DF-DO
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2010 11:57:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ni9hA-0003D5-4r
	for grub-devel@gnu.org; Thu, 18 Feb 2010 11:57:44 -0500
Received: from [140.186.70.92] (port=37224 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ni9h9-0003Co-BM
	for grub-devel@gnu.org; Thu, 18 Feb 2010 11:57:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ni9h8-0004ID-2c
	for grub-devel@gnu.org; Thu, 18 Feb 2010 11:57:43 -0500
Received: from fed1rmmtao104.cox.net ([68.230.241.42]:47013)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ni9h7-0004Hw-L4
	for grub-devel@gnu.org; Thu, 18 Feb 2010 11:57:41 -0500
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao104.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP id
	<20100218165741.QJNP16123.fed1rmmtao104.cox.net@fed1rmimpo03.cox.net>;
	Thu, 18 Feb 2010 11:57:41 -0500
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id jUxf1d00R3gixDg04Uxfy7; Thu, 18 Feb 2010 11:57:40 -0500
X-VR-Score: -200.00
X-Authority-Analysis: v=1.1 cv=3OYv9oSQMPl2mzQJct9Z0gr0/14v7p3aTRAVsPGESI0=
	c=1 sm=1 a=99DZK9sqN0EA:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=HqhU5Q3nAAAA:8
	a=gTYj6mB27HMNJkALfXcA:9 a=HfLDo6QH4zaBh6qA8Uya9Stl5gcA:4
	a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id A5257808C45F;
	Thu, 18 Feb 2010 16:57:39 +0000 (UTC)
References: <4B61C481.2050203@auby.no>
	<cone.1266453436.416380.3486.1000@toolshiner.phx1.kidfixit.com>
	<20100218004840.GC4409@riva.ucam.org>
Message-ID: <cone.1266512259.53203.3486.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 18 Feb 2010 09:57:39 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Cc: cjwatson@ubuntu.com
Subject: Re: Serial and graphical console at the same time
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2010 16:57:44 -0000

Colin Watson writes:

> On Wed, Feb 17, 2010 at 05:37:16PM -0700, Joey Korkames wrote:
>> Christian Auby writes:
>>> How would I go about setting up grub2 with both serial console and
>>> graphical console?
>>
>> You can't run simultaneous consoles with a stock grub2 build.
>> The experimental branch does support it though:
>> http://robertmh.wordpress.com/2009/12/25/multiple-grub-terminals/#comment-520
> 
> The relevant code was merged into trunk on 2010-01-09.
> 

Shows what I know! I'll give it a test then...

Thanks for the clarification
-joey


