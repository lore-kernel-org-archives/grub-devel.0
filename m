Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHf91-00084C-Dg
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 10:32:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHf8z-00083o-MH
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:32:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHf8v-00082a-TQ
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:32:41 -0400
Received: from [199.232.76.173] (port=48618 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHf8v-00082X-Ni
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:32:37 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:60956)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHf8v-0001v2-3Q
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:32:37 -0400
Received: by bwz12 with SMTP id 12so333459bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 07:32:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=lBCs8m0SLrFnEvDthILV7Bl8okECE70sCQgH/7hQEMU=;
	b=OKqpKbVZEQ2n76+1b/5yqX4kikFLVRV/TpUCl6ZhZ7gi0DtcBJpedjT+llyMyoD/y8
	5T1YSOH2ZHMc/b3BfVbHM5ZjYo2D32O/BRS033nUWsT9EB7UCMx11ixEjJAHSfNRUg6p
	XiLNO0lsFv0xLLGETwkOwEDCzE6AInLk2iExQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Gk7FTFlze8G2qO/oUqQq8veB96/fDK/L6LoOmxaZUMdVgnwuvRtGwgBX/u3nk1or6P
	z6zznKEQ8IyNrL9ZPwMNLNXnh36EiLK5ryPwBtuJdOfLvgah6D5rBq1mPsWL6A+jcRHN
	BUXTZksRDiIuzUFgq8RKVC4wxsbK1h0nKw7ek=
MIME-Version: 1.0
Received: by 10.204.116.9 with SMTP id k9mr2596270bkq.164.1245421955633; Fri, 
	19 Jun 2009 07:32:35 -0700 (PDT)
In-Reply-To: <20090619135548.GB12537@nubol.oskuro.net>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<20090619135548.GB12537@nubol.oskuro.net>
Date: Fri, 19 Jun 2009 16:32:35 +0200
Message-ID: <d7ead6de0906190732m5db625edv8b229518a646ac24@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016368e2b1d42d3cf046cb465df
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
X-List-Received-Date: Fri, 19 Jun 2009 14:32:42 -0000

--0016368e2b1d42d3cf046cb465df
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Fri, Jun 19, 2009 at 3:55 PM, Jordi Mallach <jordi@gnu.org> wrote:

> On Fri, Jun 19, 2009 at 12:37:47PM +0200, Robert Millan wrote:
> > > Now the gettext module will search in $prefix/locale/lang.mo, where
> lang
> > > is the variable that the user will setup in grub.cfg (e.g. ca for
> > > catalan) and $prefix is usually /boot/grub
> > Uhm I'm not sure I agree on this one.  Sure, they may be inaccessible,
> but
> > only in very rare setups.  On the other hand, we _still_ need a .mo in
> the
> > standard directory, because some strings in grub-mkconfig are critical
> > (they generate text that populates menu entry titles).  So that would
> mean
> > installing two .mo files.  Is it really worth the hassle?
>
> I agree with Robert. These should be in /usr/share/locale; if you can't
> find
> it (due to a separate partition, or problems to read it), I think you
> should
> either:
>
>  - lose, and get the C locale messages
>  - try to set it up using the correct grub device that contains the
> locales.

What if partition is in btrfs?

>
>   Probably grub.d/ could make that configurable somehow.
>
Why can't grub-install just copy them to $prefix/locale like it's done with
e.g. modules? Not only it makes it consistent with the rest but also makes
grub OS-independent if needed. I strongly oppose to grub2 reading files fro=
m
usr. Now our directory structure is clean (everything in /boot/grub) and it
has to stay such

>
> --
> Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
> jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
> GnuPG public key information available at http://oskuro.net/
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

--0016368e2b1d42d3cf046cb465df
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 3:55 PM, Jordi M=
allach <span dir=3D"ltr">&lt;<a href=3D"mailto:jordi@gnu.org">jordi@gnu.org=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border=
-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-lef=
t: 1ex;">
<div class=3D"im">On Fri, Jun 19, 2009 at 12:37:47PM +0200, Robert Millan w=
rote:<br>
&gt; &gt; Now the gettext module will search in $prefix/locale/lang.mo, whe=
re lang<br>
&gt; &gt; is the variable that the user will setup in grub.cfg (e.g. ca for=
<br>
&gt; &gt; catalan) and $prefix is usually /boot/grub<br>
&gt; Uhm I&#39;m not sure I agree on this one. =A0Sure, they may be inacces=
sible, but<br>
&gt; only in very rare setups. =A0On the other hand, we _still_ need a .mo =
in the<br>
&gt; standard directory, because some strings in grub-mkconfig are critical=
<br>
&gt; (they generate text that populates menu entry titles). =A0So that woul=
d mean<br>
&gt; installing two .mo files. =A0Is it really worth the hassle?<br>
<br>
</div>I agree with Robert. These should be in /usr/share/locale; if you can=
&#39;t find<br>
it (due to a separate partition, or problems to read it), I think you shoul=
d<br>
either:<br>
<br>
=A0- lose, and get the C locale messages<br>
=A0- try to set it up using the correct grub device that contains the local=
es.</blockquote><div>What if partition is in btrfs? <br></div><blockquote c=
lass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); ma=
rgin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
 =A0 Probably grub.d/ could make that configurable somehow.<br>
<font color=3D"#888888"></font></blockquote><div>Why can&#39;t grub-install=
 just copy them to $prefix/locale like it&#39;s done with e.g. modules? Not=
 only it makes it consistent with the rest but also makes grub OS-independe=
nt if needed. I strongly oppose to grub2 reading files from usr. Now our di=
rectory structure is clean (everything in /boot/grub) and it has to stay su=
ch<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=
=3D"#888888"><br>
--<br>
Jordi Mallach P=E9rez =A0-- =A0Debian developer =A0 =A0 <a href=3D"http://w=
ww.debian.org/" target=3D"_blank">http://www.debian.org/</a><br>
<a href=3D"mailto:jordi@sindominio.net">jordi@sindominio.net</a> =A0 =A0 <a=
 href=3D"mailto:jordi@debian.org">jordi@debian.org</a> =A0 =A0 <a href=3D"h=
ttp://www.sindominio.net/" target=3D"_blank">http://www.sindominio.net/</a>=
<br>
GnuPG public key information available at <a href=3D"http://oskuro.net/" ta=
rget=3D"_blank">http://oskuro.net/</a><br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0016368e2b1d42d3cf046cb465df--


