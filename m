Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSw2o-00063n-WB
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 09:35:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSw2m-00063a-CY
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:35:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSw2j-00063O-12
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:35:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSw2i-00063L-QQ
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:35:12 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSw7o-0004nb-Dh
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:40:28 -0400
Received: from imp1-g19.free.fr (imp1-g19.free.fr [212.27.42.1])
	by smtp1-g19.free.fr (Postfix) with ESMTP id AA554B759;
	Thu, 28 Sep 2006 15:35:11 +0200 (CEST)
Received: by imp1-g19.free.fr (Postfix, from userid 33)
	id 9818B466B; Thu, 28 Sep 2006 15:35:11 +0200 (CEST)
Received: from 129.184.84.11 ([129.184.84.11]) 
	by imp1-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Thu, 28 Sep 2006 15:35:11 +0200
Message-ID: <1159450511.451bcf8f8273b@imp1-g19.free.fr>
Date: Thu, 28 Sep 2006 15:35:11 +0200
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Johan Rydberg <jrydberg@night.trouble.net>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87hcys9k6r.fsf@night.trouble.net>
In-Reply-To: <87hcys9k6r.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 129.184.84.11
Content-Transfer-Encoding: quoted-printable
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 28 Sep 2006 13:35:16 -0000

Quoting Johan Rydberg <jrydberg@night.trouble.net>:

> tgingold@free.fr writes:
>
> > this is a port of grub2 to ia64.  ia64 systems (itanium) are EFI
> > based so this port reuse existing EFI infrastructure.
>
> Thank you for offering this contribution.
You're welcome!

> First a few legal comments.  I poked through the patches, and it seems
> that there are a few files that are copyrighted by Hewlett-Packard and
> David Mosberger-Tang.  All developers of GNU GRUB has agreed to sign
> over their copyright to FSF, so brining non-FSF copyrighted code into
> the project is a problem (and likely a show-stopper).
I was not aware of this policy.

> There are also a few files that are released under LGPL.  Maintainers,
> are there any problems with bringing such files into GNU GRUB?
>
> It is not possible to find similar integer division code in glibc for
> example?  And why is this code needed at all, doesn't IA64 have
> division?
No, it doesn't have integer division.

>  If it doesn't, my gut feeling tells me that this should be
> in libgcc.
Yes, most should be either in glibc or libgcc.


> There were also a few files without any copyright notice what so ever
> (trampoline.S being one).  Please add a boilerplate.
Ok.

> I noticed that there were a generic fix for grub_strtoull in the fat
> patch; maybe you could send that, and other generic fixes as separate
> patches?  Also, do not forget ChangeLog [1] entries for all your
> changes.  If you are not familiar with writing ChangeLogs, we'll of
> course help you with that.
Ok.

> Have you signed over copyright to FSF for your work on GNU GRUB? In
> other words, have you sent in an assignment record to FSF?  If not,
> let us know and we'll send you a request record.
NO.  Please send me the request record.  Note: this work currently belong=
s
to my employer (Bull SAS).

> Anyhow, when I get a few more minutes over I'll try to review your
> patches more in depth.
>
> I do not know if there is a policy for how to contribute code to GRUB,
> but please send unified diffs (-u) instead of context diffs (-c).  I
> at least find them easier to read.
Oops, sorry.

Tristan.


