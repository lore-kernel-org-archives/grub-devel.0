Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wts0l-0007Dn-NX
	for mharc-grub-devel@gnu.org; Mon, 09 Jun 2014 01:20:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54544)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wts0f-0007Dh-Ge
	for grub-devel@gnu.org; Mon, 09 Jun 2014 01:20:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wts0a-000796-EX
	for grub-devel@gnu.org; Mon, 09 Jun 2014 01:20:41 -0400
Received: from mail-ve0-x22d.google.com ([2607:f8b0:400c:c01::22d]:62160)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wts0a-00078y-7D
	for grub-devel@gnu.org; Mon, 09 Jun 2014 01:20:36 -0400
Received: by mail-ve0-f173.google.com with SMTP id db11so567827veb.32
	for <grub-devel@gnu.org>; Sun, 08 Jun 2014 22:20:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=444QB0MenUlL4B2TeddWOJwDnH7cnpdfmCtREnoPVuo=;
	b=AFBzF/h6YwFIju+HG2ksRg5q6PH6NeCtYp5Bpdy7TeluNDo/RXkYamfUf9hT6qFrC4
	XNpRgnJycvbZtGTPLtdgKHA9sGDoAihaWB61H+baK8iVTrUDTD56C5KJ1FyTHSL2RjPJ
	E6YMw5kLCNhD47fmR6TRXtbcgJGPKtoFLbSKI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=444QB0MenUlL4B2TeddWOJwDnH7cnpdfmCtREnoPVuo=;
	b=FRsgQ8ILZKz78KjKpGN0NHr95KWGyRNDnSZdXLIID/7cAZYs22mnRdyql4yL/ODQMw
	RCej9mI+o/vEit7DzYlHb/Cx2prOzML/V8Y4176SqVjfE75BeSAideAmTCXINotbtqDe
	A19Xwp4uslq8JzRZBkMSq0r6elTTKOtaFuM2Z1uji3yAr1ceuTxQKFYnj1cSFBNXvXmm
	mHB0K5Ry0z/qK3TRGR+4rGvohLkPJfuA8N5tk9rowiyygxfjpp2VX/ChjQI8MMIc5tEf
	z9SmIY6KIldaZiPsOtBDaELAmkYw7mCmimjE+XaFtLPufHpFAuXcq3sJ5rX78cyLheYV
	+Diw==
X-Gm-Message-State: ALoCoQkuBUqIyGX2rEN6lN3NdK1+BODrLFrRQeMqNwnXJfkpcNKqfKcFXywHL8CMgHROzxZU8RPy
X-Received: by 10.52.243.225 with SMTP id xb1mr19892661vdc.36.1402291235526;
	Sun, 08 Jun 2014 22:20:35 -0700 (PDT)
Received: from mail-ve0-f178.google.com (mail-ve0-f178.google.com
	[209.85.128.178])
	by mx.google.com with ESMTPSA id ij2sm33672305vdb.2.2014.06.08.22.20.35
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 08 Jun 2014 22:20:35 -0700 (PDT)
Received: by mail-ve0-f178.google.com with SMTP id sa20so6072943veb.9
	for <grub-devel@gnu.org>; Sun, 08 Jun 2014 22:20:35 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.58.46.141 with SMTP id v13mr24191744vem.18.1402291235070;
	Sun, 08 Jun 2014 22:20:35 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sun, 8 Jun 2014 22:20:35 -0700 (PDT)
X-Originating-IP: [83.66.210.173]
In-Reply-To: <20140608092200.55f3c290@opensuse.site>
References: <CAPSTsksdDeQd9MCvZkorguiZifdy0CL3Bnisp=rxN87uO=Fp8g@mail.gmail.com>
	<20140608092200.55f3c290@opensuse.site>
Date: Mon, 9 Jun 2014 08:20:35 +0300
Message-ID: <CAPSTsksFgcqFepLAzw0HRd2GYHcZK9Jcf8w80Woh64d26dQpVQ@mail.gmail.com>
Subject: Re: PXE-Grub has no menu - File not found
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=089e01229e1af03b9904fb605e62
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 09 Jun 2014 05:20:46 -0000

--089e01229e1af03b9904fb605e62
Content-Type: text/plain; charset=UTF-8

Hi Andrey,

Hard to tell without knowing what previous version was. I'm afraid in
> this case your only possibility is to bisect (man git-bisect) to find
> commit that broke things.
>

I went all the way back to Jan 2014 to find a working build as starting
point (git branch <name> && git reset --hard <rev>). None of them worked.
The last working Grub binary was from mid-March (I can tell from the folder
creation dates on the system).

I had also been forced to switch from Grub to BTX on the main system about
a month ago, because Grub was not able to boot my ZFS system (I had to go
through a complex rescue).

It makes me wonder whether there is some error injected into the Grub
compile by FreeBSD-11? Does not make much sense, but I thought it might be
worth considering. Are there any compile flags worth trying?

