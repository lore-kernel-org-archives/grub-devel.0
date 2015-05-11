Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrrFd-0001Do-QD
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 13:12:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46495)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrrFV-0000xi-Ao
	for grub-devel@gnu.org; Mon, 11 May 2015 13:12:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrrFR-0005Ov-0B
	for grub-devel@gnu.org; Mon, 11 May 2015 13:12:13 -0400
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:37804)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrrFQ-0005Oc-LN
	for grub-devel@gnu.org; Mon, 11 May 2015 13:12:08 -0400
Received: by widdi4 with SMTP id di4so104743972wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 10:12:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=L7gek3AjBsQjsAUP2u3lAVCQD82eZn6MgH+ieApT+b0=;
	b=KdwZy5ipWz+ZbqLZgPhhtVaNY2shF9yGFfUzmBpFAMljdVJ8g6eoRx81MqlMoVK6NX
	xi8DivBuD2Y/EBFiiYTvu5a6ffHk5ISP2ZfbL6Tb/D4T8p34dxTaI7ryMHtmHarH/CwO
	OtZzpe1x5dzRqMF9/yrGaiHy3RhsGIslAO806kdlqdsYDeKoHJnZwB6lTe+WsWehPsui
	kIwn4e5UBTQsWIwyn9x1b1jMMJhknkYVobvRkkYRmvlIQpAQFb8OL1Scj1edQHPVCGjI
	7xX49ct7WwwT/oPk6oTaTeE9OisHKz7oB9EIxVZoRvqjb0vVuv7iPgq8d5T0cMNLHF7m
	IkRw==
MIME-Version: 1.0
X-Received: by 10.194.77.205 with SMTP id u13mr21854049wjw.48.1431364328107;
	Mon, 11 May 2015 10:12:08 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 10:12:08 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 10:12:08 -0700 (PDT)
In-Reply-To: <20150511170809.GA28276@aepfle.de>
References: <20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
	<20150511195314.0b9ae949@opensuse.site>
	<20150511170809.GA28276@aepfle.de>
Date: Mon, 11 May 2015 19:12:08 +0200
Message-ID: <CAEaD8JPB+S39RduXVv-bRhbDOnkhrx-h5cdJDDUL7ApMp9Tumw@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcedb65231e80515d17aa7
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 11 May 2015 17:12:20 -0000

--047d7bfcedb65231e80515d17aa7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On May 11, 2015 7:08 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Andrei Borzenkov wrote:
>
> > =D0=92 Mon, 11 May 2015 14:15:54 +0200
> > Olaf Hering <olaf@aepfle.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> > > On Mon, May 11, Andrei Borzenkov wrote:
> > >
> > > > Either by allowing ${grub.arg.XXX} (not sure if current grammar
accepts
> > > > it) or by adding getarg command, something like
> > > >
> > > > getarg --name debug --set debug
> > >
> > > What would such format buy us?
> >
> > Make it possible for you, as script author, have control over which
> > arguments and how are used.
>
> 'if [ -n "${name}" ]' is simpler than
> 'getarg --name name --set name;if [ -n "${name}"]'.
> Not sure if 'if $cmd' is supposed to work, but either way your proposal
> looks strange.
>
> And regarding $debug itself, with my change its set very early before
> any script runs. Perhaps that is useful to debug early issues.
>
Even if it is, it shouldn't be a side effect of bad design
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bfcedb65231e80515d17aa7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 11, 2015 7:08 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Andrei Borzenkov wrote:<br>
&gt;<br>
&gt; &gt; =D0=92 Mon, 11 May 2015 14:15:54 +0200<br>
&gt; &gt; Olaf Hering &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de<=
/a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;<br>
&gt; &gt; &gt; On Mon, May 11, Andrei Borzenkov wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Either by allowing ${grub.arg.XXX} (not sure if current=
 grammar accepts<br>
&gt; &gt; &gt; &gt; it) or by adding getarg command, something like<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; getarg --name debug --set debug<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; What would such format buy us?<br>
&gt; &gt;<br>
&gt; &gt; Make it possible for you, as script author, have control over whi=
ch<br>
&gt; &gt; arguments and how are used.<br>
&gt;<br>
&gt; &#39;if [ -n &quot;${name}&quot; ]&#39; is simpler than<br>
&gt; &#39;getarg --name name --set name;if [ -n &quot;${name}&quot;]&#39;.<=
br>
&gt; Not sure if &#39;if $cmd&#39; is supposed to work, but either way your=
 proposal<br>
&gt; looks strange.<br>
&gt;<br>
&gt; And regarding $debug itself, with my change its set very early before<=
br>
&gt; any script runs. Perhaps that is useful to debug early issues.<br>
&gt;<br>
Even if it is, it shouldn&#39;t be a side effect of bad design<br>
&gt;<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bfcedb65231e80515d17aa7--

