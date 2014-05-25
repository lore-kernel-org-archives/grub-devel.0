Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WoUQ2-0000G4-3F
	for mharc-grub-devel@gnu.org; Sun, 25 May 2014 05:08:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43472)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WoUQ0-0000Fy-59
	for grub-devel@gnu.org; Sun, 25 May 2014 05:08:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WoUPt-0002JY-Uo
	for grub-devel@gnu.org; Sun, 25 May 2014 05:08:36 -0400
Received: from mail-ob0-x22f.google.com ([2607:f8b0:4003:c01::22f]:54114)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WoUPt-0002JP-NK
	for grub-devel@gnu.org; Sun, 25 May 2014 05:08:29 -0400
Received: by mail-ob0-f175.google.com with SMTP id wo20so6977859obc.34
	for <grub-devel@gnu.org>; Sun, 25 May 2014 02:08:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=hpDpwB5K9cHrCCV4yvCIYRbUUNLiGCsx448xbYGaafo=;
	b=UysEjuD8nA8kUzhrcXiZ8SVgQY9+VmX0g7N5k4M6mONZwZgvYfQXZ85dEgqG32Nj9L
	nu9nk7GB5nchUG6eUKNj+380AaitjvrjX+oQAM9crWlvCWFIXnqbNUBdGmxZ9spboWQV
	Rg4uDA68T0l0OhQvGOLH2LknMi/qtVZiuaphA9VKuuwUez/tg+c49CIt9GRRiRd+XzjP
	YmRgRmBrKwNaY8cxjKGSoaCYO/fT+L3g9QQBSDOrxkhsip5D6sqrtPXAQv5IEGVvtPhn
	Ha7C8ZNCsDUSDIG4wopQG4nKZngEmOeSfKcEOjxO1TXKgSEeSZM+PWMpFz4ru2NRG5Ou
	5pDw==
MIME-Version: 1.0
X-Received: by 10.182.241.9 with SMTP id we9mr1069467obc.81.1401008908639;
	Sun, 25 May 2014 02:08:28 -0700 (PDT)
Received: by 10.76.183.105 with HTTP; Sun, 25 May 2014 02:08:28 -0700 (PDT)
Received: by 10.76.183.105 with HTTP; Sun, 25 May 2014 02:08:28 -0700 (PDT)
In-Reply-To: <537DA7CC.8000507@gmail.com>
References: <20140519013715.1e36d215@crass-Ideapad-Z570>
	<537DA7CC.8000507@gmail.com>
Date: Sun, 25 May 2014 11:08:28 +0200
Message-ID: <CAAZ5spCo3taRXz7ry_aKz9YQdE+2pP+0PtaqmbwEEkUAkmCwEg@mail.gmail.com>
Subject: Re: [PATCH] Allow user-defined functions to override builtins.
From: Michel Hermier <michel.hermier@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c314f653a23104fa35ce54
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22f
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
X-List-Received-Date: Sun, 25 May 2014 09:08:37 -0000

--001a11c314f653a23104fa35ce54
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 22 mai 2014 09:32, "Vladimir '=CF=86-coder/phcoder' Serbinenko" <
phcoder@gmail.com> a =C3=A9crit :
>
> On 19.05.2014 08:37, Glenn Washburn wrote:
> > Currently, builtin commands take precedence over user-defined
> > functions.  This patch reverses that precedence, so that users can
> > "override" builtin commands.  Builtin commands may be accessed by
> > issuing the command prefixed by an '@' character.
> >
> Overriding builtins sounds like a bad idea. For once it creates a
> language which is heavily dependent on context. This gets hairy and
> messy very fast.
This probably true, but it add 2 great values for me.
One can add tracing/debugging for cheap even on generated/3 party scripts,
as afaik grub don't offer a tracing mode, this can be even more hairy.
One can emulate some extra funtionnality on older version to some point,
without the need to make custom wrappers, and requiring to hack 3rd party
scripts.
So it's true one can mess, and make the things dependant of context, and
maybe not all builtin should be overwritable, but when one feel the need to
override a builtin, he usually have good reason to do it, even if it can be
done in other ways.
> > My motivation for this change is to hook insmod in loaded configfiles
> > which set $prefix to a different location than desired.  If there are
> > any changes needed to help get this functionality included, please let
> > me know.
> >
> Could you detail your usercase more? $prefix is the location where
> modules are, why not just set it to right location?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c314f653a23104fa35ce54
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le 22 mai 2014 09:32, &quot;Vladimir &#39;=CF=86-coder/phcoder&#39; Serbine=
nko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
; a =C3=A9crit :<br>
&gt;<br>
&gt; On 19.05.2014 08:37, Glenn Washburn wrote:<br>
&gt; &gt; Currently, builtin commands take precedence over user-defined<br>
&gt; &gt; functions. =C2=A0This patch reverses that precedence, so that use=
rs can<br>
&gt; &gt; &quot;override&quot; builtin commands. =C2=A0Builtin commands may=
 be accessed by<br>
&gt; &gt; issuing the command prefixed by an &#39;@&#39; character.<br>
&gt; &gt;<br>
&gt; Overriding builtins sounds like a bad idea. For once it creates a<br>
&gt; language which is heavily dependent on context. This gets hairy and<br=
>
&gt; messy very fast.<br>
This probably true, but it add 2 great values for me.<br>
One can add tracing/debugging for cheap even on generated/3 party scripts, =
as afaik grub don&#39;t offer a tracing mode, this can be even more hairy.<=
br>
One can emulate some extra funtionnality on older version to some point, wi=
thout the need to make custom wrappers, and requiring to hack 3rd party scr=
ipts.<br>
So it&#39;s true one can mess, and make the things dependant of context, an=
d maybe not all builtin should be overwritable, but when one feel the need =
to override a builtin, he usually have good reason to do it, even if it can=
 be done in other ways.<br>

&gt; &gt; My motivation for this change is to hook insmod in loaded configf=
iles<br>
&gt; &gt; which set $prefix to a different location than desired. =C2=A0If =
there are<br>
&gt; &gt; any changes needed to help get this functionality included, pleas=
e let<br>
&gt; &gt; me know.<br>
&gt; &gt;<br>
&gt; Could you detail your usercase more? $prefix is the location where<br>
&gt; modules are, why not just set it to right location?<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--001a11c314f653a23104fa35ce54--

