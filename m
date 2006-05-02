Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fb0eF-0005fn-7W
	for mharc-grub-devel@gnu.org; Tue, 02 May 2006 15:35:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fb0eD-0005dp-K9
	for grub-devel@gnu.org; Tue, 02 May 2006 15:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fb0eC-0005ct-1N
	for grub-devel@gnu.org; Tue, 02 May 2006 15:35:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fb0eB-0005cl-OY
	for grub-devel@gnu.org; Tue, 02 May 2006 15:34:59 -0400
Received: from [66.249.82.204] (helo=xproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fb0eP-0006C4-0f
	for grub-devel@gnu.org; Tue, 02 May 2006 15:35:13 -0400
Received: by xproxy.gmail.com with SMTP id s13so2074911wxc
	for <grub-devel@gnu.org>; Tue, 02 May 2006 12:34:58 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=iTZjb7hDqqtmS3EzLpBvjl5W808B4FaQ0kNdaKozlzhDQjoc6228WPvaakIwk72f0vCBhcmLVmftN56+sevQQd/FSVaO7qBvasZc/sNVbhllFT0m9Thv9WPCrHKe211Zdur4Jr/kqBWbAcUndBsPbNQa9TiRYu4IxVgVwz77nd4=
Received: by 10.70.7.7 with SMTP id 7mr214288wxg;
	Tue, 02 May 2006 12:34:58 -0700 (PDT)
Received: by 10.70.21.18 with HTTP; Tue, 2 May 2006 12:34:55 -0700 (PDT)
Message-ID: <6b8207c40605021234u7e38e1cdi26fe1345828353d3@mail.gmail.com>
Date: Tue, 2 May 2006 12:34:55 -0700
From: "bill ricker" <bill.ricker@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87aca1mvbc.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_16965_13298261.1146598495902"
References: <44565558.2030600@gmail.com> <87aca1mvbc.fsf@xs4all.nl>
Subject: Re: HELP! CVS problems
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
X-List-Received-Date: Tue, 02 May 2006 19:35:01 -0000

------=_Part_16965_13298261.1146598495902
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

I was using a pre-compiled cvs binary 1.12.13. I used an older binary,
1.11.17 and that worked ok. Thanks.

bill

On 5/1/06, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Bill Ricker <bill.ricker@gmail.com> writes:
>
> > I'm trying to sync up my port of grub2 1.93 from 1.91 with the latest
> > bits. cvs is hanging trying to update grub2/video/i386/pc/vbe.c. It
> > hangs in the same place when just trying to check out the entire tree
> > to an empty directory.
> > Output of the later is below. Any help would be greatly
> > appreciated. Note in the grub2/video/i386/pc there is a zero length
> > file .new.vbeblit.c
>
> Weird.  I just checked out from CVS and it went ok.  It even
> built. ;-)
>
> The file you described can not be found here:
> http://cvs.savannah.gnu.org/viewcvs/grub2/video/i386/pc/?root=3Dgrub
>
> I expect some file damaged locally at your place.  Perhaps you can
> make a new checkout?
>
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

------=_Part_16965_13298261.1146598495902
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

I was using a pre-compiled cvs binary 1.12.13. I used an older binary,<br>1=
.11.17 and that worked ok. Thanks.<br><br>bill<br><br><div><span class=3D"g=
mail_quote">On 5/1/06, <b class=3D"gmail_sendername">Marco Gerards</b> &lt;=
<a href=3D"mailto:mgerards@xs4all.nl">
mgerards@xs4all.nl</a>&gt; wrote:</span><blockquote class=3D"gmail_quote" s=
tyle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8e=
x; padding-left: 1ex;">Bill Ricker &lt;<a href=3D"mailto:bill.ricker@gmail.=
com">
bill.ricker@gmail.com</a>&gt; writes:<br><br>&gt; I'm trying to sync up my =
port of grub2 1.93 from 1.91 with the latest<br>&gt; bits. cvs is hanging t=
rying to update grub2/video/i386/pc/vbe.c. It<br>&gt; hangs in the same pla=
ce when just trying to check out the entire tree
<br>&gt; to an empty directory.<br>&gt; Output of the later is below. Any h=
elp would be greatly<br>&gt; appreciated. Note in the grub2/video/i386/pc t=
here is a zero length<br>&gt; file .new.vbeblit.c<br><br>Weird.&nbsp;&nbsp;=
I just checked out from CVS and it went ok.&nbsp;&nbsp;It even
<br>built. ;-)<br><br>The file you described can not be found here:<br><a h=
ref=3D"http://cvs.savannah.gnu.org/viewcvs/grub2/video/i386/pc/?root=3Dgrub=
">http://cvs.savannah.gnu.org/viewcvs/grub2/video/i386/pc/?root=3Dgrub</a><=
br>
<br>I expect some file damaged locally at your place.&nbsp;&nbsp;Perhaps yo=
u can<br>make a new checkout?<br><br>--<br>Marco<br><br><br><br>___________=
____________________________________<br>Grub-devel mailing list<br><a href=
=3D"mailto:Grub-devel@gnu.org">
Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/=
grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></block=
quote></div><br>

------=_Part_16965_13298261.1146598495902--


