Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QRIX1-0002l0-Cu
	for mharc-grub-devel@gnu.org; Tue, 31 May 2011 02:34:23 -0400
Received: from eggs.gnu.org ([140.186.70.92]:45655)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QRIWy-0002kt-O8
	for grub-devel@gnu.org; Tue, 31 May 2011 02:34:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QRIWx-0003UR-MQ
	for grub-devel@gnu.org; Tue, 31 May 2011 02:34:20 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:64517)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cnalagala@gmail.com>) id 1QRIWx-0003UN-97
	for grub-devel@gnu.org; Tue, 31 May 2011 02:34:19 -0400
Received: by bwz17 with SMTP id 17so4194307bwz.0
	for <grub-devel@gnu.org>; Mon, 30 May 2011 23:34:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=MF9aIseDXOKIzgbbDNcFJZhMo7jRiDpoGFNGTKrqbSI=;
	b=IUJESnLa14sxjEL4y6WsD5Z11DVRvKnbqwT4Bg3JEiuRkwcySq/SYcP9g08DnlnIJK
	j6kpU4RXXjv8CHicMbtkNasHN+vDXJxznBrUweoVIqs/9hyNowqqFcissWRouid3peBt
	fKsqLzbOAfIArfnubrhYk0qVMfqzCkCtVyVZg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lrJSp3oate3O6Cv+8GYhwQYSXCi2W58+CWaPf9Y/ReYYqSZePHuljNGKqEYiTWQO6h
	RQZlymxmdgTBcj/0B6oMxRPOJ7i3ACGYs+cbSe+FaS0laeajmc2NSKZLSAUInNbrBOcj
	/rrVbgodVR7w90+NRowyU8BZVixkMo6969tV8=
MIME-Version: 1.0
Received: by 10.204.128.85 with SMTP id j21mr5109279bks.89.1306823657720; Mon,
	30 May 2011 23:34:17 -0700 (PDT)
Received: by 10.204.126.194 with HTTP; Mon, 30 May 2011 23:34:17 -0700 (PDT)
In-Reply-To: <mailman.135.1306512018.29012.grub-devel@gnu.org>
References: <mailman.135.1306512018.29012.grub-devel@gnu.org>
Date: Tue, 31 May 2011 12:04:17 +0530
Message-ID: <BANLkTik63LY9JseOf850eO=rHBkfMSyp3w@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 87, Issue 19
From: chandra sekhar <cnalagala@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0015174a0e76e70c0404a48c975b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 31 May 2011 06:34:22 -0000

--0015174a0e76e70c0404a48c975b
Content-Type: text/plain; charset=ISO-8859-1

Hi,

Thanks for your response.

Which version of GRUB supports TFTP protocol and provide me the steps for
how to setup TFTP protocol.

Thanks,
Chandrasekhar N

On Fri, May 27, 2011 at 9:30 PM, <grub-devel-request@gnu.org> wrote:

> Send Grub-devel mailing list submissions to
>        grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>        https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>        grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>        grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>   1. Re: Facing problem when trying to enable TFTP in GRUB 0.97
>      legacy (Vladimir '?-coder/phcoder' Serbinenko)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Thu, 26 May 2011 16:48:40 -0400
> From: Vladimir '?-coder/phcoder' Serbinenko     <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Subject: Re: Facing problem when trying to enable TFTP in GRUB 0.97
>        legacy
> Message-ID: <4DDEBCA8.6060904@gmail.com>
> Content-Type: text/plain; charset="utf-8"
>
> On 26.05.2011 10:38, chandra sekhar wrote:
> > I am using GRUB0.97
> Not supported anymore
>
> --
> Regards
> Vladimir '?-coder/phcoder' Serbinenko
>
>
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: signature.asc
> Type: application/pgp-signature
> Size: 294 bytes
> Desc: OpenPGP digital signature
> URL:
> </archive/html/grub-devel/attachments/20110526/81582e2a/attachment.pgp>
>
> ------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> End of Grub-devel Digest, Vol 87, Issue 19
> ******************************************
>

--0015174a0e76e70c0404a48c975b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<br><br>Thanks for your response.<br><br>Which version of GRUB supports =
TFTP protocol and provide me the steps for how to setup TFTP protocol.<br><=
br>Thanks,<br>Chandrasekhar N <br><br><div class=3D"gmail_quote">On Fri, Ma=
y 27, 2011 at 9:30 PM,  <span dir=3D"ltr">&lt;<a href=3D"mailto:grub-devel-=
request@gnu.org">grub-devel-request@gnu.org</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">Send Grub-devel m=
ailing list submissions to<br>
 =A0 =A0 =A0 =A0<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a=
><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
 =A0 =A0 =A0 =A0<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-deve=
l" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
 =A0 =A0 =A0 =A0<a href=3D"mailto:grub-devel-request@gnu.org">grub-devel-re=
quest@gnu.org</a><br>
<br>
You can reach the person managing the list at<br>
 =A0 =A0 =A0 =A0<a href=3D"mailto:grub-devel-owner@gnu.org">grub-devel-owne=
r@gnu.org</a><br>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>
<br>
Today&#39;s Topics:<br>
<br>
 =A0 1. Re: Facing problem when trying to enable TFTP in GRUB 0.97<br>
 =A0 =A0 =A0legacy (Vladimir &#39;?-coder/phcoder&#39; Serbinenko)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Message: 1<br>
Date: Thu, 26 May 2011 16:48:40 -0400<br>
From: Vladimir &#39;?-coder/phcoder&#39; Serbinenko =A0 =A0 &lt;<a href=3D"=
mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>
To: <a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>
Subject: Re: Facing problem when trying to enable TFTP in GRUB 0.97<br>
 =A0 =A0 =A0 =A0legacy<br>
Message-ID: &lt;<a href=3D"mailto:4DDEBCA8.6060904@gmail.com">4DDEBCA8.6060=
904@gmail.com</a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;utf-8&quot;<br>
<br>
On 26.05.2011 10:38, chandra sekhar wrote:<br>
&gt; I am using GRUB0.97<br>
Not supported anymore<br>
<br>
--<br>
Regards<br>
Vladimir &#39;?-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: signature.asc<br>
Type: application/pgp-signature<br>
Size: 294 bytes<br>
Desc: OpenPGP digital signature<br>
URL: &lt;/archive/html/grub-devel/attachments/20110526/81582e2a/attachment.=
pgp&gt;<br>
<br>
------------------------------<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
End of Grub-devel Digest, Vol 87, Issue 19<br>
******************************************<br>
</blockquote></div><br>

--0015174a0e76e70c0404a48c975b--

