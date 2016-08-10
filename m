Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXURy-0007YB-Um
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 10:25:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55325)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXURw-0007Uh-3D
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:25:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXURt-0006Il-M3
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:25:38 -0400
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:38161)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXURt-0006IA-75
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:25:37 -0400
Received: by mail-wm0-x22a.google.com with SMTP id o80so107656541wme.1
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 07:25:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=4XLpa+WWJQ/8jPLzQkZ+n3AU1k+J5lhSISUFa9s2QEY=;
	b=TmUBNlKNyqTd/MRCaMPQnb8AS7bETvuqvgf3UnLri3H6Lwa9nBJoLtgtc9WkpuIvN3
	Y1JeeBORFW75rQXpODZ/PhV3a0RlYaGE/QVAuN/FRNHlNMh8ZSmdR01OYOmUKD77G5zW
	W7JNXXLyeJw2gQMApmBIJ6nJD0hHTvtNRuCTOiI2EiETlyIzIymHgeyrWYbBungV4f46
	uREGYmYwNMJAOidmo9ll+KXs9CLuaKdhh5/MKgw2DR3v4qmLylYzxccC4Wvvvk+2ZGAd
	cT2f6crG+2GH/4CV/Mq/DyMYjiMcZGox81FJuHj3ojf0JJKFh0Uz0XHUf2X5Bph4Sk48
	Js6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=4XLpa+WWJQ/8jPLzQkZ+n3AU1k+J5lhSISUFa9s2QEY=;
	b=BZimA23xl0/mfF74Cw2e8GthvKb1uqUBR4RfRq6OBHThYeYkzh40+iYMLJbiyLidhz
	NZJzA5SBbbIYBqzF6sy5F2mpQ2GA41/vp/vB4PLfeO9vKOFSkWC547Wh5UsgVuIVXOK7
	uIVpyqV0TtU8cO+KK2AZyoKYE/jSqz0wCOmL3c3WOPm9RKF/volYCJV8I/B5lmL4s6RE
	l32CQkYmOlt32fkBIRSgJPXxqcIj6NbtK2PqXE2mypHuL0i8/M8GweN7eTlwz0QxBrNQ
	D+9ytctDc2iMGEDG22WYN4k04Foy8XWAds4e+z5OGURAth7GGSnc4zhk2RigiranorQL
	TIbA==
X-Gm-Message-State: AEkooutW53LhPkUjewyUbk8GrU9Z06rG1W0F3DXoZbmfTFRbGHoibkDhWN7J7jsU79k/0pYvdncsI8w6pVgdBA==
X-Received: by 10.28.95.67 with SMTP id t64mr3345262wmb.99.1470839135889; Wed,
	10 Aug 2016 07:25:35 -0700 (PDT)
MIME-Version: 1.0
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
In-Reply-To: <CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 14:25:25 +0000
Message-ID: <CAEaD8JOQHJoh7juzLGAL3CjB55Qd4j6Cyf-M3gj7n77tzdy8Mw@mail.gmail.com>
Subject: Re: A black window pop out after I select a boot entry in grub2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1148ebcc3777a20539b86cce
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Aug 2016 14:25:41 -0000

--001a1148ebcc3777a20539b86cce
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

If no command outputs anything, terminal does not appear, so check that no
output guess to terminal.

Le mer. 10 ao=C3=BBt 2016 16:23, Andrei Borzenkov <arvidjaar@gmail.com> a =
=C3=A9crit :

> On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang <henry.fang@oracle.com>
> wrote:
> > Hi everyone,
> >
> > When I boot a system, system takes me to the grub screen to select a bo=
ot
> > entry. After I choose a boot entry, a black window pops out within the
> > colorful grub screen. In that window, it prints out the "Loading" boot
> > archive message and the progress. That black window gives the bad visua=
l
> > part of booting a system. I was wondering how can I disable this black
> > window pop out. Does anyone know how to do it or can provide any help?
>
> This is terminal window (same you get when entering CLI) where
> messages from commands are displayed (do not forget that menu entry is
> simply list of commands, so you *are* entering CLI in a sense). There
> is no way to disable it. Several years ago openSUSE tried to make it
> transparent, effectively hiding it; patch was dropped although I'm
> still not sure if this was some fundamental grub problem or simply
> unfortunate theme design.
>
> If you are interested you could try it if it works for you.
>
> While completely removing it may be technically possible (do not open
> terminal window and add dummy output that does nothing) I'm not sure
> it is good idea. You want to see errors if booting fails. Actually you
> want to see where you are stuck as well - so I'd rather add more
> output (like marking end of initrd loading).
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1148ebcc3777a20539b86cce
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">If no command outputs anything, terminal does not appear, so=
 check that no output guess to terminal.</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 10 ao=C3=BBt 2016 1=
6:23, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar=
@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang &lt;<a href=3D"mailto:he=
nry.fang@oracle.com" target=3D"_blank">henry.fang@oracle.com</a>&gt; wrote:=
<br>
&gt; Hi everyone,<br>
&gt;<br>
&gt; When I boot a system, system takes me to the grub screen to select a b=
oot<br>
&gt; entry. After I choose a boot entry, a black window pops out within the=
<br>
&gt; colorful grub screen. In that window, it prints out the &quot;Loading&=
quot; boot<br>
&gt; archive message and the progress. That black window gives the bad visu=
al<br>
&gt; part of booting a system. I was wondering how can I disable this black=
<br>
&gt; window pop out. Does anyone know how to do it or can provide any help?=
<br>
<br>
This is terminal window (same you get when entering CLI) where<br>
messages from commands are displayed (do not forget that menu entry is<br>
simply list of commands, so you *are* entering CLI in a sense). There<br>
is no way to disable it. Several years ago openSUSE tried to make it<br>
transparent, effectively hiding it; patch was dropped although I&#39;m<br>
still not sure if this was some fundamental grub problem or simply<br>
unfortunate theme design.<br>
<br>
If you are interested you could try it if it works for you.<br>
<br>
While completely removing it may be technically possible (do not open<br>
terminal window and add dummy output that does nothing) I&#39;m not sure<br=
>
it is good idea. You want to see errors if booting fails. Actually you<br>
want to see where you are stuck as well - so I&#39;d rather add more<br>
output (like marking end of initrd loading).<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1148ebcc3777a20539b86cce--

