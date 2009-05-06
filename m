Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1inG-00083p-4v
	for mharc-grub-devel@gnu.org; Wed, 06 May 2009 11:12:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1inD-00080u-QT
	for grub-devel@gnu.org; Wed, 06 May 2009 11:12:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1inB-0007z1-B3
	for grub-devel@gnu.org; Wed, 06 May 2009 11:12:17 -0400
Received: from [199.232.76.173] (port=43690 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1inB-0007yd-5F
	for grub-devel@gnu.org; Wed, 06 May 2009 11:12:17 -0400
Received: from ey-out-1920.google.com ([74.125.78.146]:41338)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M1inA-0007BI-GF
	for grub-devel@gnu.org; Wed, 06 May 2009 11:12:16 -0400
Received: by ey-out-1920.google.com with SMTP id 13so48597eye.24
	for <grub-devel@gnu.org>; Wed, 06 May 2009 08:12:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=79q19gUFWqAVLeN/svfbGPCbcFvK42YMRToB6QNdl70=;
	b=K3uMjwN1cB/oFdBtLQHbCqOzWwgMiUxkyyok06Vd0JTlhc2aoeyVk/JtcIuGBGBnG0
	u25+1L0tG+HU6Vbu9C80XeSqsORAdvRh+b9a8BCWoW240dwa21Lk0a0f2Ucgw4f1lVA5
	Dy0KPfdUP6O4/Xo0ZM8iVgj99sFb2N4a/d9I8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=s9Mrz5+F7jNQYn2CaYA3bgGKEn4a9XtC/KOEbJJriR0lS+IWzcyFdrvdO6rWOhBvSZ
	e2TUbyADApDxkh2zt04rRmTbB+4VM4eHNhDkhUcsen9OWYTqy3UCMsVuCrpkJJOTKPBx
	6QwXJZqWzIA+gyqw+x+nswthlI0UDcWDDLNH4=
MIME-Version: 1.0
Received: by 10.210.78.16 with SMTP id a16mr1677641ebb.74.1241622734911; Wed, 
	06 May 2009 08:12:14 -0700 (PDT)
In-Reply-To: <1241620317.3746.8.camel@fz.local>
References: <1241620317.3746.8.camel@fz.local>
Date: Wed, 6 May 2009 17:12:14 +0200
Message-ID: <d7ead6de0905060812n3a5ff52fj26d8339a8166eb37@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1eb700f3a1e04693fd207
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-install --root-directory=/mnt /dev/sda1 fails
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
X-List-Received-Date: Wed, 06 May 2009 15:12:20 -0000

--000e0cd1eb700f3a1e04693fd207
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Wed, May 6, 2009 at 4:31 PM, Felix Zielcke <fzielcke@z-51.de> wrote:

> Hello list,
>
> grub-install with some --root-directory option and a partition given as
> setup device and not a whole disk doestn't work, i.e. blocklists are
> used.
> grub-setup fails that it can't find the core.img.
>
> The problem are these 2 lines in setup():
> core_path_dev = grub_util_get_path (dir, core_file);
> ...
> file = grub_file_open (core_path_dev);
>
> core_path_dev contains the full path given with the `-d' or
> `--directory' option for example /mnt/boot/grub.
>
> This can't work because /mnt is a different filesystem and so GRUB only
> sees /boot/grub.
> Removing the /mnt part from it works fine:
> (gdb) set core_path_dev="/boot/grub/core.img"
> (gdb) print *file->device->disk
> $13 = {name = 0x640b90 "hd1,1", dev = 0x62f520, total_sectors = 16777216,
> has_partitions = 1, id = 1, partition = 0x640c10, read_hook = 0, data = 0x0}
>
> The only solution that comes to my mind for this problem is, to
> introduce a `--root-directory' option and making the `--directory'
> option relative to it.
>
> Does anyone have a better idea?

Don't we already have a function which transforms host directory into grub
directory? AFAIR we have.

>
> --
> Felix Zielcke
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

--000e0cd1eb700f3a1e04693fd207
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Wed, May 6, 2009 at 4:31 PM, Felix Zi=
elcke <span dir=3D"ltr">&lt;<a href=3D"mailto:fzielcke@z-51.de">fzielcke@z-=
51.de</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;">
Hello list,<br>
<br>
grub-install with some --root-directory option and a partition given as<br>
setup device and not a whole disk doestn&#39;t work, i.e. blocklists are<br=
>
used.<br>
grub-setup fails that it can&#39;t find the core.img.<br>
<br>
The problem are these 2 lines in setup():<br>
core_path_dev =3D grub_util_get_path (dir, core_file);<br>
...<br>
file =3D grub_file_open (core_path_dev);<br>
<br>
core_path_dev contains the full path given with the `-d&#39; or<br>
`--directory&#39; option for example /mnt/boot/grub.<br>
<br>
This can&#39;t work because /mnt is a different filesystem and so GRUB only=
<br>
sees /boot/grub.<br>
Removing the /mnt part from it works fine:<br>
(gdb) set core_path_dev=3D&quot;/boot/grub/core.img&quot;<br>
(gdb) print *file-&gt;device-&gt;disk<br>
$13 =3D {name =3D 0x640b90 &quot;hd1,1&quot;, dev =3D 0x62f520, total_secto=
rs =3D 16777216, has_partitions =3D 1, id =3D 1, partition =3D 0x640c10, re=
ad_hook =3D 0, data =3D 0x0}<br>
<br>
The only solution that comes to my mind for this problem is, to<br>
introduce a `--root-directory&#39; option and making the `--directory&#39;<=
br>
option relative to it.<br>
<br>
Does anyone have a better idea?</blockquote><div>Don&#39;t we already have =
a function which transforms host directory into grub directory? AFAIR we ha=
ve.=A0 <br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1p=
x solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
--<br>
Felix Zielcke<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--000e0cd1eb700f3a1e04693fd207--


