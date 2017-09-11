Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drWbh-0002zv-5m
	for mharc-grub-devel@gnu.org; Mon, 11 Sep 2017 17:51:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50161)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomcecf@gmail.com>) id 1drWbc-0002zc-WE
	for grub-devel@gnu.org; Mon, 11 Sep 2017 17:51:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomcecf@gmail.com>) id 1drWba-0007nz-1m
	for grub-devel@gnu.org; Mon, 11 Sep 2017 17:51:01 -0400
Received: from mail-pg0-x22c.google.com ([2607:f8b0:400e:c05::22c]:37110)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tomcecf@gmail.com>) id 1drWbZ-0007mW-LZ
	for grub-devel@gnu.org; Mon, 11 Sep 2017 17:50:57 -0400
Received: by mail-pg0-x22c.google.com with SMTP id d8so17676306pgt.4
	for <grub-devel@gnu.org>; Mon, 11 Sep 2017 14:50:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=lYAbLnkJ3V0xKeeuGsORvFZJwjmMmQ6GG38NrS4wPIs=;
	b=sXZHDvx7/AlBtvxJ8y1S7O2534h6dUTT4KAWeatqvIdovI8MJFUiLtIa6v/mosHR+F
	Uulvpvp0MLwFu+kKSrK2ZiAlU9M0GpYFimxuVDgT4sNNEBT+hKIX4ojTm6PUUfBGisDa
	zl9xSyXALzPc7Fl90MdwPaeaA2RhVMXw0IKSkmMW3Pr8lgIJ29wr3ZftisOrbq2ae6rF
	cl3Zt+U1jvPr/MXBke9cxX1tIlK3K1mmxxZO+R5uJOsHnfzBhGvEwJeyGBV5wMkLbG/o
	enLhF8HRMWNtu6Wh0oyEsdf9bMFAgfcKGRQiG6AmKBnB5PANoeHduCQraB6W4+MrgT3P
	QKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=lYAbLnkJ3V0xKeeuGsORvFZJwjmMmQ6GG38NrS4wPIs=;
	b=iwICX3C8AAuEO3s2XynMe4Oy91XrYL2qw6pBUPIjGl2U2cO3JtG8TlVjMDaVuWzSRx
	4YiSEDaEAjq7o1MnDXQ7eEbGiG7tj4KVdno5En1snrNNkF1OrMiYsioBdUe+aKCZb2ch
	MS8/7t8B84VWxfgPORtt74kIEasTdsXf1wdDVRLm+WKYwHnFJZoV/tTJ7mSvHqhTarbK
	QWrzPFnZrSIxa6LZ1PcPTPmoMXfJwyrRhSjZYa6ZV6QD40X0gqyi7/Lwe/G6cqWKVcVs
	qME4xPn2dQB6kNwgLzPfsCzVKZ+C5YReenq9Skitr5KJ/XU6lZfUxAmfkmueYZatFKp6
	XVOQ==
X-Gm-Message-State: AHPjjUg2qJNEfmUQhzW9ihtAMaK7ol7bmALoMZXvjFa8+dthRFXGB1BA
	+zo7yOa8xTaPOauraAHnjrojG/wAOUy6
X-Google-Smtp-Source: ADKCNb5da3goG8+6e424XTyGoAf4oX9ZcjHivwzM+c0HX5l3NmkswgYaNeyH3QzHpjAkG1/B6Rqo3RZ6OM4hYu4eRM0=
X-Received: by 10.99.154.9 with SMTP id o9mr13024467pge.211.1505166654791;
	Mon, 11 Sep 2017 14:50:54 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.100.133.143 with HTTP; Mon, 11 Sep 2017 14:50:53 -0700 (PDT)
