Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPAaS-0004bE-GH
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 03:32:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPAaQ-0004b1-Lo
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:32:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPAaM-0004a1-7i
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:32:02 -0400
Received: from [199.232.76.173] (port=50560 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPAaM-0004Zx-2v
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:31:58 -0400
Received: from mx20.gnu.org ([199.232.41.8]:2570)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <chris@christophersmart.com>)
	id 1MPAaL-0008Bs-GJ
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:31:57 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chris@christophersmart.com>) id 1MPAaK-0000w1-S3
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:31:57 -0400
Received: by pxi31 with SMTP id 31so489236pxi.14
	for <grub-devel@gnu.org>; Fri, 10 Jul 2009 00:31:52 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.142.153.8 with SMTP id a8mr561950wfe.37.1247211112430; Fri, 10 
	Jul 2009 00:31:52 -0700 (PDT)
In-Reply-To: <ca0f59980907100013m4b0729d7j49a321b280278538@mail.gmail.com>
References: <ada98ce0907092340i35509fbdt7d7f7d1014c37789@mail.gmail.com>
	<ca0f59980907100013m4b0729d7j49a321b280278538@mail.gmail.com>
Date: Fri, 10 Jul 2009 17:31:52 +1000
Message-ID: <ada98ce0907100031n6e7ad6b5p92674348f98c88e9@mail.gmail.com>
From: Chris Smart <mail@christophersmart.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: GRUB 1.96 - unknown commands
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
X-List-Received-Date: Fri, 10 Jul 2009 07:32:02 -0000

2009/7/10 Bean <bean123ch@gmail.com>:
> Hi,
>
> You need to add module sh, minicmd and linux.

Thank you, thank you!!

I don't mean to presume I know what I'm talking about, but should the
Wiki entry on testing EFI be updated to reflect the fact that it needs
these extra modules?
"http://grub.enbug.org/TestingOnEFI"
"http://grub.enbug.org/TestingOnMacbook"

That's where I got the initial list from which I used to build
grub.efi.. I did try to add all modules at one point, but when I did
that it killed the machine.

So I figured it was a module issue, but I had no idea which one.
Finally, after a week of pulling my hair out (and trying to learn
about this EFI stuff from scratch) I emailed the list out of
desperation.

Thank you again.. you have restored my sanity, for now! ;-)

Cheers,
-c


