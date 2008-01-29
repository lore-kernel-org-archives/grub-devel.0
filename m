Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJtTi-0007O6-6A
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 11:38:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJtTg-0007NO-OQ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:38:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJtTf-0007MB-75
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:38:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJtTe-0007M7-T2
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:38:26 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JJtTe-0003n6-AP
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:38:26 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id BA01817F562;
	Tue, 29 Jan 2008 17:38:25 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id B659A17F523;
	Tue, 29 Jan 2008 17:38:25 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 60A5942A1; Tue, 29 Jan 2008 17:38:20 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 29 Jan 2008 17:38:20 +0100
Message-ID: <1201624700.479f567c0784f@imp.free.fr>
Date: Tue, 29 Jan 2008 17:38:20 +0100
From: tgingold@free.fr
To: Robert Millan <rmh@aybabtu.com>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
	<20080129131934.GB26291@thorin> <871w80adut.fsf@xs4all.nl>
	<20080129153052.GA5363@thorin>
In-Reply-To: <20080129153052.GA5363@thorin>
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
X-List-Received-Date: Tue, 29 Jan 2008 16:38:29 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jan 29, 2008 at 03:46:50PM +0100, Marco Gerards wrote:
> > In this case, FAT is modified so fit the need of EFI.  However, FAT i=
s
> > case insensitive.  On windows C:\FOO.TXT is the same as c:\foo.txt.
> > Although I have troubles believing people want to use a technically
> > flawed non-free OS that costs a lot of money.  But that might be
> > something personally ;-)
> >
> > What matters is that it is normal that FAT is not case sensitive.
> > It's defined that way.  This change can't and won't be made for ext2,
> > for example.  You can have a ~/foo and ~/FOO side by side.  AFAIK,
> > this is not possible with FAT.  So I think this patch is ok :-)
>
> I may lack some perspective on how FAT works internally, so please bear=
 with
> me, but as far as I can see:
>
>   - FAT is not really case insensitive any more than its path names are
>     8.3-limited.  It originally was, but latest revisions don't enforce
>     these limitations.

FAT is now case preserving but still case insensitive.  Like MacOS filesy=
stem.

>   - For backwards compatibility with legacy applications we don't reall=
y
>     care about, the _OS_ that usually operates on FAT uses case insensi=
tive
>     file access (but not case insensitive directory listing!).
>
>   - The only remnant that we have from all of this, is that two differe=
nt
>     files can't have names that match a case-insensitive comparison, wh=
ich
>     doesn't really affect our problem which is finding a match through =
case
>     insensitive search.

Right.

Tristan.


