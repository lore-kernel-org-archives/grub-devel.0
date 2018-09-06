Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxu1A-000322-3h
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 09:08:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxu17-00030e-Ha
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:08:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxu16-0000nk-Gh
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:08:13 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534]:42678)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fxu16-0000mW-9P
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:08:12 -0400
Received: by mail-ed1-x534.google.com with SMTP id l5so8833986edw.9
	for <grub-devel@gnu.org>; Thu, 06 Sep 2018 06:08:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=ciE8+sDb7YkIv54DFDjGj2Y9axSTkfKUpWyikNJlv5g=;
	b=PYmBWC1xhCXgp4cU0b9u8gH7LfCojrTNMGynJaArpQKNCJhhTQdw2yDtWd/nO74oux
	kbBTTdtkVUeMipbM48jU48Xz6FbK6f/paezfCi/sKs5vTT/myDhm/gYLK6Eup6Mip9FV
	XjdBRRPP5D0p5QloiwDDTKzKDTARmkuxtX9JpVMMAOT28yqvR2FG+N/gdsSXe8htJgi5
	1OVySEwp/KW/IyhnfPDDnVp1QU1LLdNVi1mr1lFy/aHGfJmyfwaPbg4xBu5AT3sx97m+
	+BdD8p2Zdw9aLoVO3xsIw812XmFG7j8wzmr44RZ4BjH7VMS4hbiFIMTBtnh9FytpioAi
	emow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=ciE8+sDb7YkIv54DFDjGj2Y9axSTkfKUpWyikNJlv5g=;
	b=rbViSCRhfAaktWDxWcO7b9INay1dWM82mOLQoTcjUMNVoCwz8nVMd8+tSu7/Jnc9O2
	1qc95tMonCYVNPsTz5ldHL4JfwZEVJX6TgyRSfGus7GLNn7NtoJ0wQlBFa+wLBVgn2o6
	f1YeSiZPdsl7vbdsNvmH29HEq35bg3enb6yjGBdyDFxRR0HijwR1ZFPa5PaMLn9t2HVj
	l8NqxYXuCylJ6LNgKdYz6lVO5wpIKnzKHn5S3h7WOXsm8lhyiCJKGhAYbuWuMWw4pcjV
	THFre2V8okv++Mn/Ys7CzQhWIpa34f2T0TDgJFXm/aE8OrNhWozYO6q4eFSIgvo83ljT
	Hk1g==
X-Gm-Message-State: APzg51D5axnbqcYAZtN4rR3yddAgLygSiIinG40gKtNflRzPJm0YNoZ2
	XKc1HIyzD+fPmlS/LRKzVPYqkvczirczPpaOwlsAOMt9
X-Google-Smtp-Source: ANB0VdYt4ToH/I4+7Q1+pJX5JVxFsC+ObDWRcPkuLowGtxmOzIMesVRWSpGK+gEsonI26kP1t+I976/KAhjC8cyqZHw=
X-Received: by 2002:aa7:c314:: with SMTP id
	l20-v6mr3263002edq.53.1536239290562; 
	Thu, 06 Sep 2018 06:08:10 -0700 (PDT)
MIME-Version: 1.0
References: <1492251954.3639.117.camel@users.sourceforge.net>
	<fc8e835b-b518-4d9c-711e-bc9a4a862722@gmail.com>
	<1492371090.2561.114.camel@users.sourceforge.net>
	<1492379105.2561.128.camel@users.sourceforge.net>
	<1521620881.7171.736.camel@users.sourceforge.net>
	<6015a3c54b12e48c50387beb335e4b5c06ed1df0.camel@users.sourceforge.net>
	<20180424102006.GB13459@router-fw-old.local.net-space.pl>
	<fc81b9617c1d19ca386b7d759dfbb789380c1596.camel@users.sourceforge.net>
	<20180906125819.GA29770@router-fw-old.i.net-space.pl>
In-Reply-To: <20180906125819.GA29770@router-fw-old.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 6 Sep 2018 15:07:57 +0200
Message-ID: <CAEaD8JNz2EOs9zxRW5Kt9s4czkS8TawL=xo9nbwG=3-EoPLM0g@mail.gmail.com>
Subject: Re: [PATCH v3] Makefile.am: Add `all_video` to `default_payload.elf`
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Paul Menzel <paulepanter@users.sourceforge.net>
Content-Type: multipart/alternative; boundary="000000000000343b2f057533953d"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::534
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
X-List-Received-Date: Thu, 06 Sep 2018 13:08:14 -0000

--000000000000343b2f057533953d
Content-Type: text/plain; charset="UTF-8"

Unfortunately this pulls in some problematic graphics drivers that
shouldn't be in default payload

On Thu, 6 Sep 2018, 14:59 Daniel Kiper, <dkiper@net-space.pl> wrote:

> On Thu, Aug 09, 2018 at 08:20:07AM +0200, Paul Menzel wrote:
> > Date: Sun, 16 Apr 2017 21:02:58 +0200
> >
> > The module `all_video` is used in `util/grub.d/00_header.in`, and
> > included for grub-pc by default.
> >
> > To make it easier to load such a GRUB configuration from disk with a
> > GRUB built as a coreboot payload, add this module also to
> > `default_payload.elf` by default. That avoids a missing module error by
> > GRUB, forcing the user to hit enter during the start process.
> >
> >     error: file `/boot/grub/i386-coreboot/all_video.mod' not found.
> >
>
> Lack of of SOB... :-((( Otherwise LGTM. If I get your SOB in a reply
> to this email or something like that then I will get this patch...
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000343b2f057533953d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Unfortunately this pulls in some problematic graphics drivers that shouldn&=
#39;t be in default payload<br><br><div class=3D"gmail_quote"><div dir=3D"l=
tr">On Thu, 6 Sep 2018, 14:59 Daniel Kiper, &lt;<a href=3D"mailto:dkiper@ne=
t-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">On Thu, Aug 09, 2018 at 08:20:07AM +0200, Paul Menzel wrote:<=
br>
&gt; Date: Sun, 16 Apr 2017 21:02:58 +0200<br>
&gt;<br>
&gt; The module `all_video` is used in `util/grub.d/<a href=3D"http://00_he=
ader.in" rel=3D"noreferrer" target=3D"_blank">00_header.in</a>`, and<br>
&gt; included for grub-pc by default.<br>
&gt;<br>
&gt; To make it easier to load such a GRUB configuration from disk with a<b=
r>
&gt; GRUB built as a coreboot payload, add this module also to<br>
&gt; `default_payload.elf` by default. That avoids a missing module error b=
y<br>
&gt; GRUB, forcing the user to hit enter during the start process.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0error: file `/boot/grub/i386-coreboot/all_video.mod=
&#39; not found.<br>
&gt;<br>
<br>
Lack of of SOB... :-((( Otherwise LGTM. If I get your SOB in a reply<br>
to this email or something like that then I will get this patch...<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000343b2f057533953d--

