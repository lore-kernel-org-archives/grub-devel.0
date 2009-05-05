Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1Lle-0007Os-FJ
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 10:37:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1Llb-0007NY-Dt
	for grub-devel@gnu.org; Tue, 05 May 2009 10:37:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1LlW-0007KK-FQ
	for grub-devel@gnu.org; Tue, 05 May 2009 10:37:06 -0400
Received: from [199.232.76.173] (port=50150 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1LlW-0007K6-9h
	for grub-devel@gnu.org; Tue, 05 May 2009 10:37:02 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:45864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1M1LlV-0002IW-Oe
	for grub-devel@gnu.org; Tue, 05 May 2009 10:37:02 -0400
Received: by ti-out-0910.google.com with SMTP id b6so511780tic.10
	for <grub-devel@gnu.org>; Tue, 05 May 2009 07:36:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=E3jeY2MjDHUJ3fmx8I3eCZ1TbPzDS8WeX2LPxYk44/w=;
	b=r+awb2WIIj0YDoJyiOV9m7xpxLVgIF05Q1HH4Yy+Ko2/CFd058CB2O+6lwMot40PgE
	H6JfguM+0woNMhhBKy+z1G9DmaLtzsxrXpFLlzzgjMFjK/0enFy2uoienk8s7vycehbd
	y+DxZBZfdaD6w/GdIdB/gEufnaQxYPSeg9TS0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=thjH2uFTcYWf6J2eRD4drvRxiGIGkLC0QAu8cgwgwO5F7egKnBRyjNnWtpQRk6ts+M
	IIFaREMTxhBgZ3Qpjp7K7lmpyYX4+jwjE/MbcN36eclTQXHxrwV4k3jcEax0xq0tKbCc
	o2rSSG3rehaSa6cQLEhzkR9AdX4eBrq4lJcS8=
MIME-Version: 1.0
Received: by 10.220.76.207 with SMTP id d15mr278820vck.31.1241534218634; Tue, 
	05 May 2009 07:36:58 -0700 (PDT)
In-Reply-To: <d7ead6de0905050525v2233ed37rbc19cde5e394c19a@mail.gmail.com>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
	<ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
	<d7ead6de0905050523w2df12e01k6817f8ab340502a9@mail.gmail.com>
	<d7ead6de0905050525v2233ed37rbc19cde5e394c19a@mail.gmail.com>
Date: Wed, 6 May 2009 00:36:58 +1000
Message-ID: <48f46e890905050736i7892e226lab181151cf593286@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e64754ea14093204692b36b3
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
X-List-Received-Date: Tue, 05 May 2009 14:37:08 -0000

--0016e64754ea14093204692b36b3
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, May 5, 2009 at 10:25 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Forgot the most important question: does it help in any way to generate a
> suitable dump within grub itself?
>

For the user - yes, it avoids the need to use a pc-bios boot to get the
dump.
Or if it improves efi loadbios support for some graphics 3d agp drivers, at
present this is very limited for apple efi. (works for me with ATI fglrx
driver on x86 kernel, but not for nvidia or x86_64).


Cros (pxw)

--0016e64754ea14093204692b36b3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, May 5, 2009 at 10:25 PM, Vladimi=
r &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phco=
der@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im"><br><br></div>Forgot the most important question: does it=
 help in any way to generate a suitable dump within grub itself?<br></block=
quote><div><br>For the user - yes, it avoids the need to use a pc-bios boot=
 to get the dump.<br>
Or if it improves efi loadbios support for some graphics 3d agp drivers, at=
 present this is very limited for apple efi. (works for me with ATI fglrx d=
river on x86 kernel, but not for nvidia or x86_64).<br><br></div></div>
=A0<br>Cros (pxw)<br><br><br>

--0016e64754ea14093204692b36b3--


