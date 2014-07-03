Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2W35-0006p8-W0
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 21:42:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44512)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xmen03@gmail.com>) id 1X2W34-0006oq-3r
	for grub-devel@gnu.org; Wed, 02 Jul 2014 21:42:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xmen03@gmail.com>) id 1X2W33-0007Gy-0c
	for grub-devel@gnu.org; Wed, 02 Jul 2014 21:42:54 -0400
Received: from mail-oa0-x22f.google.com ([2607:f8b0:4003:c02::22f]:60993)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xmen03@gmail.com>) id 1X2W32-0007Fc-ST
	for grub-devel@gnu.org; Wed, 02 Jul 2014 21:42:52 -0400
Received: by mail-oa0-f47.google.com with SMTP id n16so13278197oag.34
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 18:42:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=y2s1QnyAEnayi8VEAO2iWxaJZ2c2floOPzLYbEI8onU=;
	b=RLZYCVujpty26yFY90eNlASyH0Vcq4DTu63uxdc6NqA47oyJjqgrTig1qAvXZsPhSO
	opNzd3KN6/ItYn6qOHqYFKSWtJ2ZZiYr1n91I/tvzCC0K7+dEShsUxLeeLwfr/ecU+bk
	bLPIbt+SUfeg4eDpM2cp2AaGRDGJsUOQj3U6I7rCZbEt6Iw8CjbUCOAL+KL41oMOFDEI
	3fDgZdoWF1mfCw5404MYvS86kOT6o4mkUC8OwHY0y84CDKbtdO1tqVtAEVjrsgqH9URx
	bxEk5J73fTM91d09Qv3j20umxt87BLUzu4T5SnnqI4eMrrgeM7gTqtH6/SkHQKNAdgUc
	gwdg==
MIME-Version: 1.0
X-Received: by 10.182.96.71 with SMTP id dq7mr1513826obb.42.1404351771924;
	Wed, 02 Jul 2014 18:42:51 -0700 (PDT)
Received: by 10.182.47.166 with HTTP; Wed, 2 Jul 2014 18:42:51 -0700 (PDT)
In-Reply-To: <BLU180-W261B0E85996F6A009A607398060@phx.gbl>
References: <BLU180-W261B0E85996F6A009A607398060@phx.gbl>
Date: Thu, 3 Jul 2014 09:42:51 +0800
Message-ID: <CALOp9KtJdL=9+87mqaJ+Wyj7Moh0Aa-34AX15YFg-XSMSEN6ng@mail.gmail.com>
Subject: Re: touch support in Grub2
From: Fino Meng <xmen03@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c328f48160ca04fd402071
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22f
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
X-List-Received-Date: Thu, 03 Jul 2014 01:42:55 -0000

--001a11c328f48160ca04fd402071
Content-Type: text/plain; charset=UTF-8

no interrupt,

u can polling the touch IC's registers, should work.

BR/fino


On Wed, Jul 2, 2014 at 1:41 PM, JinJing <jjin_750629@hotmail.com> wrote:

> Hi, my dear friends
>
> I am wondering whether it's possible to add touch support inside Grub 2 to
> let
> customer select OS via touch screen? In current version, which part of
> Grub source code handle
> the keyboard event? I can't find it in the gfxmenu directory.
>
> Thanks
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a11c328f48160ca04fd402071
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>no interrupt,<br><br></div><div>u can polling the tou=
ch IC&#39;s registers, should work.<br><br></div><div>BR/fino<br></div></di=
v><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On Wed, Jul=
 2, 2014 at 1:41 PM, JinJing <span dir=3D"ltr">&lt;<a href=3D"mailto:jjin_7=
50629@hotmail.com" target=3D"_blank">jjin_750629@hotmail.com</a>&gt;</span>=
 wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">


<div><div dir=3D"ltr">Hi, my dear friends<br><br>I am wondering whether it&=
#39;s possible to add touch support inside Grub 2 to let <br>customer selec=
t OS via touch screen? In current version, which part of Grub source code h=
andle<br>
the keyboard event? I can&#39;t find it in the gfxmenu directory.<br><br>Th=
anks<br> 		 	   		  </div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--001a11c328f48160ca04fd402071--

