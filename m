Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZfTj-0004zb-Qm
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 02:32:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZfTh-0004zW-Ph
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:32:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZfTc-0004zF-J8
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:32:28 -0400
Received: from [199.232.76.173] (port=36219 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZfTc-0004zC-C9
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:32:24 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:63900)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZfTb-0007jJ-HK
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:32:24 -0400
Received: by pzk35 with SMTP id 35so2047639pzk.24
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 23:32:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:cc:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=5gdhy8wDGAj1lad4m9GZPzFkNZ1CNwybp2rbaOBWNY8=;
	b=rdpHfYU2qxynMGvQipAsKLNtwdj/Kob0/GYiv8KekVl+m3NeTgSp47bhStrrPNBIgz
	9jSkRJj+N5n47O1r7YNHuN5SV3e6lpuQz2nP+nvZZKUU7KUhKDfYiAQPV9aR3oexszlE
	klvKTyc4NtT3bQWk7u4gbznvzvS7P3BEhhXwY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=F7a97o4kQJrme7O+717BxMNI00CA/TxUN6ifhemM9GM5e2CUVAPFsF63xQ6sZzcHx/
	VeAvZIRaY7GqiT4CMHIxaFS/mVFbmSJUtnE8QslovCjlN0kpHhu2sbyV4uNiKH+ad3Uo
	7ptVKt1sZQ7MzaTs9SrtlZy+Y3fnGwlc3oCbU=
Received: by 10.115.107.6 with SMTP id j6mr2905842wam.104.1249713141193;
	Fri, 07 Aug 2009 23:32:21 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.41.167])
	by mx.google.com with ESMTPS id d20sm3024635waa.12.2009.08.07.23.32.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Aug 2009 23:32:20 -0700 (PDT)
Date: Sat, 8 Aug 2009 11:57:06 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090808115706.4abe8c49@shiva.selfip.org>
In-Reply-To: <48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
	<48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: pxwpxw8@gmail.com
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Sat, 08 Aug 2009 06:32:30 -0000

On Sat, 8 Aug 2009 13:25:34 +1000
Peter Cros <pxwpxw8@gmail.com> wrote:

> Some comments about live iso booting and grub2 loopback -
> 
> After grub boots the live iso kernel and initrd, they need  to loop
> mount the iso again to access the live files. Otherwise the initrd
> would need rebuild, or some way found to pass the loop mount from
> grub.
> 
> I have been trying some available live iso's (there are others out
> there). I am using grub.efi, not using syslinux..
> 
> These live isos do loop mount the iso, and run -
> ununtu, grml, slax.
> 
> These don't -
> fedora, debian, gparted.
> 
> In all cases, grub loopback mounting of the iso and booting the
> kernel and initrd works.
> 

I don't know if it is a coincident but your timing to share these info is directly connected with my problem.
I am presently trying to collect some live iso in my usb stick and like to call those by grub2. gparted is one of them.
I have in mind to use gparted iso but you have already mentioned that it can't be. Is there any other work around within grub to cope with these type of iso ? 

Thanks for sharing 