Received: by 10.100.133.143 with HTTP; Mon, 11 Sep 2017 14:50:53 -0700 (PDT)
In-Reply-To: <CAMzboNo2KVChtnyCBaXi7z0iDfC+zKPcWyjfi=fg_DRQzkGi5A@mail.gmail.com>
References: <CAMzboNqQELCcew3-Cywwzjox1EKTqicxmc4xgq0aePSNbUu8ug@mail.gmail.com>
	<CAMzboNp30nhebKetJUGa057gZcyGTYTA2cpOMh0Yx889_cW5JQ@mail.gmail.com>
	<CAMzboNoXQw_f8UhHdY1S1N=-_iWRLRvNRM52BkxPWH170CZXKw@mail.gmail.com>
	<CAMzboNqniT50+Hcnm+O0YmTvfZcjcm48KRGiKFVtirZF9-kLKA@mail.gmail.com>
	<CAMzboNqJdNPRoV5k_06s6pF8wdLJCEzVeadk0HGkYmjcOKdesw@mail.gmail.com>
	<CAMzboNpbGiN+DqQL+5XdB2F=8Lu=VrifUPdOOgn7EmCOB-xMGg@mail.gmail.com>
	<CAMzboNpS8TuaxgxWnzF5bmvz422vMCaw1d7n4zxfzmpur6iM2Q@mail.gmail.com>
	<CAMzboNoSM9dwX0qZDmrVsdyBy78R2K9kHDxhRa_igpp4S9qp5A@mail.gmail.com>
	<CAMzboNpW4apt+exPwqD4Lx8CP=Mc9OgM+KLsALS69ek2vqgueg@mail.gmail.com>
	<CAMzboNoX4hKC-+PjHYzMoHbM0HS00kSxs1yApg3NyUS6pL6L2g@mail.gmail.com>
	<CAMzboNrPxu6gnGwOXUC7RFW2VXiYa8ix-UWzTGCVr188-M8XrA@mail.gmail.com>
	<CAMzboNo2KVChtnyCBaXi7z0iDfC+zKPcWyjfi=fg_DRQzkGi5A@mail.gmail.com>
From: Tom Davies <tomcecf@gmail.com>
Date: Mon, 11 Sep 2017 22:50:53 +0100
Message-ID: <CAMzboNoR=AAVRO03VKVZiKk7bn3hvGJ5D0JFSp=FyMCtuhhOVw@mail.gmail.com>
Subject: Re: What GPL requirements are implied by publishing an ISO. Re:
	Grub-devel Digest, Vol 163, Issue 9
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="f403045dc308c964640558f0ebc6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::22c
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
X-List-Received-Date: Mon, 11 Sep 2017 21:51:03 -0000

--f403045dc308c964640558f0ebc6
Content-Type: text/plain; charset="UTF-8"

Hi :)
This might not be the best place to ask about legal issues for edge-case
scenarios.  People here can try to help from their own experiences but we
are not "the horse's mouth" in regards to the licence and legal issues.


Perhaps this;
https://www.gnu.org/licenses/gpl-faq.html#SourceAndBinaryOnDifferentSites
In short, they seem to say yes but I'm not clear if that really was what
you were asking.


Maybe Section 6, the 1st paragraph and then perhaps it's sub-'section' b2
might be of interest?
https://www.gnu.org/licenses/gpl-3.0.en.html

6.  You may convey a covered work in object code form under the terms of
sections 4 and 5, provided that you also convey the machine-readable
Corresponding Source under the terms of this License, in one of these ways:
  b)  (2) access to copy the Corresponding Source from a network server at
no charge.

Note that the licence is not intended to make things difficult!  If it
seems tricky then there is probably a misunderstanding about what it
requires.  This guide is meant to help;
https://www.gnu.org/licenses/gpl-howto.html
But then people have tried to make that easier to understand and some
things may have become a bit garbled in the process.

Also if you have trouble fully complying with every tiny part of it then
the chances are that someone else has had a similar problem.  The "Free
Software Foundation" and gnu.org attempt to cover most of the commonest
problems in their FAQ;
https://www.gnu.org/licenses/gpl-faq.html

There are satellites in space, components and the command&control systems
on the International Space Station and marker buoys in rough seas that run
on GPL'd software/firmware - such things don't have a lot of space for
duplicates that they can't use easily!

You may need to ask the FSF at Gnu.org about your specific case though, or
just to get clarification.

Regards from
a Tom :)



On 11 Sep 2017 17:00, <grub-devel-request@gnu.org> wrote:

Send Grub-devel mailing list submissions to
        grub-devel@gnu.org

To subscribe or unsubscribe via the World Wide Web, visit
        https://lists.gnu.org/mailman/listinfo/grub-devel
