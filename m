Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXL9b-0000lS-9K
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 21:48:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55033)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXL9X-0000kI-Ii
	for grub-devel@gnu.org; Mon, 07 Apr 2014 21:48:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXL9W-00064F-78
	for grub-devel@gnu.org; Mon, 07 Apr 2014 21:48:43 -0400
Received: from mail-ob0-x22d.google.com ([2607:f8b0:4003:c01::22d]:35558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXL9V-000649-Vs
	for grub-devel@gnu.org; Mon, 07 Apr 2014 21:48:42 -0400
Received: by mail-ob0-f173.google.com with SMTP id gq1so294436obb.32
	for <grub-devel@gnu.org>; Mon, 07 Apr 2014 18:48:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=6MbBhaLnXjklOfD3psfu+/5tYBk6GJBtBDKVYt2yBUk=;
	b=sSenm81K7R2oDqNhVvtRbzr8FRa1Gh1Uzuby7ubxqFpxo2kgLnw5nPoUpX1o5Yq2bk
	GFpfbqWu9RFx2VZ3uPUQZUFITMRltVXJNY9kwBrGiajJd5s0l0YmBuDD2jqyMbhvHtw8
	wE8BE/tiDqxz08BLihKAhaYjdFGy+ZIihGJyXQ1SFh6ym0K24tU3vGQ87oq/J5EbTt1m
	PS0GpDUdkHcaTiiSaW40/8Ks5wcc8e8gmzZh5s2pGVpzNnbyGoIxH8Dg1fDNSD2Ycyod
	7iwoBL0R1E4P0c6VxyBoOLJFjL6+PDp0WQnKFdLQBgfX5MAofhV2g23ti9Bgq+Nwq3ZR
	/UtQ==
MIME-Version: 1.0
X-Received: by 10.60.83.234 with SMTP id t10mr788440oey.4.1396921721267; Mon,
	07 Apr 2014 18:48:41 -0700 (PDT)
Received: by 10.182.161.116 with HTTP; Mon, 7 Apr 2014 18:48:41 -0700 (PDT)
In-Reply-To: <11377501.1396921404826.JavaMail.root@mswamui-thinleaf.atl.sa.earthlink.net>
References: <11377501.1396921404826.JavaMail.root@mswamui-thinleaf.atl.sa.earthlink.net>
Date: Mon, 7 Apr 2014 21:48:41 -0400
Message-ID: <CAKCeAn89whnBavfwL+Te4_xk3wCrWoU_4JY5MVKgRNEb3dnLQA@mail.gmail.com>
Subject: Re: XP, 8.1 and UEFI with grub2?
From: SevenBits <sevenbitstech@gmail.com>
To: "coifed48641@mypacks.net" <coifed48641@mypacks.net>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0116019cf9ab0204f67e2e70
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22d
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
X-List-Received-Date: Tue, 08 Apr 2014 01:48:44 -0000

--089e0116019cf9ab0204f67e2e70
Content-Type: text/plain; charset=UTF-8

On Monday, April 7, 2014, <coifed48641@mypacks.net> wrote:

> Grub Gurus
>
> Perhaps this is good timing for this
> question.  I hope I am asking it in the right place.  I have been
> using Ubuntu and XP multiboot for quite some time and using Ubuntu
> more and XP less.  With support for XP expiring April 8 I would like
> to stop using it while connected to the internet.  My goal is to
> multiboot XP, Ubuntu and 8.1 on the same 64 bit new machine.
>
>
>
> My question is if XP requires legacy
> BIOS and it is available (?) but 8.1 requires UEFI (?) does this
> prevent grub2 from accessing the three OSs from a single menu.  Can
> Grub2 switch between legacy BIOS and UEFI or does this require a
> process like changing BIOS settings?


This is determined by your firmware, and not by GRUB. In general, no, this
isn't possible. On some firmware, you can switch between BIOS and UEFI, but
this is done by a setting in the options menu and requires a reboot
typically.

Also, UEFI is required on all *new* PCs running Win 8. It is not a general
requirement.


> The (?)s above mean I do not
> know if those assumptions are correct.  I suspect Ubuntu is
> compatible with both and the only problem is between XP and 8.1.


Most hardware that can run XP probably can't run Windows 8.1 AFAIK.


> I
> have collected multiboot info from MS on XP and 7 but if I need to
> purchase new hardware why install a new OS that is already obsolete.
>
> Any pointers to how the UEFI/legacy
> works,  hardware compatibility requirements for this to be possible,
> or related issues would be much appreciated.
>
> Thanks in advance,  I always enjoy
> reading the messages in this list.
>
> Randy
>
> _______________________________________________
> Help-grub mailing list
> Help-grub@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/help-grub
>

--089e0116019cf9ab0204f67e2e70
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Monday, April 7, 2014,  &lt;<a href=3D"mailto:coifed48641@mypacks.net">c=
oifed48641@mypacks.net</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Gru=
b Gurus<br>

<br>
Perhaps this is good timing for this<br>
question. =C2=A0I hope I am asking it in the right place. =C2=A0I have been=
<br>
using Ubuntu and XP multiboot for quite some time and using Ubuntu<br>
more and XP less. =C2=A0With support for XP expiring April 8 I would like<b=
r>
to stop using it while connected to the internet. =C2=A0My goal is to<br>
multiboot XP, Ubuntu and 8.1 on the same 64 bit new machine.<br>
<br>
<br>
<br>
My question is if XP requires legacy<br>
BIOS and it is available (?) but 8.1 requires UEFI (?) does this<br>
prevent grub2 from accessing the three OSs from a single menu. =C2=A0Can<br=
>
Grub2 switch between legacy BIOS and UEFI or does this require a<br>
process like changing BIOS settings?</blockquote><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"></blockquote><div><br></div><div>This is determined by your firmware, =
and not by GRUB. In general, no, this isn&#39;t possible. On some firmware,=
 you can switch between BIOS and UEFI, but this is done by a setting in the=
 options menu and requires a reboot typically.</div>
<div><br></div><div>Also, UEFI is required on all *new* PCs running Win 8. =
It is not a general requirement.</div><div>=C2=A0</div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">
The (?)s above mean I do not<br>
know if those assumptions are correct. =C2=A0I suspect Ubuntu is<br>
compatible with both and the only problem is between XP and 8.1.</blockquot=
e><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex"></blockquote><div><br></div><div>Most hard=
ware that can run XP probably can&#39;t run Windows 8.1 AFAIK.</div>
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">I<br>
have collected multiboot info from MS on XP and 7 but if I need to<br>
purchase new hardware why install a new OS that is already obsolete.<br>
<br>
Any pointers to how the UEFI/legacy<br>
works, =C2=A0hardware compatibility requirements for this to be possible,<b=
r>
or related issues would be much appreciated.<br>
<br>
Thanks in advance, =C2=A0I always enjoy<br>
reading the messages in this list.<br>
<br>
Randy<br>
<br>
_______________________________________________<br>
Help-grub mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Help-gru=
b@gnu.org&#39;)">Help-grub@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" target=3D"_bla=
nk">https://lists.gnu.org/mailman/listinfo/help-grub</a><br>
</blockquote>

--089e0116019cf9ab0204f67e2e70--

