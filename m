Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YwunG-0003nN-A0
	for mharc-grub-devel@gnu.org; Mon, 25 May 2015 11:59:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50751)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1YwunC-0003mo-Pv
	for grub-devel@gnu.org; Mon, 25 May 2015 11:59:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1YwunB-00049X-Ki
	for grub-devel@gnu.org; Mon, 25 May 2015 11:59:54 -0400
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:35564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1YwunB-00049K-EZ
	for grub-devel@gnu.org; Mon, 25 May 2015 11:59:53 -0400
Received: by oihd6 with SMTP id d6so60093515oih.2
	for <grub-devel@gnu.org>; Mon, 25 May 2015 08:59:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Qznls6ozgjVSf9voeSfg9q0aKZT4aAuoZiL9y50Wihw=;
	b=IYwZMJEMK14RdO1L/TExOHKYGBUtfhwrza9vizU55tVPCS7GD311D/H60B/+McdMEZ
	W9GE8I0KikEAM6BO5D1r/7pBwqJk+gkkQYv52Vz0ot2noOicHjAio6gQwH8RF4o7MoRb
	XKGE+MOwL7+sDWqEdKbkcvEadjLEbsFgRjAxo954wOE+APyQFxWQqunCXgMZhE1JSc/o
	DYvnqnft4t9QDZCfEXplBE3v011qVZ/8Ci39fQnXzBKj3a35gx5WFDsdHpBXoCBRIfx5
	fg8FyJbTzOKVrY6Ecn59zHNwQG40wiWLkuUt4lCxhTRp04PrLzhcZVisdBS2gFhWF8C6
	GyNg==
MIME-Version: 1.0
X-Received: by 10.202.225.65 with SMTP id y62mr16909763oig.78.1432569592217;
	Mon, 25 May 2015 08:59:52 -0700 (PDT)
Received: by 10.202.75.210 with HTTP; Mon, 25 May 2015 08:59:52 -0700 (PDT)
In-Reply-To: <1432541604.4719.23.camel@users.sourceforge.net>
References: <1432541604.4719.23.camel@users.sourceforge.net>
Date: Mon, 25 May 2015 10:59:52 -0500
Message-ID: <CAO_2OxXdB8Ns7a70rq+8UQ67s4rvg7Ai4WWBn5Syjh87YcNNUA@mail.gmail.com>
Subject: Re: [PATCH] Correct spelling of *scheduled*
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113d4694a908bd0516ea19a4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22e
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
X-List-Received-Date: Mon, 25 May 2015 15:59:56 -0000

--001a113d4694a908bd0516ea19a4
Content-Type: text/plain; charset=UTF-8

In the same line of the comment, "miscellaneous" is also spelled
incorrectly.

On Mon, May 25, 2015 at 3:13 AM, Paul Menzel <
paulepanter@users.sourceforge.net> wrote:

