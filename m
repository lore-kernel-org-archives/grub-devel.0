Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nwxdl-0006kq-W2
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2010 09:07:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nwxdk-0006kl-BU
	for grub-devel@gnu.org; Wed, 31 Mar 2010 09:07:24 -0400
Received: from [140.186.70.92] (port=60423 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwxdV-0006gd-R0
	for grub-devel@gnu.org; Wed, 31 Mar 2010 09:07:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1NwxdI-0002Gj-Bi
	for grub-devel@gnu.org; Wed, 31 Mar 2010 09:06:57 -0400
Received: from qw-out-1920.google.com ([74.125.92.148]:27015)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1NwxdI-0002Ge-4Z
	for grub-devel@gnu.org; Wed, 31 Mar 2010 09:06:56 -0400
Received: by qw-out-1920.google.com with SMTP id 4so27277qwk.24
	for <grub-devel@gnu.org>; Wed, 31 Mar 2010 06:06:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:received:message-id:subject:to:content-type;
	bh=3S9kvVj2mc5sKK4C5MW2uaK/Cd/czyRYZV4bXe4mARc=;
	b=XNpYaSCwLFXpxI3Dc+Dv2uXfpR2iUTRQeI3zbYddCO+s7IyIo1zxVDfakX0x3CfHon
	0xX+bT+MRF1aiMFVJpf4jb+6ktqDD9WYx1xnvLk0qopW8jQ77CS76NYbXl7cJhC/TIRw
	b68TYxfdX0y81/r3/AolCa/qjMQPXhpQRPgLk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=t/ahe3+KUeqxR80suWn9IdivQN2Tl9wYr3FHegjQakUqpzUTzV0kl83VMVnLUAouVt
	HUHPzuYvOSiU/mhb8uxg19bE0cKPHl2mRkbPHZg+evn4YABso8bXgln2St4vxy2My8bu
	CIp5Uufy6ku4G6qE/rbXxw7CN6835r0dGycYw=
MIME-Version: 1.0
Received: by 10.229.233.202 with HTTP; Wed, 31 Mar 2010 06:06:34 -0700 (PDT)
In-Reply-To: <4BB3442B.20806@gmail.com>
References: <g2wae3f58471003310527uca19e85bpe6ecd68239121789@mail.gmail.com> 
	<4BB34181.6000808@gmail.com>
	<s2wae3f58471003310538u3cbabf7aw5750b6979cf45a0c@mail.gmail.com>
	<4BB3442B.20806@gmail.com>
From: Casey McGinty <casey.mcginty@gmail.com>
Date: Wed, 31 Mar 2010 03:06:34 -1000
Received: by 10.229.184.130 with SMTP id ck2mr377152qcb.95.1270040814336; Wed, 
	31 Mar 2010 06:06:54 -0700 (PDT)
Message-ID: <j2yae3f58471003310606u65f12bb4sb3edc4a616e73c06@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016362848c296e4810483186b93
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Disable grub2 from writing to HDD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Mar 2010 13:07:24 -0000

--0016362848c296e4810483186b93
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thanks, I looked at it. But making the change you suggest is not clear. I
only see where timeout is set to -1. How do you specify a boot target in
this case? Anyway, I think i'm set with the first suggestion.

2010/3/31 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Casey McGinty wrote:
> > Allas, the data being written is "recordfail", which causes problems
> > on a headless system.
> >
> recordfail main use is exactly the headless system. Just default ubuntu
> on boot failure shows the menu but on headless you should make it point
> to surely working kernel. Have a look at  /etc/grub.d/00_header
> > 2010/3/31 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com
> > <mailto:phcoder@gmail.com>>
> >
> >     Casey McGinty wrote:
> >     > Hi,
> >     >
> >     > I'm running a flash-based system w/ grub2. I do not want grub2
> >     writing
> >     > to my boot partition? How can I prevent the grubenv file from bei=
ng
> >     > written in any (and all) cases?
> >     Just remove grubenv file. But I doubt a single (at most) write per
> >     boot
> >     would wear your flash in its lifetime even if you reboot every 10
> >     minutes
> >     > Thank you.
> >     > Casey McGinty
> >     >
> >
> ------------------------------------------------------------------------
> >     >
> >     > _______________________________________________
> >     > Grub-devel mailing list
> >     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     > http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >
> >
> >     --
> >     Regards
> >     Vladimir '=F6-coder/phcoder' Serbinenko
> >
> >
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > -----------------------------------------------------------------------=
-
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0016362848c296e4810483186b93
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thanks, I looked at it. But making the change you suggest is not clear. I o=
nly see where timeout is set to -1. How do you specify a boot target in thi=
s case? Anyway, I think i&#39;m set with the first suggestion.<br><br><div =
class=3D"gmail_quote">

2010/3/31 Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span><=
br><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(20=
4, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

<div class=3D"im">Casey McGinty wrote:<br>
&gt; Allas, the data being written is &quot;recordfail&quot;, which causes =
problems<br>
&gt; on a headless system.<br>
&gt;<br>
</div>recordfail main use is exactly the headless system. Just default ubun=
tu<br>
on boot failure shows the menu but on headless you should make it point<br>
to surely working kernel. Have a look at =A0/etc/grub.d/00_header<br>
<div class=3D"im">&gt; 2010/3/31 Vladimir &#39;=F6-coder/phcoder&#39; Serbi=
nenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a><br>
</div>&gt; &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.co=
m</a>&gt;&gt;<br>
<div class=3D"im">&gt;<br>
&gt; =A0 =A0 Casey McGinty wrote:<br>
&gt; =A0 =A0 &gt; Hi,<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; I&#39;m running a flash-based system w/ grub2. I do not w=
ant grub2<br>
&gt; =A0 =A0 writing<br>
&gt; =A0 =A0 &gt; to my boot partition? How can I prevent the grubenv file =
from being<br>
&gt; =A0 =A0 &gt; written in any (and all) cases?<br>
&gt; =A0 =A0 Just remove grubenv file. But I doubt a single (at most) write=
 per<br>
&gt; =A0 =A0 boot<br>
&gt; =A0 =A0 would wear your flash in its lifetime even if you reboot every=
 10<br>
&gt; =A0 =A0 minutes<br>
&gt; =A0 =A0 &gt; Thank you.<br>
&gt; =A0 =A0 &gt; Casey McGinty<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 --------------------------------------------------------------=
----------<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; _______________________________________________<br>
&gt; =A0 =A0 &gt; Grub-devel mailing list<br>
</div>&gt; =A0 =A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gn=
u.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</a>&gt;<br>
<div class=3D"im">&gt; =A0 =A0 &gt; <a href=3D"http://lists.gnu.org/mailman=
/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listin=
fo/grub-devel</a><br>
&gt; =A0 =A0 &gt;<br>
&gt;<br>
&gt;<br>
&gt; =A0 =A0 --<br>
&gt; =A0 =A0 Regards<br>
&gt; =A0 =A0 Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; =A0 =A0 _______________________________________________<br>
&gt; =A0 =A0 Grub-devel mailing list<br>
</div>&gt; =A0 =A0 <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org=
</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a=
>&gt;<br>
<div><div></div><div class=3D"h5">&gt; =A0 =A0 <a href=3D"http://lists.gnu.=
org/mailman/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mai=
lman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; ----------------------------------------------------------------------=
--<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0016362848c296e4810483186b93--


