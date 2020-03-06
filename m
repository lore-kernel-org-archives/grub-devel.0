Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jADAv-0003eg-DH
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 08:38:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39154)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jADAs-0003cS-TU
 for grub-devel@gnu.org; Fri, 06 Mar 2020 08:38:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jADAr-0004AQ-H5
 for grub-devel@gnu.org; Fri, 06 Mar 2020 08:37:58 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:41017)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jADAr-00040V-99
 for grub-devel@gnu.org; Fri, 06 Mar 2020 08:37:57 -0500
Received: by mail-ed1-x543.google.com with SMTP id m25so2529907edq.8
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 05:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=AJUCtuHsD+4qxqqMv5mv/B3cCcY15gqhZTK46hWrJDc=;
 b=TyGUG/2fh0A+KR9+oE2Diok9WnkUZx+J6Z52Q9dBgWDuqBDYsAvnStH22ohxSZflpo
 FEd91QvFj8X9NUaXiGOb+9sJ2uhI5XrBL5YYqtqqYCxRLOFBekUBoJ8al4MZYRYhhWGw
 UGQ5WZMuY0QhrySFjapZABmvBwzkeZ/yhTADdbQroyMWpyinGXb/wNhTSwNZE7Mikv17
 q62rVsPmOPg4ydug8hhWMD64Tt4aIi1efViGlp8POzOttFiLkZXQATK/CvcZdyZJdZa/
 QQ4prl17T9EQYhYoaJjbK6akh90PxsaNxXF5s64dKZIaqMR6IyqQNwMwgNFez5ebdObg
 nQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=AJUCtuHsD+4qxqqMv5mv/B3cCcY15gqhZTK46hWrJDc=;
 b=ErTZY5zYqJCZNfovVtx6HK1IOk92CGf/VvLMnobLZGoIPFqHSq2uSrFJhZSdi9DGv0
 aUupJncIHfvj6i4+//+qMuPZiWrWolpWnskjcvVY4VOMDSW2LyjaaKBP00y9i9iCC+3k
 /waNJg9OkbvcLEnq/QMezl/ERAm7flWHJrNr0KyHhMqwsh96QJs8RuYLHhW4REF52/le
 dhOurylveElrUHyooAqu1Zv+3o2TpF06CI7sG26DE7Z3SL5gdBfKNAqw6p/YKpqrCfPT
 Qf5CDUSskT3k/BdBhoF76zgQiymkWx7AAJP+/byHmAs2gTBGNGm8Yg+UAn9KUy+nx/h+
 HsKQ==
X-Gm-Message-State: ANhLgQ0H/UddW+tMA+MqTK7kZ72GV04gUhjSnTlzBr8EwkXmlyg6DXlM
 oz9HlpEQTx7dtAtc1uVhyknMNlEhHSmddeHAnAw=
X-Google-Smtp-Source: ADFU+vtivscS6HPxDmUby/FxdViIdoV1WO9Ox94PtpG4j4/moqWlI43iof5I0KQKN1h12S9gR2FM+7oByVZL2DGA5Mg=
X-Received: by 2002:a17:906:a59:: with SMTP id
 x25mr2288197ejf.50.1583501875390; 
 Fri, 06 Mar 2020 05:37:55 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
In-Reply-To: <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Mar 2020 14:37:43 +0100
Message-ID: <CAEaD8JN_gsJSEv=U0GxeBcVjZ8FY4Vt1pTkpgaERsS-28KVjRw@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000c8ad3905a02fc2cf"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Mar 2020 13:38:00 -0000

--000000000000c8ad3905a02fc2cf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 6 mars 2020 =C3=A0 13:43, Daniel Kiper <dkiper@net-space.pl> a =C3=
=A9crit :

> Re-adding grub-devel@gnu.org...
>
> On Fri, Mar 06, 2020 at 12:44:05PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > Le ven. 6 mars 2020 =C3=A0 12:42, Daniel Kiper <dkiper@net-space.pl> a =
=C3=A9crit
> :
> >
> > > On Thu, Mar 05, 2020 at 03:22:31PM +0100, Vladimir 'phcoder' Serbinen=
ko
> > > wrote:
> > > > Please evaluate size increase for this. In the past passing file an=
d
> line
> > > > number to grub_dprintf was a huge source of increased Kern and core
> size
> > >
> > > I think it does not matter much if we stop pretending that we support
> > > small MBR gaps right now [1]. Does it?
> > >
> > There are still a lot of installations that used older tools and never
> > reformatted. We still care about them
>
> If we go that way then we have to care about them by the end of the
> universe. And this means more and more issues like [1]. If somebody
> wants to use new GRUB then he/she have to reinstall the machine or
> something like that. IMO we should not care about users who do not want
> upgrade their machines or whatnot. Or at least their choices cannot
> impact GRUB development too much. And I think that this MBR constraint
> is hindering the project too much at this point. So, as above...
>
> Sorry for being blunt...
>
It does not. Core doesn't need to have everything and the kitchen sink.
It's small by design.

>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html
>

--000000000000c8ad3905a02fc2cf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 6 mars 2020 =C3=A0 13:43, Daniel Kiper &lt;<a =
href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Re-adding grub-devel@gnu.o=
rg...<br>
<br>
On Fri, Mar 06, 2020 at 12:44:05PM +0100, Vladimir &#39;phcoder&#39; Serbin=
enko wrote:<br>
&gt; Le ven. 6 mars 2020 =C3=A0 12:42, Daniel Kiper &lt;<a href=3D"mailto:d=
kiper@net-space.pl" target=3D"_blank" rel=3D"noreferrer">dkiper@net-space.p=
l</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; &gt; On Thu, Mar 05, 2020 at 03:22:31PM +0100, Vladimir &#39;phcoder&#=
39; Serbinenko<br>
&gt; &gt; wrote:<br>
&gt; &gt; &gt; Please evaluate size increase for this. In the past passing =
file and line<br>
&gt; &gt; &gt; number to grub_dprintf was a huge source of increased Kern a=
nd core size<br>
&gt; &gt;<br>
&gt; &gt; I think it does not matter much if we stop pretending that we sup=
port<br>
&gt; &gt; small MBR gaps right now [1]. Does it?<br>
&gt; &gt;<br>
&gt; There are still a lot of installations that used older tools and never=
<br>
&gt; reformatted. We still care about them<br>
<br>
If we go that way then we have to care about them by the end of the<br>
universe. And this means more and more issues like [1]. If somebody<br>
wants to use new GRUB then he/she have to reinstall the machine or<br>
something like that. IMO we should not care about users who do not want<br>
upgrade their machines or whatnot. Or at least their choices cannot<br>
impact GRUB development too much. And I think that this MBR constraint<br>
is hindering the project too much at this point. So, as above...<br>
<br>
Sorry for being blunt...<br></blockquote></div></div><div dir=3D"auto">It d=
oes not. Core doesn&#39;t need to have everything and the kitchen sink. It&=
#39;s small by design.</div><div dir=3D"auto"><div class=3D"gmail_quote"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">
<br>
Daniel<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2019-11/msg000=
25.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/archive/html/grub-devel/2019-11/msg00025.html</a><br>
</blockquote></div></div></div>

--000000000000c8ad3905a02fc2cf--

