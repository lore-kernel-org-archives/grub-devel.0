Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYUQd-0000vW-W4
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 17:18:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYUQc-0000qU-HA
	for grub-devel@gnu.org; Fri, 13 Oct 2006 17:18:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYUQb-0000o6-IH
	for grub-devel@gnu.org; Fri, 13 Oct 2006 17:18:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYUQb-0000nW-Dd
	for grub-devel@gnu.org; Fri, 13 Oct 2006 17:18:49 -0400
Received: from [64.233.166.176] (helo=py-out-1112.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYUZ8-0002qG-8f
	for grub-devel@gnu.org; Fri, 13 Oct 2006 17:27:38 -0400
Received: by py-out-1112.google.com with SMTP id d42so1064996pyd
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 14:18:39 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=c3sA3n/fXa/4HpNH5g5QaBjmjqd7Ys7/6y/08CC2ekNVHO8qRqMPMYHS7IALgmEnsmY4OanZ/Eydi3PuFVE3w1iSfEAhCZBUWdh6r7nbscmoA4EumO0nBGAk7JMagaPtg0BkNz2BtkGenYwOjyyjIeFMkkYXweEvatIBBzhTYOE=
Received: by 10.35.66.12 with SMTP id t12mr6525061pyk;
	Fri, 13 Oct 2006 14:18:39 -0700 (PDT)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.google.com with ESMTP id r66sm1991891pye.2006.10.13.14.18.38;
	Fri, 13 Oct 2006 14:18:39 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <1160772909.21017.48.camel@basalt.austin.ibm.com>
References: <1160768651.21017.39.camel@basalt.austin.ibm.com>
	<5CF1F36C-E30B-4950-AF47-9C8CB5274863@gmail.com>
	<1160772909.21017.48.camel@basalt.austin.ibm.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <5FF10AD5-EFA2-4BE6-9F4F-F51CECB45B3D@gmail.com>
Content-Transfer-Encoding: 7bit
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Fri, 13 Oct 2006 16:18:56 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: multiboot for PowerPC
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
X-List-Received-Date: Fri, 13 Oct 2006 21:18:50 -0000

On 13.10.2006, at 15:55, Hollis Blanchard wrote:

> On Fri, 2006-10-13 at 15:06 -0500, Andrei E. Warkentin wrote:
>> I just stalk this mailing list, but I think it'd be great to turn the
>> Multiboot specification less PC BIOS-centric. The Multiboot spec
>> exposes various legacy structures for the x86 PC. How do you  
>> intend to
>> work in platform specifics? Just expose the OF interface, or clone  
>> the
>> device tree? What about non-OF systems?
>
> Have you read the wiki page? http://grub.enbug.org/MultibootDraft
>
> I don't intend to put any Open Firmware information into the multiboot
> structure, since OF will still be live when the OS is executed.

Ah okay, so just store the OF entry pointer or EFI system table with  
key-value. Okay. That makes sense.

>
>> Slightly OT, but has any work been done to make Multiboot ia32/x64
>> EFI-friendly?
>
> Should be the same situation I guess.
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



