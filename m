Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERGMv-0004J3-Hd
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 17:48:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERGMt-0004Iy-VY
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:48:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERGMs-0004Il-A5
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:48:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERGMs-0004Ii-73
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:48:34 -0400
Received: from [64.233.184.192] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERGMs-0002oa-Eh
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:48:34 -0400
Received: by wproxy.gmail.com with SMTP id 71so374342wri
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 14:48:33 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=eHIPnaKhS0ggV4fDYp82dsTSP+puD8Wjdh8C50k21ED8Sg4j5aP8RpBED5LTKMkAx0qTClDRMgaWDJnjpWGshFUHvvLOg1ERX5iDasvGxMwHQKZ3bQBFbX1WrUgk/zbN57LUpW2TcFS+d9ZkKYlKCFgCw8HU8LsRpN+BJ4C1YxQ=
Received: by 10.54.152.7 with SMTP id z7mr1551968wrd;
	Sun, 16 Oct 2005 14:48:33 -0700 (PDT)
Received: by 10.54.102.16 with HTTP; Sun, 16 Oct 2005 14:48:33 -0700 (PDT)
Message-ID: <c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
Date: Sun, 16 Oct 2005 23:48:33 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87vezx9m5e.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	<87zmp99nfa.fsf@student.han.nl>
	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
	<87vezx9m5e.fsf@student.han.nl>
Subject: Re: [SFS breaks PPC build] Re: GRUB 1.91 is released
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
X-List-Received-Date: Sun, 16 Oct 2005 21:48:36 -0000

On 10/16/05, Marco Gerards <metgerards@student.han.nl> wrote:
> Cyril Plisko <cyril.plisko@gmail.com> writes:
>
> > On 10/16/05, Marco Gerards <metgerards@student.han.nl> wrote:
> >> Cyril Plisko <cyril.plisko@gmail.com> writes:
> >>
> >> >> > I just committed the regenerated powerpc-ieee1275.mk to CVS.
> >> >> >
> >> >>
> >> >> Does this mean that I can pull a new download from CVS and then bui=
ld
> >> >> on PowerPC without issue now ?
> >> >>
> >> >
> >> > Should work [it did for me :) on Peg with Gentoo]
> >>
> >> How does it work for you on your pegasos and what kind of pegasos do
> >> you have?  We receive quite little feedback and I don't know many
> >> people using GRUB 2 on the pegasos.  So I'm quite interested in bug
> >> reports, missing features, etc. (also for other systems of course)
> >
> > It compiles (under Linux) and boots into GRUB prompt. I didn't play
> > with loading Linux kernel yet. Frankly speaking my primary interest
> > is loading Solaris (unfortunately we are quite far from it yet), so I n=
ever
> > invested too much time into loadin Linux with it.
>
> How is solaris booted?  Are you a solaris developer?  If so it might
> be interesting to find a group of people interested in multiboot,
> assuming solaris developers are interested in that.
>

Marco,

yes I am a Solaris developer. [Open]Solaris x86 uses grub legacy to boot.
And our plans for Polaris involve using GRUB2 in order to reuse as much
code as possible. Multiboot naturally is a part of the game. And extending
it to PPC arch is a necessary step. I heard that there are plans to eventua=
lly
migrate SPARC boot to GRUB too.

Cyril


> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


