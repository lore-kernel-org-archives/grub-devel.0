Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N244F-0005Au-OI
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 10:27:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N244C-00059L-Ht
	for grub-devel@gnu.org; Sun, 25 Oct 2009 10:27:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2447-00056I-Oa
	for grub-devel@gnu.org; Sun, 25 Oct 2009 10:27:31 -0400
Received: from [199.232.76.173] (port=48973 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2447-000563-H3
	for grub-devel@gnu.org; Sun, 25 Oct 2009 10:27:27 -0400
Received: from mail-vw0-f183.google.com ([209.85.212.183]:51500)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1N2446-0003Bq-W9
	for grub-devel@gnu.org; Sun, 25 Oct 2009 10:27:27 -0400
Received: by vws13 with SMTP id 13so766196vws.14
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 07:27:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Iz++PDfZC4R9yliSkRBxm7Bj1u4AkylEKWiTCUSaWyQ=;
	b=lOpJAkDyaShhf3XWIRU+pXfaLo3KW0nBCQNaG6Xuz1nEl1n4hcPHLnmxUQ8ZTwYlDB
	fBZngvoXpJcbDAaj0kcKfiSQEWxa2FL3DoHOttDoXSdbkifT3/eTmeDMYp1IXRrdG/+P
	DCPLoobe3dxy4EHSSAjZQ4qW3evKhSzjDlzWI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=wBPx2UrHeO8aO1lNU/6c4UP5fFWF2LTBvaXW/KDQC7sRcwI6BxVVOOCJl/UCtNbY+e
	12BZmMhPoG1l8K2Da2iOdpNUKVO6MFrhVYG41fGFE8LrMKhWlIdCIO7cIpwLVLXEJ9bt
	3dAUx4/KtX67azH4pkAD3tiQPhmVTf6cxfVSk=
MIME-Version: 1.0
Received: by 10.220.124.88 with SMTP id t24mr7924406vcr.67.1256480845559; Sun, 
	25 Oct 2009 07:27:25 -0700 (PDT)
In-Reply-To: <48f46e890910240104o47421525o2cb7013a12696dc3@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910201220o677e522bxa277afa6c034998a@mail.gmail.com>
	<ca0f59980910202045l44646f23h511567c3b5d32878@mail.gmail.com>
	<a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
	<ca0f59980910212134y2c4dd2b8pc2527d898ead34a9@mail.gmail.com>
	<a5d587fb0910220041u54517d8cm3af9eeb93b491e01@mail.gmail.com>
	<ca0f59980910220115gfdcdd43sc44a7515f477a390@mail.gmail.com>
	<48f46e890910222259t1c8508b3h413d69020a373f32@mail.gmail.com>
	<ca0f59980910230031j6bdeb36em1f5422cca6f0d2d5@mail.gmail.com>
	<48f46e890910240104o47421525o2cb7013a12696dc3@mail.gmail.com>
Date: Mon, 26 Oct 2009 01:27:25 +1100
Message-ID: <48f46e890910250727g6bb5b762oeb8ca94f684b1cca@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636ed6a1077763a0476c33e97
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 25 Oct 2009 14:27:33 -0000

--001636ed6a1077763a0476c33e97
Content-Type: text/plain; charset=ISO-8859-1

On Sat, Oct 24, 2009 at 7:04 PM, Peter Cros <pxwpxw8@gmail.com> wrote:

> I can use grub-mkrescue to create an El Torito image and burn CD which
> boots and can run menu. Is that what you mean, or is there a way to boot
> direct from iso?
>
> Thanks
>
> Nevermind, multiboot /grub.img works, with some bugs in gfx for bios boot
on apple. (font missing no text on gfx, textmode is ok).



-- 
Cros (pxw)

--001636ed6a1077763a0476c33e97
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Oct 24, 2009 at 7:04 PM, Peter C=
ros <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw8@gmai=
l.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;">
I can use grub-mkrescue to create an El Torito image and burn CD which boot=
s and can run menu. Is that what you mean, or is there a way to boot=A0 dir=
ect from iso?<br><br>Thanks <br><div><div></div><br></div></blockquote><div=
>
Nevermind, multiboot /grub.img works, with some bugs in gfx for bios boot o=
n apple. (font missing no text on gfx, textmode is ok).<br>=A0</div></div><=
br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><br>

--001636ed6a1077763a0476c33e97--


