Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJtRN-0006yA-C9
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 11:36:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJtRM-0006y5-L2
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:36:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJtRI-0006xh-8r
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:36:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJtRI-0006xe-3e
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:36:00 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JJtRH-0003JL-Kg
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:35:59 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 6269C17F5AF;
	Tue, 29 Jan 2008 17:35:56 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 4150117F5E2;
	Tue, 29 Jan 2008 17:35:56 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id F233F42A1; Tue, 29 Jan 2008 17:35:50 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 29 Jan 2008 17:35:50 +0100
Message-ID: <1201624550.479f55e6aad29@imp.free.fr>
Date: Tue, 29 Jan 2008 17:35:50 +0100
From: tgingold@free.fr
To: Marco Gerards <mgerards@xs4all.nl>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
	<20080129131934.GB26291@thorin> <871w80adut.fsf@xs4all.nl>
In-Reply-To: <871w80adut.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: tgingold@free.fr, The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 16:36:04 -0000

Quoting Marco Gerards <mgerards@xs4all.nl>:

> Personally I do not like working around an issue in specific code (in
> this case specific to *-efi) in generic code.  Usually, this doesn't
> improve shared code.
>
> In this case, FAT is modified so fit the need of EFI.  However, FAT is
> case insensitive.  On windows C:\FOO.TXT is the same as c:\foo.txt.
> Although I have troubles believing people want to use a technically
> flawed non-free OS that costs a lot of money.  But that might be
> something personally ;-)
>
> What matters is that it is normal that FAT is not case sensitive.
> It's defined that way.  This change can't and won't be made for ext2,
> for example.  You can have a ~/foo and ~/FOO side by side.  AFAIK,
> this is not possible with FAT.  So I think this patch is ok :-)

Ok, I will send it separately (as it is not really ia64 specific).

> Robert suggested some changes.  I also noticed in the discussion that
> you didn't follow common practise (like an existing grub-mkimage
> implementation).  Personally, as maintainer, I am against maintaining
> two different approaches of the same problem.  It costs us time to
> maintain this and both case have separate bugs.  So I rather see the
> code shared, one way or the other.  To safe time, it might save you
> some work if you initiate a discussion about this.

Ok.

> If you send in a new patch that addresses Robert's concerns +
> Changelog entry, I will go over it ASAP :-).  Giving the same comments
> as Robert does seems like a waste of time for everyone.  Is this ok
> for you?

Ok.

Tristan.


