Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQucO-0007DI-TQ
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2005 18:35:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQucM-0007C7-PJ
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:35:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQucL-0007BO-FF
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:35:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQucL-0007BK-9q
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:35:05 -0400
Received: from [64.233.162.198] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EQucL-0003AQ-CD
	for grub-devel@gnu.org; Sat, 15 Oct 2005 18:35:05 -0400
Received: by zproxy.gmail.com with SMTP id k1so44352nzf
	for <grub-devel@gnu.org>; Sat, 15 Oct 2005 15:35:04 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=Ag8POzhayequwE5gAthnZaibQmYzuJDYW/fbEE8KLGHWA0/jwoUEmxGyGWzUh2gT0RZV1h4Hzf0k+lljkQ3durNuJtChiSgvCjceyxuGpOx5o1dV2iAhMlbcJnEVzkHBFS+pwG4ADMWookgsf0e4fQiIGBuuT97kkPPAz3/JiR0=
Received: by 10.36.31.6 with SMTP id e6mr2686974nze;
	Sat, 15 Oct 2005 15:35:04 -0700 (PDT)
Received: from ?192.168.1.100? ( [64.135.199.23])
	by mx.gmail.com with ESMTP id c1sm2072844nzd.2005.10.15.15.35.03;
	Sat, 15 Oct 2005 15:35:03 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v734)
In-Reply-To: <20051010080833.GA16728@suse.de>
References: <DFC6AEC1-38E1-4092-B565-0D03AC2D6FA8@gmail.com>
	<20051010080833.GA16728@suse.de>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <6E73DB97-3B15-4A08-BFA6-3713A5D7830B@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Sat, 15 Oct 2005 17:35:02 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.734)
Subject: Re: Booting homebrew ELF kernel on NewWorld OpenFirmware 3.0?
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
X-List-Received-Date: Sat, 15 Oct 2005 22:35:07 -0000

Thanks for your help. Right now I've gotten to the point where I can  
print ``hello world'' and exit back to OpenFirmware.
It is interesting though that I cannot ``boot'' it again (or for that  
matter launch BootX and procede back into OS X) until I reboot the  
machine.
When I boot my own kernel again I get a CLAIM Failed. When I boot  
BootX I get ``illegal instruction executed``. As far as I understand,  
it is because OF CLAIMed the memory area where it was loading my  
image, and after my kernel quit, that area was still CLAIMed by OF,  
so it couldn't CLAIM it again. Is there some way of convincing OF to  
free up the memory it just gobbled up, after my kernel had exited?

Thanks again.

On Oct 10, 2005, at 3:08 AM, Olaf Hering wrote:

>  On Sun, Oct 09, Andrei Warkentin wrote:
>
>
>> I trying to cobble together a simple Hello World ``kernel'' on the
>> mac, and have a question concerning the booting specifics. I
>> understand that OF 3.0 groks ELF, but the ELF file should contain
>> some special information in the note section (and have the PT_NOTE
>> thing). This special information entails the values for load-base and
>> real-base (among other things) that are to be used. Here is where I
>> become confused.
>>
>
> Noone except IBM CHRP cares about the PT_NOTE.
> Proof: yaboot doesnt have one, and yaboot works fine for everyone.
>
> -- 
> short story of a lazy sysadmin:
>  alias appserv=wotan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



