Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbK96-0002d8-Dc
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 16:10:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbK94-0002bu-69
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:10:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbK8z-0002a0-9z
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:10:01 -0400
Received: from [199.232.76.173] (port=35060 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbK8z-0002Zt-2U
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:09:57 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:38641)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbK8y-0000jd-LY
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:09:56 -0400
Received: by fxm1 with SMTP id 1so221728fxm.31
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 13:09:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3wFq5kuV7JPklneMXEFT6p7C7yocq4Zrk59lqIx5+Bs=;
	b=qVCQF80b4yYM6NwmWOzpHaYvcAwm/sWIvR475IRzoPU4ov9Yfq73x9qgauW0dCr0LO
	oYF7W1rKiujMVfwFkS8uCYsbi1t3w2lA27b/wfncsh7wgXfItCsfecpZHt3ApI646kXL
	s50YDvXSfqAjT36TEXKofILIdJTb2XKZL1pJU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZRh54z/ZiCoSQIA+1+Fp5OytYnx8d651xKYoHhq9kBfERRFkEZqsBRToYVhDMhqc5A
	OHvt9CM+KsEdGS5ZRNiQHydEgwDjyKtQ63UmjgQ/u1a79SFBws8/QCpNJ0Qj48E/G8At
	TLy/mdzZVcgmHlG+FQKQkqErvbKnwpYdCvy78=
MIME-Version: 1.0
Received: by 10.204.7.151 with SMTP id d23mr220069bkd.211.1250107795612; Wed, 
	12 Aug 2009 13:09:55 -0700 (PDT)
In-Reply-To: <1250103314.3547.43.camel@localhost.localdomain>
References: <1250103314.3547.43.camel@localhost.localdomain>
Date: Wed, 12 Aug 2009 22:09:55 +0200
Message-ID: <d7ead6de0908121309r3dfa06f2y1d304a53ee208c48@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Memory Map information: GRUB2 vs. Legacy GRUB (GRUB1)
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
X-List-Received-Date: Wed, 12 Aug 2009 20:10:02 -0000

> However, when I boot using GRUB2, the Memory Map seems to have been
> written over.
>
> Some observations:
> =A01) Legacy GRUB seems to use a combination of ELF and Multiboot header
> information to boot the OS image; however, GRUB2 using the "multiboot"
> kernel type will use strictly Multiboot protocol.
Both booters behave the same way about this. Loading ELF is a part of multi=
boot
> =A02) The Memory Map information under GRUB2 seems to be "zeroed" which
> leads me to believe that there must be something different in the way
> Legacy GRUB and GRUB2 handle Data and BSS segments (ie: initializing
> data by zeroing out).
The most common reason is the OS zeroing it out. Legacy put the memory
map in lowmem. GRUB2 puts it just after the kernel image. Some kernels
may overwrite it during an initialisation phase.
>
> I am using GRUB2 version 1.96 from the Fedora RPM repository; hence, I
> wanted to know if a later SVN version has a fix or is there a change in
> the specifications.
Specifications are the same but we fixed a lot of bugs.
>
> Peace,
> Frank
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


