Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HgkeX-0006Je-Ae
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 12:47:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HgkeV-0006J6-SD
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:47:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HgkeU-0006IQ-Az
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:47:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HgkeU-0006IJ-4n
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:47:34 -0400
Received: from wr-out-0506.google.com ([64.233.184.230])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HgkYp-0000v6-T1
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:41:44 -0400
Received: by wr-out-0506.google.com with SMTP id i23so299957wra
	for <grub-devel@gnu.org>; Wed, 25 Apr 2007 09:41:43 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DF6Tu6U2lG+T8pPc4byxWV7Om69BtayMiKDubpUyoFkNd1Zfo8JtI+iZ2upfP4ofzkYMTDVDor96ijULQC/YUZlnW9n71PQ4wdHYpiVfqWcKmYeITgQARzzmPJDDTOvMT0GmbS9BtiCgrHthHJ0nTw4RwTtEp0N4zWGzwX8wH5g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=EjgU0B85cwi4twZFTXZV1TZRzYBfmoFFBsr4wrk1wJJxNodayFvReWpFHnJ3c07RZpzVKq5Dkm3bOyqn+FXW8U4hU6vAD00MjYlvlC0siUG8rs/cRmv67JgbtrlHlcS7m1yPU86E5jvv122DUNigZPabj2SBdm2y3+LPBR9qvaQ=
Received: by 10.78.17.1 with SMTP id 1mr238632huq.1177519302497;
	Wed, 25 Apr 2007 09:41:42 -0700 (PDT)
Received: by 10.78.197.6 with HTTP; Wed, 25 Apr 2007 09:41:42 -0700 (PDT)
Message-ID: <8c0c43de0704250941u3ffdaf4eg52d2a312cf3bd77f@mail.gmail.com>
Date: Wed, 25 Apr 2007 12:41:42 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87tzv44etz.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
	<8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
	<871wi86216.fsf@xs4all.nl>
	<8c0c43de0704250720gae07358ucecec588002feac2@mail.gmail.com>
	<87tzv44etz.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: My Summer of Code Project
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
X-List-Received-Date: Wed, 25 Apr 2007 16:47:36 -0000

On 25/04/07, Marco Gerards <mgerards@xs4all.nl> wrote:
...
> Yeah, for example grub_be_to_cpu32 to convert a 32 bits BE integer to
> the host format.  You can find all macros in include/grub/types.h.

Cool, sounds good.

>
...
> Right, but it is only used on the PC AFAIK.  For example, Open
> Firmware (the "BIOS" on the PPC Macs) have ISO 9660 support and can
> read kernels and bootloaders directly from the filesystem.

I see..

...
> For GRUB 2 you will need to install ruby as well.  What I actually
> meant with a good development environment is setting up qemu or so.
> Or when you want to test things on real hardware you can better use
> networking instead of messing around with floppies.  Doing things
> right from the start can save you time :-).

How can I tell qemu to boot grub? last I checked qemu took a hard
drive image that it booted from.

> Have a look at grub_dprintf.  It prints debug messages depending on a
> variable.  For example, use "set debug=all" on the GRUB prompt.  I
> think it is easier for you to start playing with grub-emu to
> understand how things in general work.  Although it will be useless to
> you when you start working on your project.

What is grub-emu?

-- 
Alex Roman <alex.roman@gmail.com>


