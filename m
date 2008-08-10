Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSCAt-0006lT-Ja
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 10:45:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSCAr-0006iL-Gr
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:45:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSCAp-0006gO-QN
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:45:37 -0400
Received: from [199.232.76.173] (port=58728 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSCAp-0006gG-MH
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:45:35 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:3642)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSCAp-0000JV-Bb
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:45:35 -0400
Received: by ti-out-0910.google.com with SMTP id u5so794686tia.10
	for <grub-devel@gnu.org>; Sun, 10 Aug 2008 07:45:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=MX3pgivf37dI1qf6XR3jF+I+spnWC56RKbHSuNEaiLc=;
	b=OPq4xPnaFD3R2Ep9FpKpzkpu9Bs3janv2QLwfSgSa+hcSwR0OOe8Ok41pjqgW5C1iP
	SE0e18g4w10xQYUSotHQIFlBaKeS0pShlychlJTV39XscHh79wtf0T1UHoIGK8dGmz0r
	HAEQHsZWMVImsv51Z2VAyyQd3o8syTB0FqDuI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=dj5d4p2YppjiydUyk4tWVulurkot7owiPeKGikV4RnM4f87medOxnMMxXSFfILBlMx
	DKM9OzzuH4Ok4hhp6MvvvC+TTOomqeDi8WwaF66ijLEvqgfT4qkQZrkQ0OYKCZ7B7ZZO
	qQs7cesR6hCAPByga+j8F44Z49Q+ibx3vl8g0=
Received: by 10.110.14.12 with SMTP id 12mr8246144tin.19.1218379533483;
	Sun, 10 Aug 2008 07:45:33 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 10 Aug 2008 07:45:33 -0700 (PDT)
Message-ID: <ca0f59980808100745i222f8986g1108abf770854374@mail.gmail.com>
Date: Sun, 10 Aug 2008 22:45:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080810142913.GB27953@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808100452u505cdc67x9a377929d96f3894@mail.gmail.com>
	<20080810142913.GB27953@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of raid scan code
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
X-List-Received-Date: Sun, 10 Aug 2008 14:45:37 -0000

On Sun, Aug 10, 2008 at 10:29 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Aug 10, 2008 at 07:52:22PM +0800, Bean wrote:
>>       kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c     \
>>       kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c \
>> +     disk/mdraid.c \
>
> Perhaps it'd be a good idea to take the opportunity to add a "linux" prefix
> there to indicate it's a Linux-specific feature, and call it
> disk/linux_mdraid.c or so.
>
> Btw, how does this affect grub-install / update-grub ?  Both currently detect
> RAID by using grub-probe -t abstraction, and load raid.mod when necessary.
> Maybe with your patch they will need some adjustment.

Hi,

Oh, I haven't fixed grub-probe yet. I'm writing a fakeraid driver now,
and see if there will be any problem using more than one scanner.

-- 
Bean