or, via email, send a message with subject or body 'help' to
        grub-devel-request@gnu.org

You can reach the person managing the list at
        grub-devel-owner@gnu.org

When replying, please edit your Subject line so it is more specific
than "Re: Contents of Grub-devel digest..."

Today's Topics:

   1. What GPL requirements are implied by publishing an ISO with
      GRUB      binaries ? (Thomas Schmitt)
   2. Re: What GPL requirements are implied by publishing an ISO
      with GRUB binaries ? (SevenBits Tech)
   3. Re: What GPL requirements are implied by publishing an ISO
      with GRUB binaries ? (Thomas Schmitt)


---------- Forwarded message ----------
From: Thomas Schmitt <scdbackup@gmx.net>
To: grub-devel@gnu.org
Cc:
Bcc:
Date: Sun, 10 Sep 2017 21:01:05 +0200
Subject: What GPL requirements are implied by publishing an ISO with GRUB
binaries ?
Hi,

i read on
  http://wiki.osdev.org/Bare_Bones#Building_a_bootable_cdrom_image
a cumbersome interpretation of GRUB's GPL for the case of publishing an ISO
with GRUB boot equipment. (See quote below.)

Is it really necessary to keep and publish the source package of the
binary distro package if the ISO contains such distro binaries ?
Is it really necessary to make and publish a GRUB release if binaries
stem from source versions from git repo ?

Is there no easier way to comply to GPL by giving a sufficient id string
of the used GRUB version ?
(Can GRUB binaries inside the ISO tell their exact git version ?
 Would the GRUB project consider GPLv3 fulfilled for an unmodified version
 from git by just pointing to the newest (thus better) git version ?)

If a publisher of grub-mkrescue made ISOs needs to actively fulfill GPL
demands, then this should be mentioned well visibly in
  https://www.gnu.org/software/grub/manual/grub/html_node/
Making-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM


Quote from wiki.osdev.org
------------------------------------------------------------------
Warning:
[...]
The GPL requires you publish the source code corresponding to the
bootloader.

You need to get the exact source package corresponding to the GRUB package
you have installed from your distribution, at the time grub-mkrescue is
invoked (as distro packages are occasionally updated). You then need to
publish that source code along with your ISO to satisfy the GPL.

Alternative, you can build GRUB from source code yourself. Clone the latest
GRUB git from savannah (do not use their last release from 2012, it's
severely out of date). Run autogen.sh, ./configure and make dist. [...]
ensure its grub-mkrescue program is used to produce your iso. Then publish
the GRUB tarball of your own making [...].
------------------------------------------------------------------
End of quote.

In general i'd be interested in correction proposals. Some statements
are obviously outdated or wrong, like the one about the youngest release.
Something more future-proof should be stated instead.


Have a nice day :)

Thomas





---------- Forwarded message ----------
From: SevenBits Tech <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc:
Bcc:
Date: Sun, 10 Sep 2017 20:02:49 -0400
Subject: Re: What GPL requirements are implied by publishing an ISO with
GRUB binaries ?
While I don't have specific quotes from the GPL to share in regards to this
situation, it is my understanding that, yes, you are required to provide
the source code used to build the compiled binary. This is because every
person who receives the software has the right to the source used to build
it.

I believe there is an exception for commonly used libraries and tools
needed to build the code (e.g., if GCC is needed to build the code, you do
not need to include the source to GCC as it is a common package). However,
this most assuredly does not apply in this circumstance.

Where are you distributing your ISO? Perhaps you could just put the code on
a public FTP site, and include its link in the Readme. Or, I believe you
could charge a small fee to mail the software to the user on a disc, but no
more than is absolutely necessary to comply with the source distribution
requirement.

Hope this helps.

