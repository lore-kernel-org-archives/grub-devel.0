Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLws7-0002tJ-La
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 05:12:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLws4-0002qt-Vc
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:12:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLws2-0002pP-Cv
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:12:23 -0400
Received: from [199.232.76.173] (port=45561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLws1-0002pD-R8
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:12:22 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:52682)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KLws2-0003ef-6P
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:12:22 -0400
Received: from fz (e180054151.adsl.alicedsl.de [85.180.54.151])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KLwro3iOy-0000oP; Thu, 24 Jul 2008 11:12:09 +0200
Message-ID: <97F32CEDDCD1427F86F100EA28B4A6B4@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080722133416.GB5524@archvile><20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
	<3FA357AE49694559941A663191155DE2@fz>
Date: Thu, 24 Jul 2008 11:12:10 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1/9aMSEo2Twj3IYu2ey7nDaBzyJeV+SQ2AR5RC
	IVVUclweuC180EbRy/sHfN3g4GT0wsfye6aN1eDSIVkjHtEauf
	BMEZt7s5SeL2OyelILbVDHn2DWBMfVH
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
X-List-Received-Date: Thu, 24 Jul 2008 09:12:25 -0000

From: "Felix Zielcke" <fzielcke@z-51.de>
Sent: Tuesday, July 22, 2008 4:01 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: Issue with boot != root and chainloading

> From: "Pavel Roskin" <proski@gnu.org>
>
>
>> I've seen that fd1 somewhere, but I don't remember where.  I guess  GRUB just defaults to that value if it cannot figure out the 
>> real  device number of the root device.
>>
>
> Maybe this Debian bug ? :)
> For the reporter fd0 wasn't in device.map
>
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=467501

Seems like I have to reopen that bug.
I just had grub2 failing with unknown device (fd1,1)
I have Debian sid + experimental running in VMware with ext4
Now that the 2.6.26-git* kernel has delayed allocation support and it's enabled by default
I did the same as always when playing around with ext4 and grub
Just rsync everything from sdb to sdc, poweroff, removed sdb and swaped sda and sdc in VMware,
on boot changed boot order to it boots old grub from now hd1 (so the original system I used to copy my second)
so that /dev/sda is now the new one.
and then did grub-install /dev/sda,update-grub
Just to make it clear I have 2 systems in VMware both with ext4, one I normally use and the other has only 609 MiB to copy the other 
one while it's offline
and as a rescue system if I need one :)

Then I wanted to rsync my bigger disk. So I added again a fresh sdc
powered on and booted the first time from the new set up grub2 on the freshly rsync'ed disk.
And it failed with that fd1,1

Maybe I can find out more about it.
I don't use anything special like LVM or software raid, only one partition /dev/sda1
The only special thing is ext4 and now that 2.6.26-git11 kernel

device.map only contains
(hd0) /dev/sda 



