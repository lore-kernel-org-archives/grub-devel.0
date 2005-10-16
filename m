Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EREBM-0006bo-W2
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 15:28:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EREBL-0006aG-Vm
	for grub-devel@gnu.org; Sun, 16 Oct 2005 15:28:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EREBK-0006YY-HE
	for grub-devel@gnu.org; Sun, 16 Oct 2005 15:28:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EREBK-0006YO-Dp
	for grub-devel@gnu.org; Sun, 16 Oct 2005 15:28:30 -0400
Received: from [64.233.184.199] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EREBK-0002zl-GK
	for grub-devel@gnu.org; Sun, 16 Oct 2005 15:28:30 -0400
Received: by wproxy.gmail.com with SMTP id 71so369260wri
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 12:28:29 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gK7N+GLO8ZidJ1Lf12FCZe2cM9fliesvqcnXg/FwWWVdTR7t4oMei/r1tskx/pO6EYiCB/KsDPfPHlnhRVeLVn9473d5heWvWLhjnxmYotmUUmv6M90NzeTqB4bhHr5KO5dwhiypj30Q1WUARPxunenN9dMo4OYIKDevaqCxRGg=
Received: by 10.54.76.12 with SMTP id y12mr1531997wra;
	Sun, 16 Oct 2005 12:28:29 -0700 (PDT)
Received: by 10.54.102.16 with HTTP; Sun, 16 Oct 2005 12:28:29 -0700 (PDT)
Message-ID: <c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
Date: Sun, 16 Oct 2005 21:28:29 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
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
X-List-Received-Date: Sun, 16 Oct 2005 19:28:32 -0000

On 10/16/05, Dennis Clarke <blastwave@gmail.com> wrote:
> On 10/16/05, Marco Gerards <metgerards@student.han.nl> wrote:
> > Cyril Plisko <cyril.plisko@gmail.com> writes:
> >
> > > apparently sfs addition breaks PPC build. The attached patch fixed it=
 for me,
> > > but I am not sure I didn't miss something important.
> >
> > Right.  I committed a patch that changed powerpc-ieee1275.rmk, but it
> > seems that powerpc-ieee1275.mk was not regenerated.  If you had ruby
> > installed that would've happened automatically.
> >
> > I just committed the regenerated powerpc-ieee1275.mk to CVS.
> >
>
> Does this mean that I can pull a new download from CVS and then build
> on PowerPC without issue now ?
>

Should work [it did for me :) on Peg with Gentoo]

Cyril


> Dennis
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>


