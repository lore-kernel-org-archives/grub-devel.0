Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIV8u-0000ny-02
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 18:04:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIV8s-0000nB-2I
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:04:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIV8n-0000jv-Di
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:04:01 -0400
Received: from [199.232.76.173] (port=40172 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIV8m-0000jr-Rv
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:03:57 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:57394)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MIV8m-000633-6X
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:03:56 -0400
Received: by fxm24 with SMTP id 24so3628903fxm.42
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 15:03:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9RbzTQBAgMd/NH5yTWNgF0vyXUARbh40Cf9Cv/9BYrk=;
	b=ZJvaNbVZAzrvIbhI7a0aOt+EHt4+2ZkY4KASksbZM99smZv+cqimj2si2zbCGBrHsQ
	9nz95amPzZk4JOJ+TTBJE5ThOLS6/vqP+4YVzORbRqjcELGeWsUEwQ7UTNHYKmxH0H4s
	QRgNpAMhnj3mqZvKuBHrkwF7lCfI580UE1eTg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=TYHIcZ0TuTrWeiQdCspXrGkIVDxR/I6NHor8FihEgCUI1CRV+WW030wzz7XtIbqvDb
	LtKBmWz+hfoGp/8182uCRitwKMP7M9iKu1bkw21D91q71mlNVpAMQKUKqWJNt6P6rZO/
	9QrmkxM9N9i0sJ8afVyjMejbqE2zoLPAh2lzg=
MIME-Version: 1.0
Received: by 10.204.57.18 with SMTP id a18mr5482401bkh.19.1245621834676; Sun, 
	21 Jun 2009 15:03:54 -0700 (PDT)
In-Reply-To: <20090621212855.GA31110@pina.cat>
References: <d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
	<20090621212855.GA31110@pina.cat>
Date: Mon, 22 Jun 2009 00:03:54 +0200
Message-ID: <d7ead6de0906211503s5902d0c0o26dac422cab6d31e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5c272faf8f8046ce2eedc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Sun, 21 Jun 2009 22:04:02 -0000

--001636c5c272faf8f8046ce2eedc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, Jun 21, 2009 at 11:28 PM, Carles Pina i Estany <carles@pina.cat>wrote:

>
> Hi,
>
> On Jun/21/2009, Robert Millan wrote:
>
> > Sounds like an interesting option.  It's a pity you already spent the
> effort
> > on implementing gettext in grub side, though :-(
>
> Yes it's pity, but I will not force to use what I implemented if now we
> think something better. So we can discuss that I will not get upset for
> it.
>
Actually I think it would be a good move to provide translations of e.g.
error strings, output and help texts even if I personally will never use
this feature. In other words I would translate the same parts as are
translated in a typical linux counterparts. But I would like to discuss
other possibilities as well.

>
> --
> Carles Pina i Estany
>        http://pinux.info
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5c272faf8f8046ce2eedc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, Jun 21, 2009 at 11:28 PM, Carles=
 Pina i Estany <span dir=3D"ltr">&lt;carles@pina.cat&gt;</span> wrote:<br><=
blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 2=
04, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Hi,<br>
<div class=3D"im"><br>
On Jun/21/2009, Robert Millan wrote:<br>
<br>
</div><div class=3D"im">&gt; Sounds like an interesting option. =A0It&#39;s=
 a pity you already spent the effort<br>
&gt; on implementing gettext in grub side, though :-(<br>
<br>
</div>Yes it&#39;s pity, but I will not force to use what I implemented if =
now we<br>
think something better. So we can discuss that I will not get upset for<br>
it.<br>
<div class=3D"im"></div></blockquote><div>Actually I think it would be a go=
od move to provide translations of e.g. error strings, output and help text=
s even if I personally will never use this feature. In other words I would =
translate the same parts as are translated in a typical linux counterparts.=
 But I would like to discuss other possibilities as well.<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=
=3D"im"><br>
--<br>
Carles Pina i Estany<br>
 =A0 =A0 =A0 =A0<a href=3D"http://pinux.info" target=3D"_blank">http://pinu=
x.info</a><br>
<br>
<br>
_______________________________________________<br>
</div><div><div></div><div class=3D"h5">Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--001636c5c272faf8f8046ce2eedc--


