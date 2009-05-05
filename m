Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1Lw7-0005zS-Dq
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 10:47:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1Lw5-0005zF-6Z
	for grub-devel@gnu.org; Tue, 05 May 2009 10:47:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1Lw3-0005yx-Fo
	for grub-devel@gnu.org; Tue, 05 May 2009 10:47:56 -0400
Received: from [199.232.76.173] (port=40284 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1Lw3-0005yu-DS
	for grub-devel@gnu.org; Tue, 05 May 2009 10:47:55 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:21230)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M1Lw2-0004NF-Us
	for grub-devel@gnu.org; Tue, 05 May 2009 10:47:55 -0400
Received: by ey-out-1920.google.com with SMTP id 13so988160eye.24
	for <grub-devel@gnu.org>; Tue, 05 May 2009 07:47:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=P8t2OeURUVAxK/6Q32uG3vJhyb0VR86jkwncBsf7pvQ=;
	b=gl+tlT3TIW+lx/vhfaPcKICD282yHlJdBW1J4t9bzf5sl6CQ5J2YbpoEU/gp8XPeZP
	UGhKJ8hBT23QGJIxFLCP7NTiqn1bp1BBiP+czjOiPQa1JtImG/C9CLFNr0yGdsAUWCM0
	KIzT/LGZhN+Jr9v7aB1d8xOmKNokSTN4OooNo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=xYaPU8S/A8xnBlKbjEv2aYbMzcrk0Lgu6FgwvjbNbB0qflT7fDdzO11TMlHrUlFmXm
	vE4Qn8SW5YX5+QTH2mhvBKR9uTW7EBZ43vyEuLJCR6N8ng8Uz8iUPgrTM13s4yJLoHD+
	P21oFFV0lKkPJSFhW3YMfRj2dAsuejZ0Ghvgg=
MIME-Version: 1.0
Received: by 10.210.20.17 with SMTP id 17mr2552961ebt.30.1241534874046; Tue, 
	05 May 2009 07:47:54 -0700 (PDT)
In-Reply-To: <48f46e890905050736i7892e226lab181151cf593286@mail.gmail.com>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
	<ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
	<d7ead6de0905050523w2df12e01k6817f8ab340502a9@mail.gmail.com>
	<d7ead6de0905050525v2233ed37rbc19cde5e394c19a@mail.gmail.com>
	<48f46e890905050736i7892e226lab181151cf593286@mail.gmail.com>
Date: Tue, 5 May 2009 16:47:53 +0200
Message-ID: <d7ead6de0905050747k751a5af4r3fc8683cfdb9b072@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be73224e21a04692b5d5a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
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
X-List-Received-Date: Tue, 05 May 2009 14:47:57 -0000

--0015174be73224e21a04692b5d5a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, May 5, 2009 at 4:36 PM, Peter Cros <pxwpxw8@gmail.com> wrote:

>
>
> On Tue, May 5, 2009 at 10:25 PM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>>
>>
>> Forgot the most important question: does it help in any way to generate a
>> suitable dump within grub itself?
>>
>
> For the user - yes, it avoids the need to use a pc-bios boot to get the
> dump.
> Or if it improves efi loadbios support for some graphics 3d agp drivers, at
> present this is very limited for apple efi. (works for me with ATI fglrx
> driver on x86 kernel, but not for nvidia or x86_64).
>
Soory for misunderstanding the actual question was "can device-properties be
used for generating suitable biosdump"

>
>
> Cros (pxw)
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174be73224e21a04692b5d5a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, May 5, 2009 at 4:36 PM, Peter Cr=
os <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw8@gmail=
.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bo=
rder-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding=
-left: 1ex;">
<br><br><div class=3D"gmail_quote"><div class=3D"im">On Tue, May 5, 2009 at=
 10:25 PM, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt=
;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><br><br></div>Forgot the most important question: does it help in any =
way to generate a suitable dump within grub itself?<br></blockquote></div><=
div><br>For the user - yes, it avoids the need to use a pc-bios boot to get=
 the dump.<br>

Or if it improves efi loadbios support for some graphics 3d agp drivers, at=
 present this is very limited for apple efi. (works for me with ATI fglrx d=
river on x86 kernel, but not for nvidia or x86_64).<br></div></div></blockq=
uote>
<div>Soory for misunderstanding the actual question was &quot;can device-pr=
operties be used for generating suitable biosdump&quot; <br></div><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"gmail_quote"><div><br></div></div>
=A0<br>Cros (pxw)<br><br><br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--0015174be73224e21a04692b5d5a--


