Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0xuk-0004Ik-MT
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 09:08:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0xuj-0004I7-7w
	for grub-devel@gnu.org; Mon, 04 May 2009 09:08:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0xue-0004GL-68
	for grub-devel@gnu.org; Mon, 04 May 2009 09:08:56 -0400
Received: from [199.232.76.173] (port=41339 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0xud-0004GE-UG
	for grub-devel@gnu.org; Mon, 04 May 2009 09:08:52 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:60192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0xud-0002E5-8h
	for grub-devel@gnu.org; Mon, 04 May 2009 09:08:51 -0400
Received: by ewy6 with SMTP id 6so4010491ewy.42
	for <grub-devel@gnu.org>; Mon, 04 May 2009 06:08:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=UeFeAM1ZexOuuR943J69s54sYw27d7TmlTmr0N8JTSw=;
	b=CC57fDlZmi2MRaGJbmpJjYY4VSZUcfXSKRYTwvX8n+W7hHRx8AyiYHDalmcbItxrdG
	eh+sAbpj97jn58D0HS2pbB3OiGWtnRH5nRLm/c6CEfzbfIUWY03VEJFfKtP7DjBxF/2x
	J7Nxvv8ZgWz3+eGBmf38vN3sTs0XvMX49bbok=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=qXcOLdrlWx+ujqtpBHADEdAnReRCph1VYvpmer4PjFS7jB7K/dcsW5IQD7cIS+hfkH
	PONCPHp2tnRL0IL0QbBvN++tCGu0Fn7mxRZCn88WMJiVbCgfVqvHaAFseS7EV7MPrFqS
	NIGl1DmYSZKqjcizv6zBw3oANWiyEXtB/lag4=
MIME-Version: 1.0
Received: by 10.210.112.1 with SMTP id k1mr6113794ebc.29.1241442530430; Mon, 
	04 May 2009 06:08:50 -0700 (PDT)
In-Reply-To: <1241369732.4472.27.camel@ct>
References: <d7ead6de0905030342s1c4b2ca6q56ef130c8f4e48e9@mail.gmail.com>
	<1241369732.4472.27.camel@ct>
Date: Mon, 4 May 2009 15:08:50 +0200
Message-ID: <d7ead6de0905040608x15928bb5w7b289a7a587c536a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bea74090f51046915dd5d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] hfs+ uuid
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
X-List-Received-Date: Mon, 04 May 2009 13:08:57 -0000

--0015174bea74090f51046915dd5d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, May 3, 2009 at 6:55 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Sun, 2009-05-03 at 12:42 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > This is a patch to support UUIDs on HFS+. MD5 code is copied from
> > Michael Gorven's patch which is copied from libgcrypt nearly verbatim.
> > Thanks for Cris for the info about how xnu expects UUID to be
>
> I suggest that you run all new code through GNU indent.  Spacing in
> "32-(n)" will probably need to be fixed manually, as it's a preprocessor
> directive.
>
> Commented out call to to _gcry_burn_stack() should probably be removed.
> I would prefer that we don't use #undef.  Instead, the preprocessor
> defines should use unique names that never need to be redefined.
>
This part is temporary copied here till Michael Gorven's patch is merged.

>
> Setting two environment variables is undocumented.  I think rd_string
> should not be needed.  If you need it due to the script engine problems,
> it's better to fix the script engine.

I'm looking how to do it. The corresponding part to support foo=$bar  is
here but commented out.

>  At least please mark that hack as
> a hack.
>
> Perhaps we should consider adding %X support to grub_printf().  I
> realize that it will increase the core slightly, but if it's just a few
> bytes, we could accept it.  Other modules may use it.

 Let me think a bit about it. Unfortunately what seems to be few bytes in a
first glance may be up to 100 bytes once implemented

>  Or maybe we could
> have grub_toupper(), perhaps an inline function?
>
If it's an inline then it's ok.

>
> Another thing to consider is whether md5 support should be in a separate
> file.  It would make it possible to reuse md5 for other commands.
>
Actually  md5 is a part of Michael Gorven patch where it's exported nicely
but since his patch is pending I temporary copied it to this file. So I
think it's unnecessary to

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

--0015174bea74090f51046915dd5d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, May 3, 2009 at 6:55 PM, Pavel Ro=
skin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org" target=3D"_bla=
nk">proski@gnu.org</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quot=
e" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt =
0.8ex; padding-left: 1ex;">

<div>On Sun, 2009-05-03 at 12:42 +0200, Vladimir &#39;phcoder&#39; Serbinen=
ko wrote:<br>
&gt; This is a patch to support UUIDs on HFS+. MD5 code is copied from<br>
&gt; Michael Gorven&#39;s patch which is copied from libgcrypt nearly verba=
tim.<br>
&gt; Thanks for Cris for the info about how xnu expects UUID to be<br>
<br>
</div>I suggest that you run all new code through GNU indent. =A0Spacing in=
<br>
&quot;32-(n)&quot; will probably need to be fixed manually, as it&#39;s a p=
reprocessor<br>
directive.<br>
<br>
Commented out call to to _gcry_burn_stack() should probably be removed.<br>
I would prefer that we don&#39;t use #undef. =A0Instead, the preprocessor<b=
r>
defines should use unique names that never need to be redefined.<br>
</blockquote><div>This part is temporary copied here till Michael Gorven&#3=
9;s patch is merged.<br></div><blockquote class=3D"gmail_quote" style=3D"bo=
rder-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding=
-left: 1ex;">
<br>
Setting two environment variables is undocumented. =A0I think rd_string<br>
should not be needed. =A0If you need it due to the script engine problems,<=
br>
it&#39;s better to fix the script engine.</blockquote><div>I&#39;m looking =
how to do it. The corresponding part to support foo=3D$bar=A0 is here but c=
ommented out.<br></div><blockquote class=3D"gmail_quote" style=3D"border-le=
ft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: =
1ex;">
 =A0At least please mark that hack as<br>
a hack.<br>
<br>
Perhaps we should consider adding %X support to grub_printf(). =A0I<br>
realize that it will increase the core slightly, but if it&#39;s just a few=
<br>
bytes, we could accept it. =A0Other modules may use it.</blockquote><div>=
=A0Let me think a bit about it. Unfortunately what seems to be few bytes in=
 a first glance may be up to 100 bytes once implemented<br></div><blockquot=
e class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204);=
 margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
 =A0Or maybe we could<br>
have grub_toupper(), perhaps an inline function?<br>
</blockquote><div>If it&#39;s an inline then it&#39;s ok.=A0 <br></div><blo=
ckquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204,=
 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
Another thing to consider is whether md5 support should be in a separate<br=
>
file. =A0It would make it possible to reuse md5 for other commands.<br>
</blockquote><div>Actually=A0 md5 is a part of Michael Gorven patch where i=
t&#39;s exported nicely but since his patch is pending I temporary copied i=
t to this file. So I think it&#39;s unnecessary to <br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--0015174bea74090f51046915dd5d--