> On Sep 10, 2017, at 3:01 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:
>
> Hi,
>
> i read on
>  http://wiki.osdev.org/Bare_Bones#Building_a_bootable_cdrom_image
> a cumbersome interpretation of GRUB's GPL for the case of publishing an
ISO
> with GRUB boot equipment. (See quote below.)
>
> Is it really necessary to keep and publish the source package of the
> binary distro package if the ISO contains such distro binaries ?
> Is it really necessary to make and publish a GRUB release if binaries
> stem from source versions from git repo ?
>
> Is there no easier way to comply to GPL by giving a sufficient id string
> of the used GRUB version ?
> (Can GRUB binaries inside the ISO tell their exact git version ?
> Would the GRUB project consider GPLv3 fulfilled for an unmodified version
> from git by just pointing to the newest (thus better) git version ?)
>
> If a publisher of grub-mkrescue made ISOs needs to actively fulfill GPL
> demands, then this should be mentioned well visibly in
>  https://www.gnu.org/software/grub/manual/grub/html_node/
Making-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM
>
>
> Quote from wiki.osdev.org
> ------------------------------------------------------------------
> Warning:
> [...]
> The GPL requires you publish the source code corresponding to the
bootloader.
>
> You need to get the exact source package corresponding to the GRUB package
> you have installed from your distribution, at the time grub-mkrescue is
> invoked (as distro packages are occasionally updated). You then need to
> publish that source code along with your ISO to satisfy the GPL.
>
> Alternative, you can build GRUB from source code yourself. Clone the
latest
> GRUB git from savannah (do not use their last release from 2012, it's
> severely out of date). Run autogen.sh, ./configure and make dist. [...]
> ensure its grub-mkrescue program is used to produce your iso. Then publish
> the GRUB tarball of your own making [...].
> ------------------------------------------------------------------
> End of quote.
>
> In general i'd be interested in correction proposals. Some statements
> are obviously outdated or wrong, like the one about the youngest release.
> Something more future-proof should be stated instead.
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel





---------- Forwarded message ----------
From: Thomas Schmitt <scdbackup@gmx.net>
To: grub-devel@gnu.org
Cc:
Bcc:
Date: Mon, 11 Sep 2017 09:43:31 +0200
Subject: Re: What GPL requirements are implied by publishing an ISO with
GRUB binaries ?
Hi,

SevenBits Tech wrote:
> it is my understanding that, yes, you are required to provide the
> source code used to build the compiled binary.

Agreed. But normally it suffices to point to the place from where one
got the published sources of the free software which one forwards.
E.g. with xorriso releases, you can point to https://ftp.gnu.org/gnu/
xorriso/
and propose to use the tarball with the matching version number.

The point of OSDev.org wiki is that GRUB is/was around in many versions
which are not based on a GRUB release with tarball at a reliable public URL.

In the case that GRUB stems from a binary distro package, i'd say it
suffices to tell the exact name of the package and the URL where the
GRUB packages of that distro can be found. Nevertheless, this raises
the question what to do if the distro vanishes or makes outdated versions
of their packages unavailable.
(Interesting extra question: If you cease offering the binary, how long
 are you obliged to still offer the old source ? Endlessly ?)

In the case of a git based version, one can point to
  https://savannah.gnu.org/git/?group=grub
and give instructions how to obtain the corresponding source from a
particular commit revision.

Since GRUB on ISO is likely to change hands, we have the situation that
each of the GRUB users of this case has to be aware of the obligations by
GPL, which do not apply to the use case of making the own computer bootable.

I think OSDev.org ideas are too rigid. Best would be if GRUB would help
its ISO producing users to fulfill GPL in a mostly automatic way. At least
with released GRUB versions, if it is not possible with versions pulled
from git.

A clarification on GRUB's grub-mkrescue documentation page seems necessary.


> Where are you distributing your ISO?

It is not about my use cases but about my standard advice as author of
xorriso to use grub-mkrescue when one starts with developing bootable ISOs.
In general, the GPL makes no difference between giving a copy to a friend
or making a business out of it.


Have a nice day :)

Thomas




_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--f403045dc308c964640558f0ebc6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hi :)=C2=A0</div><div dir=3D"auto">This might not be=
 the best place to ask about legal issues for edge-case scenarios.=C2=A0 Pe=
