Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGbc5-0005vr-5C
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 12:34:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGbc2-0005vR-Vx
	for grub-devel@gnu.org; Tue, 16 Jun 2009 12:34:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGbby-0005uY-A5
	for grub-devel@gnu.org; Tue, 16 Jun 2009 12:34:18 -0400
Received: from [199.232.76.173] (port=56424 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGbbx-0005uP-Tf
	for grub-devel@gnu.org; Tue, 16 Jun 2009 12:34:14 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:52485)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGbbx-0002vP-9H
	for grub-devel@gnu.org; Tue, 16 Jun 2009 12:34:13 -0400
Received: by fxm12 with SMTP id 12so2833651fxm.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 09:34:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=/hyfjGqgALkFrHjOMGFlACWAhXgmgFyofXU2uoGjKes=;
	b=o4tuNYpDMvwNdrRMpePrusgJnll1q5bGJNK5ysR+pa39VYxYo1mZfR3mHrbG0vDBD7
	/YgI7pNDEI8la8aVByuUgSXcjb2kyvk0lnKpfNsvuPtUs/bXwNkP6/8jfsUa/FWrqplS
	J9R7Fiec7xNTBMa9KHBELgEcDk9PH29rMEVWs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=g2bAHgglR7A+WrkLS4BPRuNkt5g5m2Ya2YjrZdaAYGz+EkKSBU123Pgeur/1ABf0kF
	3LX8ivFpYDs3Bv5ow+hbZGBW8CyYLrPGKlZnl9W0cHOGnfTrn1LVRG5vC107MKvdS8Oz
	r1B6k1v4c/X7M7FM9y7mSAdvxU9m6CPlw93hw=
MIME-Version: 1.0
Received: by 10.204.112.1 with SMTP id u1mr8354525bkp.208.1245170050635; Tue, 
	16 Jun 2009 09:34:10 -0700 (PDT)
In-Reply-To: <4A37A79C.4020106@ed.ac.uk>
References: <4A2CF763.50105@ed.ac.uk>
	<d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>
	<4A2D14A7.4040405@ed.ac.uk>
	<48f46e890906082047j51afd316gf2bd1566c45875f8@mail.gmail.com>
	<4A2E751F.5090905@ed.ac.uk>
	<d7ead6de0906090801l60bdce24sc113eb0d9af08c42@mail.gmail.com>
	<4A37A79C.4020106@ed.ac.uk>
Date: Tue, 16 Jun 2009 18:34:10 +0200
Message-ID: <d7ead6de0906160934r6172026t532b9f1cbcb4643a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d645158d9a0d046c79be5a
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: echo and hello bug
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
X-List-Received-Date: Tue, 16 Jun 2009 16:34:19 -0000

--0016e6d645158d9a0d046c79be5a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 4:09 PM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:

> Vladimir 'phcoder' Serbinenko wrote:
>
>> tried this module list in grub-mkimage on 2282 but it hung!
>>>
>>>
>> I think you have a problem with you building system. If you want ping
>> me (phcoder) on IRC and I'll compile for you
>>
>>
> Shamed me into looking deeper! I discover that by listing hello and echo
> first in the grub-mkimage command they both work as expected. Not sure why
> this occurs - is there a file detailing module dependencies one can look at?
>
You have probably hit a memory access bug in a secondary module. Post the
list of modules you integrate and try removing some of these modules

>
> Anyway, whilst looking through the code I did spot a semantic error, fix
> shown in this patch:
> Index: echo.c
> ===================================================================
> --- echo.c      (revision 2331)
> +++ echo.c      (working copy)
> @@ -113,7 +113,7 @@
> GRUB_MOD_INIT(echo)
> {
>  cmd = grub_register_extcmd ("echo", grub_cmd_echo, GRUB_COMMAND_FLAG_BOTH,
> -                             "echo [-e|-n] FILE", "Display a line of
> text.",
> +                             "echo [-e|-n] STRING", "Display a line of
> text.",
>                             options);
> }
>
> James
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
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

--0016e6d645158d9a0d046c79be5a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 4:09 PM, James J=
arvis <span dir=3D"ltr">&lt;<a href=3D"mailto:James.Jarvis@ed.ac.uk">James.=
Jarvis@ed.ac.uk</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8=
ex; padding-left: 1ex;">
<div class=3D"im">Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

tried this module list in grub-mkimage on 2282 but it hung!<br>
 =A0 =A0<br>
</blockquote>
I think you have a problem with you building system. If you want ping<br>
me (phcoder) on IRC and I&#39;ll compile for you<br>
 =A0<br>
</blockquote></div>
Shamed me into looking deeper! I discover that by listing hello and echo fi=
rst in the grub-mkimage command they both work as expected. Not sure why th=
is occurs - is there a file detailing module dependencies one can look at?<=
br>

</blockquote><div>You have probably hit a memory access bug in a secondary =
module. Post the list of modules you integrate and try removing some of the=
se modules<br></div><blockquote class=3D"gmail_quote" style=3D"border-left:=
 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex=
;">
<br>
Anyway, whilst looking through the code I did spot a semantic error, fix sh=
own in this patch:<br>
Index: echo.c<br>
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
--- echo.c =A0 =A0 =A0(revision 2331)<br>
+++ echo.c =A0 =A0 =A0(working copy)<br>
@@ -113,7 +113,7 @@<br>
GRUB_MOD_INIT(echo)<br>
{<br>
 =A0cmd =3D grub_register_extcmd (&quot;echo&quot;, grub_cmd_echo, GRUB_COM=
MAND_FLAG_BOTH,<br>
- =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &quot;echo [-e|-n=
] FILE&quot;, &quot;Display a line of text.&quot;,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &quot;echo [-e|-n=
] STRING&quot;, &quot;Display a line of text.&quot;,<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 options);<div clas=
s=3D"im"><br>
}<br>
<br>
James<br>
<br>
-- <br>
The University of Edinburgh is a charitable body, registered in<br>
Scotland, with registration number SC005336.<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
</div><div><div></div><div class=3D"h5"><a href=3D"http://lists.gnu.org/mai=
lman/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/li=
stinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0016e6d645158d9a0d046c79be5a--