MESSAGE FROM "./autogen.sh USE_GCC=any --disable-efiemu"
/usr/local/share/aclocal/path_dps.m4:202: warning: underquoted definition
of AC_PATH
_GNUSTEP
/usr/local/share/aclocal/path_dps.m4:202:   run info Automake 'Extending
aclocal'
/usr/local/share/aclocal/path_dps.m4:202:   or see
http://www.gnu.org/software/autom
/automake.html#Extending-aclocal
autoreconf-2.69: configure.ac: tracing
autoreconf-2.69: configure.ac: AM_GNU_GETTEXT is used, but not
AM_GNU_GETTEXT_VERSIO
autoreconf-2.69: configure.ac: not using Libtool

RESULT OF "./configure USE_GCC=any --disable-efiemu"
GRUB2 will be compiled with following components:
Platform: i386-pc
With devmapper support: No (need libdevmapper header)
With memory debugging: No
With disk cache statistics: No
With boot time statistics: No
efiemu runtime: No (explicitly disabled)
grub-mkfont: Yes
grub-mount: No (need FUSE library)
starfield theme: No (No DejaVu found)
With libzfs support: No (need zfs library)
Build-time grub-mkfont: No (no fonts)
Without unifont (no build-time grub-mkfont)
With liblzma from -llzma (support for XZ-compressed mips images)

Then gmake runs and completes without error.

--089e01229e1af03b9904fb605e62
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Andrey,</div><br><div class=3D"gmail_extra"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);bord=
er-left-style:solid;padding-left:1ex">

<div><div><span style=3D"color:rgb(34,34,34)">Hard to tell without knowing =
what previous version was. I&#39;m afraid in</span><br></div></div>
this case your only possibility is to bisect (man git-bisect) to find<br>
commit that broke things.<br>
</blockquote></div><br>I went all the way back to Jan 2014 to find a workin=
g build as=C2=A0starting point (git branch &lt;name&gt; &amp;&amp; git rese=
t --hard &lt;rev&gt;). None of them worked. The last working Grub binary wa=
s from mid-March (I can tell from the folder creation dates on the system).=
</div>
<div class=3D"gmail_extra"><br>
</div><div class=3D"gmail_extra">I had also been forced to switch from Grub=
 to BTX on the main system about a month ago, because Grub was not able to =
boot my ZFS system (I had to go through a complex rescue).</div><div class=
=3D"gmail_extra">

<br clear=3D"all"><div>It makes me wonder whether there is some error injec=
ted into the Grub compile by FreeBSD-11? Does not make much sense, but I th=
ought it might be worth considering. Are there any compile flags worth tryi=
ng?</div>
<div><br></div><div><div>MESSAGE FROM &quot;./autogen.sh USE_GCC=3Dany --di=
sable-efiemu&quot;</div><div>/usr/local/share/aclocal/path_dps.m4:202: warn=
ing: underquoted definition of AC_PATH</div><div>_GNUSTEP</div><div>/usr/lo=
cal/share/aclocal/path_dps.m4:202: =C2=A0 run info Automake &#39;Extending =
aclocal&#39;</div>
<div>/usr/local/share/aclocal/path_dps.m4:202: =C2=A0 or see <a href=3D"htt=
p://www.gnu.org/software/autom">http://www.gnu.org/software/autom</a></div>=
<div>/automake.html#Extending-aclocal</div><div>autoreconf-2.69: <a href=3D=
"http://configure.ac">configure.ac</a>: tracing</div>
<div>autoreconf-2.69: <a href=3D"http://configure.ac">configure.ac</a>: AM_=
GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSIO</div><div>autoreconf-2.6=
9: <a href=3D"http://configure.ac">configure.ac</a>: not using Libtool</div=
>
<div><br></div><div>RESULT OF &quot;./configure USE_GCC=3Dany --disable-efi=
emu&quot;</div><div>GRUB2 will be compiled with following components:</div>=
<div>Platform: i386-pc</div><div>With devmapper support: No (need libdevmap=
per header)</div>
<div>With memory debugging: No</div><div>With disk cache statistics: No</di=
v><div>With boot time statistics: No</div><div>efiemu runtime: No (explicit=
ly disabled)</div><div>grub-mkfont: Yes</div><div>grub-mount: No (need FUSE=
 library)</div>
<div>starfield theme: No (No DejaVu found)</div><div>With libzfs support: N=
o (need zfs library)</div><div>Build-time grub-mkfont: No (no fonts)</div><=
div>Without unifont (no build-time grub-mkfont)</div><div>With liblzma from=
 -llzma (support for XZ-compressed mips images)</div>
<div><br></div><div>Then gmake runs and completes without error.</div><div>=
<br></div>
</div>
</div></div>

--089e01229e1af03b9904fb605e62--

