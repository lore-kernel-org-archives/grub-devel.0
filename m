Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyVLC-00011v-VL
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 14:14:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyVLB-00011K-9m
	for grub-devel@gnu.org; Mon, 27 Apr 2009 14:14:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyVL6-000107-NI
	for grub-devel@gnu.org; Mon, 27 Apr 2009 14:14:04 -0400
Received: from [199.232.76.173] (port=40072 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyVL6-0000zw-FT
	for grub-devel@gnu.org; Mon, 27 Apr 2009 14:14:00 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:42197)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LyVL6-0000vF-0P
	for grub-devel@gnu.org; Mon, 27 Apr 2009 14:14:00 -0400
Received: by ewy6 with SMTP id 6so81560ewy.42
	for <grub-devel@gnu.org>; Mon, 27 Apr 2009 11:13:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=oxYw0qrA6tKXCYPFwSy9wAX6S50W3nPRUAa82Dsrurw=;
	b=f65IRG0EG4va+wYaFodbbRRKPJvVqkGtNNATTCMKP/H9ZEAqVy1EvB/46onHvKXcrD
	ni9bjAoTFOFYa2+uZuZQqqyn0fl4ZM9fkMOz29b0Usb3vbNgqw9NIs3gyJ+8xD79D4aU
	VDP/bdGs305nUbz7hDYu/bxwab2fLSFjPesd0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=PvnL+yN4UrGX2WcB9nkdtup2GtZ1q6ISg6xudDAYbbAEno6/hg5hg0VzLj0RIxrjGq
	HCwQIk3QvTeCGZYTbFO9q1SvAKhkqJMmE8qNao5sFuG7PveKpN3evZvHJtKLF8VOfeJa
	0LYX1mGO5tfkHfDfdLEE2MCvdGlYfOlqbIzvE=
MIME-Version: 1.0
Received: by 10.210.56.9 with SMTP id e9mr549509eba.39.1240856039216; Mon, 27 
	Apr 2009 11:13:59 -0700 (PDT)
In-Reply-To: <ca0f59980904262333i615b332du8bdb915fdb541897@mail.gmail.com>
References: <ca0f59980904201411s199f15d9x2de2d9f4436e9ff2@mail.gmail.com>
	<ca0f59980904262333i615b332du8bdb915fdb541897@mail.gmail.com>
Date: Mon, 27 Apr 2009 20:13:59 +0200
Message-ID: <d7ead6de0904271113i68b4cfabl33479107fa0068f7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bef266f590804688d4f0c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use symbol database to maintain module dependence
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
X-List-Received-Date: Mon, 27 Apr 2009 18:14:05 -0000

--0015174bef266f590804688d4f0c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

symdb code seems to duplicate your list code. Perhaps you could reuse the
file from kernel thus making maintaining easier
I liked the file modsym.lst: it gives clear view of symbols.
This patch brek grub-install because moddep.lst isn't copied correctly
Also check that
Also in some places I saw
+  while (n)
+    {
+      modified += remove_string (&u->cur_mods, (char *) n->name);
Here perhaps modified = remove_string (..) || modified; is more appropriate
+      n = n->next;
+    }

+  remove MODULES          remove modules from the symbol databsae\n\
Typo

On Mon, Apr 27, 2009 at 8:33 AM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> ping ?
>
> On Tue, Apr 21, 2009 at 5:11 AM, Bean <bean123ch@gmail.com> wrote:
> > Hi,
> >
> > This patch add a new tool grub-symdb to manage symbol database and
> > update module dependence as required. The build process is greatly
> > simplified, moddep.lst, def-*.lst, und-*.lst are not generated
> > anymore. grub-symdb will read the module files and update modsym.lst
> > and moddep.lst automatically.
> >
> > --
> > Bean
> >
>
>
>
> --
> Bean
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

--0015174bef266f590804688d4f0c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

symdb code seems to duplicate your list code. Perhaps you could reuse the f=
ile from kernel thus making maintaining easier<br>I liked the file modsym.l=
st: it gives clear view of symbols.<br>This patch brek grub-install because=
 moddep.lst isn&#39;t copied correctly<br>
Also check that <br>Also in some places I saw <br>+=A0 while (n)<br>+=A0=A0=
=A0 {<br>+=A0=A0=A0=A0=A0 modified +=3D remove_string (&amp;u-&gt;cur_mods,=
 (char *) n-&gt;name);<br>Here perhaps modified =3D remove_string (..) || m=
odified; is more appropriate<br>
+=A0=A0=A0=A0=A0 n =3D n-&gt;next;<br>+=A0=A0=A0 }<br><br>+=A0 remove MODUL=
ES=A0=A0=A0=A0=A0=A0=A0=A0=A0 remove modules from the symbol databsae\n\<br=
>Typo<br><br><div class=3D"gmail_quote">On Mon, Apr 27, 2009 at 8:33 AM, Be=
an <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com" target=3D"_=
blank">bean123ch@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hi,<br>
<br>
ping ?<br>
<div><div></div><div><br>
On Tue, Apr 21, 2009 at 5:11 AM, Bean &lt;<a href=3D"mailto:bean123ch@gmail=
.com" target=3D"_blank">bean123ch@gmail.com</a>&gt; wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; This patch add a new tool grub-symdb to manage symbol database and<br>
&gt; update module dependence as required. The build process is greatly<br>
&gt; simplified, moddep.lst, def-*.lst, und-*.lst are not generated<br>
&gt; anymore. grub-symdb will read the module files and update modsym.lst<b=
r>
&gt; and moddep.lst automatically.<br>
&gt;<br>
&gt; --<br>
&gt; Bean<br>
&gt;<br>
<br>
<br>
<br>
</div></div><font color=3D"#888888">--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174bef266f590804688d4f0c--


