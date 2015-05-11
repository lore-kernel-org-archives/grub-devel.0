Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrnzM-0006vx-Nt
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 09:43:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnzI-0006nn-8O
	for grub-devel@gnu.org; Mon, 11 May 2015 09:43:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnzG-0002A7-Tj
	for grub-devel@gnu.org; Mon, 11 May 2015 09:43:16 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:37338)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnzG-00029j-NJ
	for grub-devel@gnu.org; Mon, 11 May 2015 09:43:14 -0400
Received: by widdi4 with SMTP id di4so96941852wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 06:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=zxKpm/Qgma9u6NdLimOoTF04PaPluCjmYd+ihlXbF3g=;
	b=k1K5DGBhvB43xbekm1ChmypZmS8YMvj5klKmVyHwPR++ASge/MNouE8iSKur88q1MH
	4ijuBLUKQZgfJXVQHyMldt5nRUJ3QMOtHRfjpLoz9YT1GmlpE8c6iT5EQcm06xZFDAFk
	HViAgretrrePlfSqNDdT3B9Voz03nylfqmqYJBd7l1Ot6oDlCr49K1tRkRPNUbUdCrnY
	BQ4vogNq80gzMd7oKNC32IPmcSnto6REpaSgT6aYPllyPNc84EwGs9KJ9UkjnC9CNWM/
	H3zQ5GpPZj/jR9nXt1Z0HpeytVqq36Cb3EFz4bFGJYz9oqGJ17d36H5nh9bHJGuuUfA0
	cvow==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr19976899wjq.81.1431351794037;
	Mon, 11 May 2015 06:43:14 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 06:43:13 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 06:43:13 -0700 (PDT)
In-Reply-To: <20150511133402.GA3366@aepfle.de>
References: <20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
	<CAEaD8JO=Pi3abMUBPUHa8=KcYbaHOAXRX7m5fowOLE2pzoaFWw@mail.gmail.com>
	<20150511133402.GA3366@aepfle.de>
Date: Mon, 11 May 2015 15:43:13 +0200
Message-ID: <CAEaD8JP_r+-PQqGkmM=UgucEmJ6Zqawwts54t4HoB_bwUcDN+A@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737ae3b78010515ce8fed
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Mon, 11 May 2015 13:43:18 -0000

--047d7b8737ae3b78010515ce8fed
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 3:34 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > On May 11, 2015 2:16 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > > The use of uninitialized vars has to be caught by the script author
no?
> > It never works this way
>
> So? How does it work then? Because thats what I will propose to my
> package maintainer later this week...
>
Never rely on people checking their scripts for anything. If you can make
introducing bugs into scripts by adding prefix then do so. I fail to
understand your stubbornness for a bad design
> Olaf
>
> > > Code like that is valid IMO:
> > >
> > > set localvar=""
> > > if [ -n "${whatever}" ];then
> > >   echo "do whatever implies"
> > >   set localvar="val"
> > > fi
> > > if [ -n "${localvar}" ];then
> > >   echo "do whatever local things"
> > > fi
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7b8737ae3b78010515ce8fed
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 11, 2015 3:34 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt; On May 11, 2015 2:16 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"m=
ailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; The use of uninitialized vars has to be caught by the script=
 author no?<br>
&gt; &gt; It never works this way<br>
&gt;<br>
&gt; So? How does it work then? Because thats what I will propose to my<br>
&gt; package maintainer later this week...<br>
&gt;<br>
Never rely on people checking their scripts for anything. If you can make i=
ntroducing bugs into scripts by adding prefix then do so. I fail to underst=
and your stubbornness for a bad design<br>
&gt; Olaf<br>
&gt;<br>
&gt; &gt; &gt; Code like that is valid IMO:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; set localvar=3D&quot;&quot;<br>
&gt; &gt; &gt; if [ -n &quot;${whatever}&quot; ];then<br>
&gt; &gt; &gt; =C2=A0 echo &quot;do whatever implies&quot;<br>
&gt; &gt; &gt; =C2=A0 set localvar=3D&quot;val&quot;<br>
&gt; &gt; &gt; fi<br>
&gt; &gt; &gt; if [ -n &quot;${localvar}&quot; ];then<br>
&gt; &gt; &gt; =C2=A0 echo &quot;do whatever local things&quot;<br>
&gt; &gt; &gt; fi<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7b8737ae3b78010515ce8fed--