ople here can try to help from their own experiences but we are not &quot;t=
he horse&#39;s mouth&quot; in regards to the licence and legal issues. =C2=
=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto"><br><div dir=3D"auto=
">Perhaps this; =C2=A0</div><div dir=3D"auto"><a href=3D"https://www.gnu.or=
g/licenses/gpl-faq.html#SourceAndBinaryOnDifferentSites">https://www.gnu.or=
g/licenses/gpl-faq.html#SourceAndBinaryOnDifferentSites</a></div><div dir=
=3D"auto">In short, they seem to say yes but I&#39;m not clear if that real=
ly was what you were asking. =C2=A0<br><div dir=3D"auto"><br></div><div dir=
=3D"auto"><br></div><div dir=3D"auto"><div dir=3D"auto">Maybe Section 6, th=
e 1st paragraph and then perhaps it&#39;s sub-&#39;section&#39; b2 might be=
 of interest? =C2=A0</div><div dir=3D"auto"><a href=3D"https://www.gnu.org/=
licenses/gpl-3.0.en.html" target=3D"_blank">https://www.gnu.org/licenses/<w=
br>gpl-3.0.en.html</a><br></div><div dir=3D"auto"><br></div><div dir=3D"aut=
o"><span style=3D"font-family:sans-serif;font-size:16px;line-height:24px;ba=
ckground-color:rgb(255,255,255)">6.=C2=A0 You may convey a covered work in =
object code form under the terms of sections 4 and 5, provided that you als=
o convey the machine-readable Corresponding Source under the terms of this =
License, in one of these ways:</span><br></div><div dir=3D"auto"><span styl=
e=3D"font-family:sans-serif;font-size:16px;line-height:24px;background-colo=
r:rgb(255,255,255)"><span style=3D"line-height:24px">=C2=A0 b) =C2=A0(2) ac=
cess to copy the Corresponding Source from a network server at no charge.</=
span><br></span></div><div dir=3D"auto"><br></div><div dir=3D"auto">Note th=
at the licence is not intended to make things difficult!=C2=A0 If it seems =
tricky then there is probably a misunderstanding about what it requires.=C2=
=A0 This guide is meant to help;=C2=A0</div><div dir=3D"auto"><a href=3D"ht=
tps://www.gnu.org/licenses/gpl-howto.html" target=3D"_blank">https://www.gn=
u.org/licenses/<wbr>gpl-howto.html</a><br></div><div dir=3D"auto">But then =
people have tried to make that easier to understand and some things may hav=
e become a bit garbled in the process. =C2=A0</div><div dir=3D"auto"><br></=
div><div dir=3D"auto">Also if you have trouble fully complying with every t=
iny part of it then the chances are that someone else has had a similar pro=
blem.=C2=A0 The &quot;Free Software Foundation&quot; and <a href=3D"http://=
gnu.org" target=3D"_blank">gnu.org</a> attempt to cover most of the commone=
st problems in their FAQ;=C2=A0</div><div dir=3D"auto"><a href=3D"https://w=
ww.gnu.org/licenses/gpl-faq.html">https://www.gnu.org/licenses/gpl-faq.html=
</a><br></div><div dir=3D"auto"><br></div><div dir=3D"auto">There are satel=
lites in space, components and the command&amp;control systems on the Inter=
national Space Station and marker buoys in rough seas that run on GPL&#39;d=
 software/firmware - such things don&#39;t have a lot of space for duplicat=
es that they can&#39;t use easily! =C2=A0</div><div dir=3D"auto"><br></div>=
<div dir=3D"auto">You may need to ask the FSF at Gnu.org about your specifi=
c case though, or just to get clarification. =C2=A0</div><div dir=3D"auto">=
<br></div><div dir=3D"auto">Regards from=C2=A0</div><div dir=3D"auto">a Tom=
 :) =C2=A0</div><div dir=3D"auto"><br></div></div></div><br><div class=3D"g=