> Date: Sun, 24 May 2015 23:27:46 +0200
>
> Run the command below
>
>         $ git grep -l schedulded | xargs sed -i 's/schedulded/scheduled/g'
>
> and revert the change in `ChangeLog-2015`.
> ---
>  gentpl.py             | 2 +-
>  grub-core/disk/ahci.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/gentpl.py b/gentpl.py
> index f177883..b0ef79f 100644
> --- a/gentpl.py
> +++ b/gentpl.py
> @@ -82,7 +82,7 @@ GROUPS["softdiv"] = GROUPS["arm"] + ["ia64_efi"]
>  GROUPS["no_softdiv"]   = GRUB_PLATFORMS[:]
>  for i in GROUPS["softdiv"]: GROUPS["no_softdiv"].remove(i)
>
> -# Miscelaneous groups schedulded to disappear in future
> +# Miscelaneous groups scheduled to disappear in future
>  GROUPS["i386_coreboot_multiboot_qemu"] = ["i386_coreboot",
> "i386_multiboot", "i386_qemu"]
>  GROUPS["nopc"] = GRUB_PLATFORMS[:]; GROUPS["nopc"].remove("i386_pc")
>
> diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
> index 7f75724..4e8619c 100644
> --- a/grub-core/disk/ahci.c
> +++ b/grub-core/disk/ahci.c
> @@ -1002,7 +1002,7 @@ grub_ahci_readwrite_real (struct grub_ahci_device
> *dev,
>    if (parms->write)
>      grub_memcpy ((char *) grub_dma_get_virt (bufc), parms->buffer,
> parms->size);
>
> -  grub_dprintf ("ahci", "AHCI command schedulded\n");
> +  grub_dprintf ("ahci", "AHCI command scheduled\n");
>    grub_dprintf ("ahci", "AHCI tfd = %x\n",
>                 dev->hba->ports[dev->port].task_file_data);
>    grub_dprintf ("ahci", "AHCI inten = %x\n",
> --
> 2.1.4
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a113d4694a908bd0516ea19a4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">In the same line of the comment, &quot;miscellaneous&quot;=
 is also spelled incorrectly.</div><div class=3D"gmail_extra"><br><div clas=
s=3D"gmail_quote">On Mon, May 25, 2015 at 3:13 AM, Paul Menzel <span dir=3D=
"ltr">&lt;<a href=3D"mailto:paulepanter@users.sourceforge.net" target=3D"_b=
lank">paulepanter@users.sourceforge.net</a>&gt;</span> wrote:<br><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">Date: Sun, 24 May 2015 23:27:46 +0200<br>
<br>
Run the command below<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $ git grep -l schedulded | xargs sed -i &#39;s/=
schedulded/scheduled/g&#39;<br>
<br>
and revert the change in `ChangeLog-2015`.<br>
---<br>
=C2=A0gentpl.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 2 +-<br>
=C2=A0grub-core/disk/ahci.c | 2 +-<br>
=C2=A02 files changed, 2 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/gentpl.py b/gentpl.py<br>
index f177883..b0ef79f 100644<br>
--- a/gentpl.py<br>
+++ b/gentpl.py<br>
@@ -82,7 +82,7 @@ GROUPS[&quot;softdiv&quot;] =3D GROUPS[&quot;arm&quot;] +=
 [&quot;ia64_efi&quot;]<br>
=C2=A0GROUPS[&quot;no_softdiv&quot;]=C2=A0 =C2=A0=3D GRUB_PLATFORMS[:]<br>
=C2=A0for i in GROUPS[&quot;softdiv&quot;]: GROUPS[&quot;no_softdiv&quot;].=
remove(i)<br>
<br>
-# Miscelaneous groups schedulded to disappear in future<br>
+# Miscelaneous groups scheduled to disappear in future<br>
=C2=A0GROUPS[&quot;i386_coreboot_multiboot_qemu&quot;] =3D [&quot;i386_core=
boot&quot;, &quot;i386_multiboot&quot;, &quot;i386_qemu&quot;]<br>
=C2=A0GROUPS[&quot;nopc&quot;] =3D GRUB_PLATFORMS[:]; GROUPS[&quot;nopc&quo=
t;].remove(&quot;i386_pc&quot;)<br>
<br>
diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c<br>
index 7f75724..4e8619c 100644<br>
--- a/grub-core/disk/ahci.c<br>
+++ b/grub-core/disk/ahci.c<br>
@@ -1002,7 +1002,7 @@ grub_ahci_readwrite_real (struct grub_ahci_device *de=
v,<br>
=C2=A0 =C2=A0if (parms-&gt;write)<br>
=C2=A0 =C2=A0 =C2=A0grub_memcpy ((char *) grub_dma_get_virt (bufc), parms-&=
gt;buffer, parms-&gt;size);<br>
<br>
-=C2=A0 grub_dprintf (&quot;ahci&quot;, &quot;AHCI command schedulded\n&quo=
t;);<br>
+=C2=A0 grub_dprintf (&quot;ahci&quot;, &quot;AHCI command scheduled\n&quot=
;);<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ahci&quot;, &quot;AHCI tfd =3D %x\n&quot;,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;hba-&gt;por=
ts[dev-&gt;port].task_file_data);<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ahci&quot;, &quot;AHCI inten =3D %x\n&quot=
;,<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
2.1.4<br>
</font></span><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--001a113d4694a908bd0516ea19a4--

