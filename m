Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMKTf-0006Wq-Q6
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 04:52:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMKTZ-0006VW-31
	for grub-devel@gnu.org; Tue, 05 Feb 2008 04:52:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMKTV-0006Tx-9d
	for grub-devel@gnu.org; Tue, 05 Feb 2008 04:52:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMKTT-0006Tb-Nu
	for grub-devel@gnu.org; Tue, 05 Feb 2008 04:52:19 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JMKTT-0001Dv-E5
	for grub-devel@gnu.org; Tue, 05 Feb 2008 04:52:19 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 09DC217F5CC;
	Tue,  5 Feb 2008 10:51:42 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 6C01817F5C8;
	Tue,  5 Feb 2008 10:51:41 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 02B384418; Tue,  5 Feb 2008 10:51:38 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 05 Feb 2008 10:51:38 +0100
Message-ID: <1202205098.47a831aaac333@imp.free.fr>
Date: Tue, 05 Feb 2008 10:51:38 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Robert Millan <rmh@aybabtu.com>
References: <20080128165504.GB9715@thorin> <20080129051252.GA2504@saphi>
	<20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
	<20080129131934.GB26291@thorin> <871w80adut.fsf@xs4all.nl>
	<20080130054811.GA4665@saphi> <87d4rc9145.fsf@xs4all.nl>
	<20080204160740.GA16651@thorin>
In-Reply-To: <20080204160740.GA16651@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: Tristan Gingold <tgingold@free.fr>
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
X-List-Received-Date: Tue, 05 Feb 2008 09:52:25 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Mon, Feb 04, 2008 at 04:45:30PM +0100, Marco Gerards wrote:
> > Tristan Gingold <tgingold@free.fr> writes:
> >
> > > On Tue, Jan 29, 2008 at 03:46:50PM +0100, Marco Gerards wrote:
> > >> If you send in a new patch that addresses Robert's concerns +
> > >> Changelog entry, I will go over it ASAP :-).  Giving the same comm=
ents
> > >> as Robert does seems like a waste of time for everyone.  Is this o=
k
> > >> for you?
> > >
> > > Here is the IA64 port patch.  I will send separately the FAT patch
> (optionnal)
> > > and I will mail my proposal to merge the both efi tools.
> >
> > Is this patch still relevant, or if I reply to this, will I comment o=
n
> > old code?
>
> I think it is.

Still relevant and independent on the remaining ia64 patches.


