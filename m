Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lxh0b-0001Zr-TA
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 08:29:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lxh0a-0001Xg-AF
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:29:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lxh0V-0001QF-IS
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:29:27 -0400
Received: from [199.232.76.173] (port=36073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lxh0V-0001Q2-9w
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:29:23 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:35851)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lxh0U-0003gk-S0
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:29:23 -0400
Received: by ewy6 with SMTP id 6so1385572ewy.42
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 05:29:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=pAX00haismQPYjfdQSBV7ZpFuG8GupYNzdio0yQzsXs=;
	b=SEP8jwvnRe6CryVO425RchZ0iNqtQG5lDVqFRnBc5xj+tfTsIDZir0lJxUdrDpAxcD
	qfcopvKMguAEOziKcGQj9uJmI1DrCqSk0Ia7Ttnsaz/8Y0gp4SdPQ8zPE8kFmU+8GPGg
	lxz9iZI1QCUfPbR6lV/2vNz0gS8/ZfxYd0YiA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=r/HDN4+eJMDYjZ2GT3DCI79IMM05iMimlVTFzA3OH4rdNSxNDYnJEadDqBfVrasYdL
	8UDBXNgCRrzrZn6/mJ0OmYXpT6Uz43dy8ynP/izPhKcUKP6+yGv8oqI1xmaoa57yOPum
	Vflqbg4LUxTWCp2qOG1NYx00vgzMVbHVIl+KY=
MIME-Version: 1.0
Received: by 10.210.40.10 with SMTP id n10mr3527713ebn.42.1240662561922; Sat, 
	25 Apr 2009 05:29:21 -0700 (PDT)
In-Reply-To: <49E72F81.5000808@gmail.com>
References: <49955BD7.2070206@gmail.com> <200904111907.08977.okuji@enbug.org>
	<49E0B331.4010305@gmail.com> <200904150055.36476.okuji@enbug.org>
	<49E72F81.5000808@gmail.com>
Date: Sat, 25 Apr 2009 14:29:21 +0200
Message-ID: <d7ead6de0904250529w5067021dp61c5b40b64448572@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be2764a2048046860433e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Test command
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
X-List-Received-Date: Sat, 25 Apr 2009 12:29:28 -0000

--0015174be2764a2048046860433e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

commited

On Thu, Apr 16, 2009 at 3:15 PM, phcoder <phcoder@gmail.com> wrote:

> BTW, I think you can simplify test_parse. For example, you write "if (*argn
>> + 2 < argc ...)" many times, but it should be possible to test this
>> condition only once per loop.
>>
> Optimised. Perhaps compiler optimised this anyway but it made code more
> readable
>
>
>> Regards,
>> Okuji
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>

--0015174be2764a2048046860433e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

commited<br><br><div class=3D"gmail_quote">On Thu, Apr 16, 2009 at 3:15 PM,=
 phcoder <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder=
@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
<div class=3D"im"><blockquote class=3D"gmail_quote" style=3D"border-left: 1=
px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"=
>
BTW, I think you can simplify test_parse. For example, you write &quot;if (=
*argn + 2 &lt; argc ...)&quot; many times, but it should be possible to tes=
t this condition only once per loop.<br>
</blockquote></div>
Optimised. Perhaps compiler optimised this anyway but it made code more rea=
dable<div><div></div><div class=3D"h5"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Regards,<br>
Okuji<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>
<br>
<br></div></div><font color=3D"#888888">
-- <br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br>

--0015174be2764a2048046860433e--


