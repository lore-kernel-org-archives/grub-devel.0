Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1dhD-0005nQ-Ti
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 06:18:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1dhB-0005mT-30
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:18:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1dh6-0005km-30
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:18:00 -0400
Received: from [199.232.76.173] (port=53580 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1dh5-0005kf-Ro
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:17:55 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:41216)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N1dh5-0005Vi-Ex
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:17:55 -0400
Received: by pwj10 with SMTP id 10so2543102pwj.26
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 03:17:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=MBj/dRQYgtdT+CgpXzpqur7i4DOPgpDgUFnKv5ZjLtc=;
	b=kSyBFr3OkAkSSsy2G9pGUunTF8Sz0OWYBvAmQItxPeE74aFVeAsuaOPXsMVZa4wAA3
	qfexNf1nO/sE8DviyqosvPvG8q/c81NXU5Oh8YgqtxCY5kTC2I5dIe01qGL3lHshVOlD
	kqLN5a/1SHNgLUuHjAP4BFE221A4u7rDXgako=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lx6UIQdKEq57MESWf6oLaTHY6i1KXtgV6YdTthRYs/27Vfp+qEDw9euA2irvS4nKnZ
	klo7NkiMkXVG3TXvUVsz9L54Wu1lf5GCF5/yGB6kpfNpQRBltlYrnQuaojCDVpKWMmhV
	C6a8iICcfIcNT1XOMNURxM2rLrtxs7lXFeGOg=
MIME-Version: 1.0
Received: by 10.140.165.13 with SMTP id n13mr1884286rve.92.1256379474079; Sat, 
	24 Oct 2009 03:17:54 -0700 (PDT)
In-Reply-To: <4AE2D260.3020300@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>
	<4AC8DB16.70100@zbh.uni-hamburg.de>
	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
	<a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>
	<4ACF7891.40702@zbh.uni-hamburg.de>
	<a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>
	<4ADCC668.4090006@zbh.uni-hamburg.de>
	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>
	<4AE2D260.3020300@zbh.uni-hamburg.de>
Date: Sat, 24 Oct 2009 18:17:54 +0800
Message-ID: <ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sat, 24 Oct 2009 10:18:01 -0000

On Sat, Oct 24, 2009 at 6:09 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> Hi again,
>
>> Hi,
>>
>> I have compiled a binary version and uploaded at ubuntu forum:
>>
>> http://ubuntuforums.org/showthread.php?t=1248647
>
> So, I've tried that binary: Now the menu, while it is still text based,
> takes the whole screen, which is an improvement.

Hi,

Is graphic mode working ok in grub ?

>
> But I still have no output while booting. As far as I understand, this
> would be the kernel side of the whole process. Hence, could it be that I
> did not configure it in the right way?

What's the command line option to boot kernel ? In theory, if graphic
mode is working in grub, it should be ok in linux.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


