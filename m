Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrnDO-0003uU-Pb
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 08:53:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58337)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnDK-0003mO-KR
	for grub-devel@gnu.org; Mon, 11 May 2015 08:53:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnDJ-0004fC-7l
	for grub-devel@gnu.org; Mon, 11 May 2015 08:53:42 -0400
Received: from mail-wg0-x233.google.com ([2a00:1450:400c:c00::233]:32990)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnDI-0004f6-WD
	for grub-devel@gnu.org; Mon, 11 May 2015 08:53:41 -0400
Received: by wgin8 with SMTP id n8so127249164wgi.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 05:53:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=gxtHhNnRV+rbX4UxppoHSwugvOkjL9d90eklkN6Fq8M=;
	b=T5/uFR/AclH8uKwgAcC6wYqr2XXE8Dz/ASF/wlU08EwifdmPSfe0G7HzWdaUlfkMGV
	XQYQN5HX9UFCKE/zzkickfFsX39JXYKH58k6+jx/W9AAibzp982RWvWNGd0KLutPjVbL
	eQJWLFeUtgQPp/5vzjwHXBOyG6DDjwr91YDMnh9ECiGPDGnIQuqw9e/f6GFBkRzWhS2z
	tCDqot5rnD3lirNS0q8tY1LmvXd1B28tT4NN58OzqtOmEsQKvc/dxi2I/TBY63wZ8s4i
	akrKKtUtXwlOJTRqxWSBZ/lQhWAZ/9EEyTtqKeAQ6yjnKOj8wm6E5frB+YtJiaVjrHLn
	kO7w==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr19583262wjq.81.1431348820286;
	Mon, 11 May 2015 05:53:40 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:53:40 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:53:40 -0700 (PDT)
In-Reply-To: <20150511121554.GA3180@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
Date: Mon, 11 May 2015 14:53:40 +0200
Message-ID: <CAEaD8JO=Pi3abMUBPUHa8=KcYbaHOAXRX7m5fowOLE2pzoaFWw@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737aefbb9100515cddd9d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::233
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
X-List-Received-Date: Mon, 11 May 2015 12:53:44 -0000

--047d7b8737aefbb9100515cddd9d
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 2:16 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Andrei Borzenkov wrote:
>
> > Either by allowing ${grub.arg.XXX} (not sure if current grammar accepts
> > it) or by adding getarg command, something like
> >
> > getarg --name debug --set debug
>
> What would such format buy us?
>
> > You do not control what arguments grub gets - end use (admin) controls
> > it. You cannot force end user to actually strictly comply with what you
> > expect. As example, grub.cfg you recently submitted has
> >
> > if [ -n "hddev" ]
> >
> > without initializing it first. So administrator setting this variable
> > will unintentionally change behavior of script.
>
> That should have been hdcfg of hddev, thanks for spotting it.
>
> The use of uninitialized vars has to be caught by the script author no?
It never works this way
> Code like that is valid IMO:
>
> set localvar=""
> if [ -n "${whatever}" ];then
>   echo "do whatever implies"
>   set localvar="val"
> fi
> if [ -n "${localvar}" ];then
>   echo "do whatever local things"
> fi
>
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7b8737aefbb9100515cddd9d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 11, 2015 2:16 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Andrei Borzenkov wrote:<br>
&gt;<br>
&gt; &gt; Either by allowing ${grub.arg.XXX} (not sure if current grammar a=
ccepts<br>
&gt; &gt; it) or by adding getarg command, something like<br>
&gt; &gt;<br>
&gt; &gt; getarg --name debug --set debug<br>
&gt;<br>
&gt; What would such format buy us?<br>
&gt;<br>
&gt; &gt; You do not control what arguments grub gets - end use (admin) con=
trols<br>
&gt; &gt; it. You cannot force end user to actually strictly comply with wh=
at you<br>
&gt; &gt; expect. As example, grub.cfg you recently submitted has<br>
&gt; &gt;<br>
&gt; &gt; if [ -n &quot;hddev&quot; ]<br>
&gt; &gt;<br>
&gt; &gt; without initializing it first. So administrator setting this vari=
able<br>
&gt; &gt; will unintentionally change behavior of script.<br>
&gt;<br>
&gt; That should have been hdcfg of hddev, thanks for spotting it.<br>
&gt;<br>
&gt; The use of uninitialized vars has to be caught by the script author no=
?<br>
It never works this way<br>
&gt; Code like that is valid IMO:<br>
&gt;<br>
&gt; set localvar=3D&quot;&quot;<br>
&gt; if [ -n &quot;${whatever}&quot; ];then<br>
&gt; =C2=A0 echo &quot;do whatever implies&quot;<br>
&gt; =C2=A0 set localvar=3D&quot;val&quot;<br>
&gt; fi<br>
&gt; if [ -n &quot;${localvar}&quot; ];then<br>
&gt; =C2=A0 echo &quot;do whatever local things&quot;<br>
&gt; fi<br>
&gt;<br>
&gt;<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7b8737aefbb9100515cddd9d--