mail_extra" dir=3D"auto"><br><div class=3D"gmail_quote">On 11 Sep 2017 17:0=
0,  &lt;<a href=3D"mailto:grub-devel-request@gnu.org">grub-devel-request@gn=
u.org</a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Send =
Grub-devel mailing list submissions to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel@gnu.org">grub-deve=
l@gnu.org</a><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/m=
ailman/<wbr>listinfo/grub-devel</a><br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-request@gnu.org">g=
rub-devel-request@gnu.org</a><br>
<br>
You can reach the person managing the list at<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-owner@gnu.org">gru=
b-devel-owner@gnu.org</a><br>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>Today&#39;s Topics:<br>
<br>
=C2=A0 =C2=A01. What GPL requirements are implied by publishing an ISO with=
<br>
=C2=A0 =C2=A0 =C2=A0 GRUB=C2=A0 =C2=A0 =C2=A0 binaries ? (Thomas Schmitt)<b=
r>
=C2=A0 =C2=A02. Re: What GPL requirements are implied by publishing an ISO<=
br>
=C2=A0 =C2=A0 =C2=A0 with GRUB binaries ? (SevenBits Tech)<br>
=C2=A0 =C2=A03. Re: What GPL requirements are implied by publishing an ISO<=
br>
=C2=A0 =C2=A0 =C2=A0 with GRUB binaries ? (Thomas Schmitt)<br>
<br><br>---------- Forwarded message ----------<br>From:=C2=A0Thomas Schmit=
t &lt;<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt;<br>To:=
=C2=A0<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>Cc:=
=C2=A0<br>Bcc:=C2=A0<br>Date:=C2=A0Sun, 10 Sep 2017 21:01:05 +0200<br>Subje=
ct:=C2=A0What GPL requirements are implied by publishing an ISO with GRUB b=
inaries ?<br>Hi,<br>
<br>
i read on<br>
=C2=A0 <a href=3D"http://wiki.osdev.org/Bare_Bones#Building_a_bootable_cdro=
m_image" rel=3D"noreferrer" target=3D"_blank">http://wiki.osdev.org/Bare_<w=
br>Bones#Building_a_bootable_<wbr>cdrom_image</a><br>
a cumbersome interpretation of GRUB&#39;s GPL for the case of publishing an=
 ISO<br>
with GRUB boot equipment. (See quote below.)<br>
<br>
Is it really necessary to keep and publish the source package of the<br>
binary distro package if the ISO contains such distro binaries ?<br>
Is it really necessary to make and publish a GRUB release if binaries<br>
stem from source versions from git repo ?<br>
<br>
Is there no easier way to comply to GPL by giving a sufficient id string<br=
>
of the used GRUB version ?<br>
(Can GRUB binaries inside the ISO tell their exact git version ?<br>
=C2=A0Would the GRUB project consider GPLv3 fulfilled for an unmodified ver=
sion<br>
=C2=A0from git by just pointing to the newest (thus better) git version ?)<=
br>
<br>
If a publisher of grub-mkrescue made ISOs needs to actively fulfill GPL<br>
demands, then this should be mentioned well visibly in<br>
=C2=A0 <a href=3D"https://www.gnu.org/software/grub/manual/grub/html_node/M=
aking-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM" re=
l=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/<wbr>grub/m=
anual/grub/html_node/<wbr>Making-a-GRUB-bootable-CD_<wbr>002dROM.html#Makin=
g-a-GRUB-<wbr>bootable-CD_002dROM</a><br>
<br>
<br>
Quote from <a href=3D"http://wiki.osdev.org" rel=3D"noreferrer" target=3D"_=
blank">wiki.osdev.org</a><br>
------------------------------<wbr>------------------------------<wbr>-----=
-<br>
Warning:<br>
[...]<br>
The GPL requires you publish the source code corresponding to the bootloade=
r.<br>
<br>
You need to get the exact source package corresponding to the GRUB package<=
br>
you have installed from your distribution, at the time grub-mkrescue is<br>
invoked (as distro packages are occasionally updated). You then need to<br>
publish that source code along with your ISO to satisfy the GPL.<br>
<br>
Alternative, you can build GRUB from source code yourself. Clone the latest=
<br>
GRUB git from savannah (do not use their last release from 2012, it&#39;s<b=
r>
severely out of date). Run autogen.sh, ./configure and make dist. [...]<br>
ensure its grub-mkrescue program is used to produce your iso. Then publish<=
br>
the GRUB tarball of your own making [...].<br>
------------------------------<wbr>------------------------------<wbr>-----=
-<br>
End of quote.<br>
<br>
In general i&#39;d be interested in correction proposals. Some statements<b=
r>
are obviously outdated or wrong, like the one about the youngest release.<b=
r>
Something more future-proof should be stated instead.<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
<br>
<br><br>---------- Forwarded message ----------<br>From:=C2=A0SevenBits Tec=
h &lt;<a href=3D"mailto:sevenbitstech@gmail.com">sevenbitstech@gmail.com</a=
>&gt;<br>To:=C2=A0The development of GNU GRUB &lt;<a href=3D"mailto:grub-de=
vel@gnu.org">grub-devel@gnu.org</a>&gt;<br>Cc:=C2=A0<br>Bcc:=C2=A0<br>Date:=
=C2=A0Sun, 10 Sep 2017 20:02:49 -0400<br>Subject:=C2=A0Re: What GPL require=
ments are implied by publishing an ISO with GRUB binaries ?<br>While I don&=
#39;t have specific quotes from the GPL to share in regards to this situati=
on, it is my understanding that, yes, you are required to provide the sourc=
e code used to build the compiled binary. This is because every person who =
receives the software has the right to the source used to build it.<br>
<br>
I believe there is an exception for commonly used libraries and tools neede=
d to build the code (e.g., if GCC is needed to build the code, you do not n=
eed to include the source to GCC as it is a common package). However, this =
most assuredly does not apply in this circumstance.<br>
<br>
Where are you distributing your ISO? Perhaps you could just put the code on=
 a public FTP site, and include its link in the Readme. Or, I believe you c=
