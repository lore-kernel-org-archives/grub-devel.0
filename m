Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0LPF-0006Rr-Hg
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 16:01:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0LPE-0006Rl-0L
	for grub-devel@gnu.org; Sat, 02 May 2009 16:01:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0LP9-0006RX-2V
	for grub-devel@gnu.org; Sat, 02 May 2009 16:01:51 -0400
Received: from [199.232.76.173] (port=37805 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0LP8-0006RU-To
	for grub-devel@gnu.org; Sat, 02 May 2009 16:01:46 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:42311)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0LP8-00062t-4V
	for grub-devel@gnu.org; Sat, 02 May 2009 16:01:46 -0400
Received: by ewy6 with SMTP id 6so3120737ewy.42
	for <grub-devel@gnu.org>; Sat, 02 May 2009 13:01:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=mCY4le+Dn2lybuL4hBk2kGBPqLLWSbf42ijx1srOjWE=;
	b=uOplrOEQS/jWYhtANuGU0cB/T7GJmYO5AYsFMIvvLouU1+KpX2oMKnAC0HvMXYGWfY
	lzm5e7tThyz90yowHh2GpPwJSK/78QftPCISKa+IBRSMwJK0Hq5v0B7hl0cYWx+P41vD
	4mbBAy7RdM9IOayPbXu+VJhwZd7TGxIAyKf64=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ulepVJKMpeYAUmRlll/OPtCB7Jdxe5eqdr4p75f9MIxrQRg3Y8svILXXu0oyGg5D9w
	EWA/E1zkczhJkV4gq28kNkelc78oQcokbxpnfpUvGTZpQamuwaj+goSkRz0PjhCmzld+
	j54/VL4T9JvII4ZK9eMO8XagtVlhuXUww6qjc=
MIME-Version: 1.0
Received: by 10.210.10.11 with SMTP id 11mr4302106ebj.71.1241294505197; Sat, 
	02 May 2009 13:01:45 -0700 (PDT)
In-Reply-To: <49FC96A1.1050504@nic.fi>
References: <49FC96A1.1050504@nic.fi>
Date: Sat, 2 May 2009 22:01:45 +0200
Message-ID: <d7ead6de0905021301n44c80dfp48cca59b319bd4d4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be0780b40800468f366ca
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: absence notice...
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
X-List-Received-Date: Sat, 02 May 2009 20:01:52 -0000

--0015174be0780b40800468f366ca
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, Vesa. Take your time and have fun.

2009/5/2 Vesa J=E4=E4skel=E4inen <chaac@nic.fi>

> Hi All,
>
> I will be absence from the project related work for a while... So please
> feel free to continue or replace the work that I may have got pending.
>
> Some tasks that could be done:
>
> - Video API: save/restore mode. Use "anonymous" data structure that only
> device driver itself understands. Having one common block that video
> subsystem understands and can choose proper video driver. Idea is to
> save mode and then execute something in different mode (Eg. test
> videomode) and then restore back to working one if it does not work.
>
> struct
> {
>        // common part
>        char *driver_name/id;
>
>        // driver specific data
>        char driver_specific[0];
> };
>
> - MM: improve allocation strategy to allocate from start or end of area.
> Add more memory areas to MM. Needed at least on x86 with Real Mode
> possibility (eg. PCBIOS in use). Need to have difference between lowmem
> (< 1MiB) vs. highmem. GRUB normal code/data should go to highmem. BIOS
> access data need to go to lowmem. OS kernel code probably should be
> loaded at begining on highmem.
>
I will do this.  I know you already had some work for mm underway that's wh=
y
I wasn't doing it. Could you send what you already have even if it's far
from complete?

>
> Colin: Please feel free to integrate graphical menu change without my
> approval. If you feel unsure, please ask in mailing list.
>
> Can't remember anything else for this occasion what important would have
> been under the work.

Framebuffer/vbe split ;)

>
>
> I might read this mailing list occasionally, but don't be suppriced if I
> do not notice questions addressed to me.
>
> Thanks,
> Vesa J=E4=E4skel=E4inen
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

--0015174be0780b40800468f366ca
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, Vesa. Take your time and have fun. <br><br><div class=3D"gmail_quote=
">2009/5/2 Vesa J=E4=E4skel=E4inen <span dir=3D"ltr">&lt;<a href=3D"mailto:=
chaac@nic.fi">chaac@nic.fi</a>&gt;</span><br><blockquote class=3D"gmail_quo=
te" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt=
 0.8ex; padding-left: 1ex;">
Hi All,<br>
<br>
I will be absence from the project related work for a while... So please<br=
>
feel free to continue or replace the work that I may have got pending.<br>
<br>
Some tasks that could be done:<br>
<br>
- Video API: save/restore mode. Use &quot;anonymous&quot; data structure th=
at only<br>
device driver itself understands. Having one common block that video<br>
subsystem understands and can choose proper video driver. Idea is to<br>
save mode and then execute something in different mode (Eg. test<br>
videomode) and then restore back to working one if it does not work.<br>
<br>
struct<br>
{<br>
 =A0 =A0 =A0 =A0// common part<br>
 =A0 =A0 =A0 =A0char *driver_name/id;<br>
<br>
 =A0 =A0 =A0 =A0// driver specific data<br>
 =A0 =A0 =A0 =A0char driver_specific[0];<br>
};<br>
<br>
- MM: improve allocation strategy to allocate from start or end of area.<br=
>
Add more memory areas to MM. Needed at least on x86 with Real Mode<br>
possibility (eg. PCBIOS in use). Need to have difference between lowmem<br>
(&lt; 1MiB) vs. highmem. GRUB normal code/data should go to highmem. BIOS<b=
r>
access data need to go to lowmem. OS kernel code probably should be<br>
loaded at begining on highmem.<br>
</blockquote><div>I will do this.=A0 I know you already had some work for m=
m underway that&#39;s why I wasn&#39;t doing it. Could you send what you al=
ready have even if it&#39;s far from complete? </div><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Colin: Please feel free to integrate graphical menu change without my<br>
approval. If you feel unsure, please ask in mailing list.<br>
<br>
Can&#39;t remember anything else for this occasion what important would hav=
e<br>
been under the work.</blockquote><div>Framebuffer/vbe split ;) <br></div><b=
lockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 20=
4, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<br>
I might read this mailing list occasionally, but don&#39;t be suppriced if =
I<br>
do not notice questions addressed to me.<br>
<br>
Thanks,<br>
Vesa J=E4=E4skel=E4inen<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--0015174be0780b40800468f366ca--


