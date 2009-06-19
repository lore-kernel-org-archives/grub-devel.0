Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHm4D-0006Fu-58
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 17:56:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHm4C-0006Fd-1A
	for grub-devel@gnu.org; Fri, 19 Jun 2009 17:56:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHm46-0006CJ-GO
	for grub-devel@gnu.org; Fri, 19 Jun 2009 17:56:10 -0400
Received: from [199.232.76.173] (port=45036 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHm46-0006C6-Ck
	for grub-devel@gnu.org; Fri, 19 Jun 2009 17:56:06 -0400
Received: from mail-bw0-f228.google.com ([209.85.218.228]:42604)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHm45-0001N9-Q5
	for grub-devel@gnu.org; Fri, 19 Jun 2009 17:56:06 -0400
Received: by bwz28 with SMTP id 28so2237816bwz.26
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 14:56:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=8ICzjMfbXsDlQaAfS/6wuZSIVVGK084duSY1qO+QMnA=;
	b=fv1fCPLeIAvgB4M7vNHsn6v3EFfTy2gqhW0/cqZ0ihHXjlajXoDVogOny4PnNafFpS
	Ens2cB9v6aaN0AaB1gxWVszObrCSpVbfqOblfzSEq/1wf/JxKjYfYqcypzLICckpU/cT
	x8q6nDATulgcT89YVwZYL56STdMNnmdesnVZ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=bjC5jVYp9ZizqzsFcqajqmfnnYfw8E4f45NGJNyASMH34gZmiHUmuNudpDJP4TJ/i6
	cl967zEX3fkRS0s7erN0AG1x+fc6d1SIRgTAVEVVFpOD2ZgfDEuQmZ4bx3Ms09GRvosH
	kKGKrRKTpYQk4iaX9aEu1XO2wWzkwiky5QU+k=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr2989414bko.183.1245448564740; 
	Fri, 19 Jun 2009 14:56:04 -0700 (PDT)
In-Reply-To: <1245448066.672.19.camel@mj>
References: <d7ead6de0906190758l35021d68v6843251a42f1e0d2@mail.gmail.com>
	<1245424852.3431.30.camel@mj>
	<d7ead6de0906190854p318610s969e23f4f63d1400@mail.gmail.com>
	<1245430369.28417.46.camel@mj>
	<d7ead6de0906191144p4fe95cc3r8b6d8087e71d1740@mail.gmail.com>
	<1245448066.672.19.camel@mj>
Date: Fri, 19 Jun 2009 23:56:04 +0200
Message-ID: <d7ead6de0906191456s6d1356e9r13a70f1ccfa5fb60@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163662e5c6499475046cba9767
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix SigSegV and hang with grub-emu-usb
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
X-List-Received-Date: Fri, 19 Jun 2009 21:56:12 -0000

--00163662e5c6499475046cba9767
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, Jun 19, 2009 at 11:47 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Fri, 2009-06-19 at 20:44 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
> >         I see the standard is grub_error().  Let's do it for SCSI as
> >         well.
> >
> > I don't understand what do you mean. grub_error () which don't come
> > from previous function
>
> You fixed some code in one place, but it's present in more than one
> place in the same function.  Please either do it consistently or explain
> why it's needed only in one place.
>
Yes I know, I just haven't paid  enough attention. Sorry for this

>
> Also, I see that .open functions in files under /disk use grub_error()
> to communicate errors to the caller.  Please explain why you want to do
> it differently in scsi.c.
>
return err is used if err is an error code recieved from another function
which has already called grub_error (). It's the same in whole grub

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00163662e5c6499475046cba9767
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 11:47 PM, Pavel =
Roskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.o=
rg</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
<div class=3D"im">On Fri, 2009-06-19 at 20:44 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
<br>
&gt; =A0 =A0 =A0 =A0 I see the standard is grub_error(). =A0Let&#39;s do it=
 for SCSI as<br>
&gt; =A0 =A0 =A0 =A0 well.<br>
&gt;<br>
&gt; I don&#39;t understand what do you mean. grub_error () which don&#39;t=
 come<br>
&gt; from previous function<br>
<br>
</div>You fixed some code in one place, but it&#39;s present in more than o=
ne<br>
place in the same function. =A0Please either do it consistently or explain<=
br>
why it&#39;s needed only in one place.<br>
</blockquote><div>Yes I know, I just haven&#39;t paid=A0 enough attention. =
Sorry for this<br></div><blockquote class=3D"gmail_quote" style=3D"border-l=
eft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left:=
 1ex;">
<br>
Also, I see that .open functions in files under /disk use grub_error()<br>
to communicate errors to the caller. =A0Please explain why you want to do<b=
r>
it differently in scsi.c.<br>
</blockquote><div>return err is used if err is an error code recieved from =
another function which has already called grub_error (). It&#39;s the same =
in whole grub<br></div><blockquote class=3D"gmail_quote" style=3D"border-le=
ft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: =
1ex;">
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"h5">Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--00163662e5c6499475046cba9767--


