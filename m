Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVIac-0003rT-9q
	for mharc-grub-devel@gnu.org; Sun, 04 Jul 2010 02:22:06 -0400
Received: from [140.186.70.92] (port=54226 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVIaX-0003qx-NR
	for grub-devel@gnu.org; Sun, 04 Jul 2010 02:22:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <svenkatkumar90@gmail.com>) id 1OVIaW-00086l-7W
	for grub-devel@gnu.org; Sun, 04 Jul 2010 02:22:01 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:37353)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <svenkatkumar90@gmail.com>) id 1OVIaV-00086M-R8
	for grub-devel@gnu.org; Sun, 04 Jul 2010 02:22:00 -0400
Received: by pwi9 with SMTP id 9so4435152pwi.0
	for <grub-devel@gnu.org>; Sat, 03 Jul 2010 23:21:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=z/hcE/eznoLEGLTwIa8zL7ZU8BSGIF32MeYFBp96B+8=;
	b=B3fZ8eLM4bysvIXXhs+LAJVZuFku3nuRREsC7KKlzPq+SLejdrWCna1It1XdmcNW0c
	THH828Ro7qebahxIUj3vytCNxHVMG2Q5vFH4ztdtww7gSgyFUbFIU0wWybjSvXkMsZ2A
	1a9CbpkSCOMbTYkY9yybbyrXP46AHwfJZ2FFU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=w0Dn6eTGTXuVXqK8YOVuOnK6KK7pk8ILnZPi1fAARMPiooDvwUVHugUOsIgi7jGQjN
	3QkYgNlQKLTDJhflk6Mc/GOq7ly34AEayCqf4OXdZOZHv9Z3iEkWtJHkgixp39aevhJ9
	rTIuG8fscDb25RNM9kj7S7OgULP5APwW6ADVY=
MIME-Version: 1.0
Received: by 10.142.132.12 with SMTP id f12mr1388290wfd.223.1278224517702; 
	Sat, 03 Jul 2010 23:21:57 -0700 (PDT)
Received: by 10.142.52.14 with HTTP; Sat, 3 Jul 2010 23:21:57 -0700 (PDT)
In-Reply-To: <4C2E7941.2050505@isaac.cedarswampstudios.org>
References: <63A4C2F2B04E2948B033568534F6C9C578E3D737EE@GVW1095EXB.americas.hpqcorp.net>
	<4C2CEFAB.8090308@gmail.com>
	<4C2E7941.2050505@isaac.cedarswampstudios.org>
Date: Sun, 4 Jul 2010 12:06:57 +0545
Message-ID: <AANLkTilU4yUhcDCVw_Bz9G_dCuYOD3aDIIHy043t383N@mail.gmail.com>
From: venkat kumar <svenkatkumar90@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd29cb6522519048a89d643
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 and hybrid MBR booting
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Jul 2010 06:22:03 -0000

--000e0cd29cb6522519048a89d643
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

sir,
    i am new to grub and other provisions supported by linux .kindly explai=
n
what is grub,boot partition,mbr code, rtl ,etc.......
thnkyou


On Sat, Jul 3, 2010 at 5:26 AM, Isaac Dupree <ml@isaac.cedarswampstudios.or=
g
> wrote:

> On 07/01/10 15:42, Vladimir '=F6-coder/phcoder' Serbinenko wrote:
>
>> After moving of partitions containing it's recommended to reinstall
>> bootloader
>>
>
>
>  But I don't see the need to standartise the interface between MBR code
>> and the rest. Standartisation is good only for interoperability between
>> different software. But in this case both parts are from the same
>> bootloader so it will only reduce flexibility.
>>
>
> Two pieces of software: bootloader (e.g. GRUB 2) and partition
> mover/rearranger (e.g. Parted).
>
> I say it would be nice if on GPT with recommended GRUB install (including
> using BIOS Boot Partition), if we did not "[recommend] to reinstall
> bootloader" but instead promised that everything* would keep working with=
out
> any bootloader reinstall.
>
> *except if partition numbering is rearranged and grub.cfg uses partition
> numbers not UUIDs, then the grub.cfg may need editing, but this is no
> different than a Linux partition's /etc/fstab maybe needing editing.
>
> Is it possible for us to promise that?--what are the disadvantages of doi=
ng
> so?
>
> -Isaac
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd29cb6522519048a89d643
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

sir,<br>=A0=A0=A0 i am new to grub and other provisions supported by linux =
.kindly explain what is grub,boot partition,mbr code, rtl ,etc.......<br>th=
nkyou<br><br><br><div class=3D"gmail_quote">On Sat, Jul 3, 2010 at 5:26 AM,=
 Isaac Dupree <span dir=3D"ltr">&lt;<a href=3D"mailto:ml@isaac.cedarswampst=
udios.org">ml@isaac.cedarswampstudios.org</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On 07/01/10 15:42=
, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
After moving of partitions containing it&#39;s recommended to reinstall<br>
bootloader<br>
</blockquote>
<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
But I don&#39;t see the need to standartise the interface between MBR code<=
br>
and the rest. Standartisation is good only for interoperability between<br>
different software. But in this case both parts are from the same<br>
bootloader so it will only reduce flexibility.<br>
</blockquote>
<br>
Two pieces of software: bootloader (e.g. GRUB 2) and partition mover/rearra=
nger (e.g. Parted).<br>
<br>
I say it would be nice if on GPT with recommended GRUB install (including u=
sing BIOS Boot Partition), if we did not &quot;[recommend] to reinstall boo=
tloader&quot; but instead promised that everything* would keep working with=
out any bootloader reinstall.<br>

<br>
*except if partition numbering is rearranged and grub.cfg uses partition nu=
mbers not UUIDs, then the grub.cfg may need editing, but this is no differe=
nt than a Linux partition&#39;s /etc/fstab maybe needing editing.<br>
<br>
Is it possible for us to promise that?--what are the disadvantages of doing=
 so?<br>
<br>
-Isaac<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--000e0cd29cb6522519048a89d643--

