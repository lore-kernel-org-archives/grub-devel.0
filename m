Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MITq6-0003YE-Hw
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 16:40:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MITq5-0003Xf-AB
	for grub-devel@gnu.org; Sun, 21 Jun 2009 16:40:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MITq0-0003Uv-KR
	for grub-devel@gnu.org; Sun, 21 Jun 2009 16:40:32 -0400
Received: from [199.232.76.173] (port=43868 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MITq0-0003Up-7i
	for grub-devel@gnu.org; Sun, 21 Jun 2009 16:40:28 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:33534)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MITpz-0001Kb-Nv
	for grub-devel@gnu.org; Sun, 21 Jun 2009 16:40:28 -0400
Received: by fxm24 with SMTP id 24so3598184fxm.42
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 13:40:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=geFHlrBhpnTTm9y6u+kHR7DsDyUw3nDfMbjb13kIW/g=;
	b=Ul9wfNgqYAz3y72P/yes6BgahnSm8udsq7gN+nf5DNUStTwilQHNZpVBdh41HkBQ/0
	KI6vp0vhlxmoNg/sVnEe27iMn8W3d32vWm/EEyG7/suK9pA0MZPn3ua8c30YNKtYfW9U
	Ntz8DKNMjhIxUNI9xIt7SlxozBDkhelOKXz+s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YAzU2mYFwyqLHsNqb4V7/xjO1pcrBVGlzMtvhnV8K2ixUGtXp/i0kH/6+j0o0kmGNP
	ZqwoR0jbBD0eZuFYqFH+6q95UqtmXPPrW/J3GvWSn2m2NK5vrZHdkFA1cwsutfEC3NdY
	mion5oic7OsvFPDMiLplDRRkdnhYG6ZrhsMeI=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr5343607bko.183.1245616826734; 
	Sun, 21 Jun 2009 13:40:26 -0700 (PDT)
In-Reply-To: <20090621203429.GA25625@thorin>
References: <20090621181748.GA21152@thorin> <1245610842.4250.6.camel@mj>
	<20090621203429.GA25625@thorin>
Date: Sun, 21 Jun 2009 22:40:26 +0200
Message-ID: <d7ead6de0906211340u4f5242cav663c972a4fdff02b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163662e5c67bd734046ce1c447
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] i386-qemu port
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
X-List-Received-Date: Sun, 21 Jun 2009 20:40:33 -0000

--00163662e5c67bd734046ce1c447
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, Jun 21, 2009 at 10:34 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Sun, Jun 21, 2009 at 03:00:42PM -0400, Pavel Roskin wrote:
> > On Sun, 2009-06-21 at 20:17 +0200, Robert Millan wrote:
> > > Hi,
> > >
> > > I ported GRUB to QEMU.  It's mostly based on the coreboot port, with
> the
> > > main difference being that we include code to transition from i8086
> mode,
> > > an i386 firmware entry point and produce raw code images instead of
> ELF.
> >
> > That's great news!  Eventually, it would be nice to have support for
> > many other platforms supported by qemu, such as arm and mips.
>
> Sure!  I hope it's going to be easier for arm and mips.  For i386 GRUB had
> to jump between FOUR areas of code in memory before it can call grub_main()
>
I'll try to do mips

>
> (this is what happens after 30 years of backward compatibility kludges...)
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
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

--00163662e5c67bd734046ce1c447
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, Jun 21, 2009 at 10:34 PM, Robert=
 Millan <span dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabt=
u.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;">
<div class=3D"im">On Sun, Jun 21, 2009 at 03:00:42PM -0400, Pavel Roskin wr=
ote:<br>
</div><div class=3D"im">&gt; On Sun, 2009-06-21 at 20:17 +0200, Robert Mill=
an wrote:<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; I ported GRUB to QEMU. =A0It&#39;s mostly based on the coreboot p=
ort, with the<br>
&gt; &gt; main difference being that we include code to transition from i80=
86 mode,<br>
&gt; &gt; an i386 firmware entry point and produce raw code images instead =
of ELF.<br>
&gt;<br>
&gt; That&#39;s great news! =A0Eventually, it would be nice to have support=
 for<br>
&gt; many other platforms supported by qemu, such as arm and mips.<br>
<br>
</div>Sure! =A0I hope it&#39;s going to be easier for arm and mips. =A0For =
i386 GRUB had<br>
to jump between FOUR areas of code in memory before it can call grub_main()=
<br>
</blockquote><div>I&#39;ll try to do mips <br></div><blockquote class=3D"gm=
ail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt =
0pt 0pt 0.8ex; padding-left: 1ex;"><br>
(this is what happens after 30 years of backward compatibility kludges...)<=
br>
<div class=3D"im"><br>
--<br>
Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
</div><div><div></div><div class=3D"h5">___________________________________=
____________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--00163662e5c67bd734046ce1c447--


