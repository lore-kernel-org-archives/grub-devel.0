Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERG3u-00028B-KT
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 17:28:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERG3s-000286-VG
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:28:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERG3s-00027t-Cf
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:28:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERG3s-00027p-7H
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:28:56 -0400
Received: from [64.233.184.193] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERG3s-0000uk-9C
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:28:56 -0400
Received: by wproxy.gmail.com with SMTP id 71so373659wri
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 14:28:55 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WuiP6GlGDh5uZvnVVioR+tHi/8RJ1HgTDV8tfagSmc+8IOCRX+9FpWUz2rEqQn0rCDt23kGa0LZQjoCK8/vYHe8os8StLWpFdsVKsh8mP1jgrkAEXAD1NJEJjqNMmyWw2xILVRfj0kC1RwU2xvnyHrlDUeYSG9vkTZNFqFBwW4c=
Received: by 10.54.68.5 with SMTP id q5mr1551962wra;
	Sun, 16 Oct 2005 14:28:55 -0700 (PDT)
Received: by 10.54.102.16 with HTTP; Sun, 16 Oct 2005 14:28:55 -0700 (PDT)
Message-ID: <c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
Date: Sun, 16 Oct 2005 23:28:55 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87zmp99nfa.fsf@student.han.nl>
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
X-List-Received-Date: Sun, 16 Oct 2005 21:28:57 -0000

On 10/16/05, Marco Gerards <metgerards@student.han.nl> wrote:
> Cyril Plisko <cyril.plisko@gmail.com> writes:
>
> >> > I just committed the regenerated powerpc-ieee1275.mk to CVS.
> >> >
> >>
> >> Does this mean that I can pull a new download from CVS and then build
> >> on PowerPC without issue now ?
> >>
> >
> > Should work [it did for me :) on Peg with Gentoo]
>
> How does it work for you on your pegasos and what kind of pegasos do
> you have?  We receive quite little feedback and I don't know many
> people using GRUB 2 on the pegasos.  So I'm quite interested in bug
> reports, missing features, etc. (also for other systems of course)

It compiles (under Linux) and boots into GRUB prompt. I didn't play
with loading Linux kernel yet. Frankly speaking my primary interest
is loading Solaris (unfortunately we are quite far from it yet), so I never
invested too much time into loadin Linux with it.

I'm think other people from Polaris (Solaris/PPC) community on this
list may be able to provide more feedback.

Regards,
        Cyril

>
> Thanks,
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