ould charge a small fee to mail the software to the user on a disc, but no =
more than is absolutely necessary to comply with the source distribution re=
quirement.<br>
<br>
Hope this helps.<br>
<br>
&gt; On Sep 10, 2017, at 3:01 PM, Thomas Schmitt &lt;<a href=3D"mailto:scdb=
ackup@gmx.net">scdbackup@gmx.net</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi,<br>
&gt;<br>
&gt; i read on<br>
&gt;=C2=A0 <a href=3D"http://wiki.osdev.org/Bare_Bones#Building_a_bootable_=
cdrom_image" rel=3D"noreferrer" target=3D"_blank">http://wiki.osdev.org/Bar=
e_<wbr>Bones#Building_a_bootable_<wbr>cdrom_image</a><br>
&gt; a cumbersome interpretation of GRUB&#39;s GPL for the case of publishi=
ng an ISO<br>
&gt; with GRUB boot equipment. (See quote below.)<br>
&gt;<br>
&gt; Is it really necessary to keep and publish the source package of the<b=
r>
&gt; binary distro package if the ISO contains such distro binaries ?<br>
&gt; Is it really necessary to make and publish a GRUB release if binaries<=
br>
&gt; stem from source versions from git repo ?<br>
&gt;<br>
&gt; Is there no easier way to comply to GPL by giving a sufficient id stri=
ng<br>
&gt; of the used GRUB version ?<br>
&gt; (Can GRUB binaries inside the ISO tell their exact git version ?<br>
&gt; Would the GRUB project consider GPLv3 fulfilled for an unmodified vers=
ion<br>
&gt; from git by just pointing to the newest (thus better) git version ?)<b=
r>
&gt;<br>
&gt; If a publisher of grub-mkrescue made ISOs needs to actively fulfill GP=
L<br>
&gt; demands, then this should be mentioned well visibly in<br>
&gt;=C2=A0 <a href=3D"https://www.gnu.org/software/grub/manual/grub/html_no=
de/Making-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM=
" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/<wbr>gr=
ub/manual/grub/html_node/<wbr>Making-a-GRUB-bootable-CD_<wbr>002dROM.html#M=
aking-a-GRUB-<wbr>bootable-CD_002dROM</a><br>
&gt;<br>
&gt;<br>
&gt; Quote from <a href=3D"http://wiki.osdev.org" rel=3D"noreferrer" target=
=3D"_blank">wiki.osdev.org</a><br>
&gt; ------------------------------<wbr>------------------------------<wbr>=
------<br>
&gt; Warning:<br>
&gt; [...]<br>
&gt; The GPL requires you publish the source code corresponding to the boot=
loader.<br>
&gt;<br>
&gt; You need to get the exact source package corresponding to the GRUB pac=
kage<br>
&gt; you have installed from your distribution, at the time grub-mkrescue i=
s<br>
&gt; invoked (as distro packages are occasionally updated). You then need t=
o<br>
&gt; publish that source code along with your ISO to satisfy the GPL.<br>
&gt;<br>
&gt; Alternative, you can build GRUB from source code yourself. Clone the l=
atest<br>
&gt; GRUB git from savannah (do not use their last release from 2012, it&#3=
9;s<br>
&gt; severely out of date). Run autogen.sh, ./configure and make dist. [...=
]<br>
&gt; ensure its grub-mkrescue program is used to produce your iso. Then pub=
lish<br>
&gt; the GRUB tarball of your own making [...].<br>
&gt; ------------------------------<wbr>------------------------------<wbr>=
------<br>
&gt; End of quote.<br>
&gt;<br>
&gt; In general i&#39;d be interested in correction proposals. Some stateme=
nts<br>
&gt; are obviously outdated or wrong, like the one about the youngest relea=
se.<br>
&gt; Something more future-proof should be stated instead.<br>
&gt;<br>
&gt;<br>
&gt; Have a nice day :)<br>
&gt;<br>
&gt; Thomas<br>
&gt;<br>
&gt;<br>
&gt; ______________________________<wbr>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/gr=
ub-devel</a><br>
<br>
<br>
<br>
<br><br>---------- Forwarded message ----------<br>From:=C2=A0Thomas Schmit=
t &lt;<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt;<br>To:=
=C2=A0<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>Cc:=
=C2=A0<br>Bcc:=C2=A0<br>Date:=C2=A0Mon, 11 Sep 2017 09:43:31 +0200<br>Subje=
ct:=C2=A0Re: What GPL requirements are implied by publishing an ISO with GR=
UB binaries ?<br>Hi,<br>
<br>
SevenBits Tech wrote:<br>
&gt; it is my understanding that, yes, you are required to provide the<br>
&gt; source code used to build the compiled binary.<br>
<br>
Agreed. But normally it suffices to point to the place from where one<br>
got the published sources of the free software which one forwards.<br>
E.g. with xorriso releases, you can point to <a href=3D"https://ftp.gnu.org=
/gnu/xorriso/" rel=3D"noreferrer" target=3D"_blank">https://ftp.gnu.org/gnu=
/<wbr>xorriso/</a><br>
and propose to use the tarball with the matching version number.<br>
<br>
The point of OSDev.org wiki is that GRUB is/was around in many versions<br>
which are not based on a GRUB release with tarball at a reliable public URL=
.<br>
<br>
In the case that GRUB stems from a binary distro package, i&#39;d say it<br=
>
suffices to tell the exact name of the package and the URL where the<br>
GRUB packages of that distro can be found. Nevertheless, this raises<br>
the question what to do if the distro vanishes or makes outdated versions<b=
r>
of their packages unavailable.<br>
(Interesting extra question: If you cease offering the binary, how long<br>
=C2=A0are you obliged to still offer the old source ? Endlessly ?)<br>
<br>
In the case of a git based version, one can point to<br>
=C2=A0 <a href=3D"https://savannah.gnu.org/git/?group=3Dgrub" rel=3D"norefe=
rrer" target=3D"_blank">https://savannah.gnu.org/git/?<wbr>group=3Dgrub</a>=
<br>
and give instructions how to obtain the corresponding source from a<br>
particular commit revision.<br>
<br>
Since GRUB on ISO is likely to change hands, we have the situation that<br>
each of the GRUB users of this case has to be aware of the obligations by<b=
r>
GPL, which do not apply to the use case of making the own computer bootable=
.<br>
<br>
I think OSDev.org ideas are too rigid. Best would be if GRUB would help<br>
its ISO producing users to fulfill GPL in a mostly automatic way. At least<=
br>
with released GRUB versions, if it is not possible with versions pulled<br>
from git.<br>
<br>
A clarification on GRUB&#39;s grub-mkrescue documentation page seems necess=
ary.<br>
<br>
<br>
&gt; Where are you distributing your ISO?<br>
<br>
It is not about my use cases but about my standard advice as author of<br>
xorriso to use grub-mkrescue when one starts with developing bootable ISOs.=
<br>
In general, the GPL makes no difference between giving a copy to a friend<b=
r>
or making a business out of it.<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
<br>
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div></div></div>

--f403045dc308c964640558f0ebc6--

