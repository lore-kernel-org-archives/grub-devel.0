Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lp0yH-0001Xx-9L
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 09:59:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lp0yE-0001VE-Tp
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:59:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lp0yE-0001UQ-0z
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:59:10 -0400
Received: from [199.232.76.173] (port=43525 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lp0yD-0001UF-Qd
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:59:09 -0400
Received: from mail.nexedi.com ([91.121.25.85]:40567 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Lp0yD-00038G-Dc
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:59:09 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7B3AD3D9F4
	for <grub-devel@gnu.org>; Wed,  1 Apr 2009 15:59:07 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 1 Apr 2009 22:59:03 +0900
User-Agent: KMail/1.9.10
References: <20090325.211352.91562933.davem@davemloft.net>
	<20090401.011740.248544906.davem@davemloft.net>
	<20090401130111.GB27958@thorin>
In-Reply-To: <20090401130111.GB27958@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904012259.03708.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Fix sparc64 setjmp implementation,
	update grub_setjmp() attributes.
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
X-List-Received-Date: Wed, 01 Apr 2009 13:59:11 -0000

On Wednesday 01 April 2009 22:01:11 Robert Millan wrote:
> On Wed, Apr 01, 2009 at 01:17:40AM -0700, David Miller wrote:
> > From: "Yoshinori K. Okuji" <okuji@enbug.org>
> > Date: Sat, 28 Mar 2009 23:34:25 +0900
> >
> > > On Saturday 28 March 2009 22:39:48 Robert Millan wrote:
> > > > Unless there's someone else in the list who is knowledgeable about
> > > > sparc assembly and is going to review this part of David's patch, I'm
> > > > going to assume it's fine and check it in.
> > > >
> > > > This also goes for future patches sent by David.  So if you will
> > > > speak, do it now :-)
> > >
> > > I know a bit, but not that much. So I vote for that we just trust him.
> > > ;)
> >
> > Ping?
>
> Committed.

David, I can give you a permission, if you tell me your account on Savannah.

Regards,
Okuji


