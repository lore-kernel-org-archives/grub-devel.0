Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9XsJ-0002PT-5k
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2014 07:04:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50464)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9XsF-0002Lk-GS
	for grub-devel@gnu.org; Tue, 22 Jul 2014 07:04:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9XsE-0000PU-6O
	for grub-devel@gnu.org; Tue, 22 Jul 2014 07:04:47 -0400
Received: from mail-yk0-x231.google.com ([2607:f8b0:4002:c07::231]:57814)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9XsE-0000PL-1u
	for grub-devel@gnu.org; Tue, 22 Jul 2014 07:04:46 -0400
Received: by mail-yk0-f177.google.com with SMTP id 79so4762674ykr.8
	for <grub-devel@gnu.org>; Tue, 22 Jul 2014 04:04:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=QwSdPQcPYyAQF+UT2cT4vtdVzj2M+D2uzAkFHM3gGj0=;
	b=HdIDHRggW7lRGNX1kZfmrdpdzxCm83PX7j+dHZdAfVpqaDJORhZUxv1UwWvL9w+Lqk
	C7Lsa8KloS56z9LUNk1v/V3ivh/OwygVtiDZs6srF0YPTBZEEs3e+w+wyS0G9nUqQUgB
	LAcvqKhTIweYB21+WLkhAWwZQDuwVNw5yoDDzxwTg+WZtKXWfTCXEgx6COfSaRn8aK+K
	DN9GVT48AKKWW0C69Dl+5gBDdX/hkfyhh8m5ebGErdStM7K3pU0w85EkubtgsEJs02k7
	SeLuCQzHJGX58oCJ3Ft89lZjfOZAyo+My4TOqgc58Rrq8DraxJQd0k3kwS8q0vHDH/4E
	gEHg==
MIME-Version: 1.0
X-Received: by 10.236.142.242 with SMTP id i78mr50922044yhj.17.1406027085632; 
	Tue, 22 Jul 2014 04:04:45 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Tue, 22 Jul 2014 04:04:45 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Tue, 22 Jul 2014 04:04:45 -0700 (PDT)
In-Reply-To: <20140722123703.JXZLR.1048.root@viefep32>
References: <CAKcyEGq4SCY+FgRkiOKXgEy4-4YOcf2SwojQgZZJ21hdeoxEVQ@mail.gmail.com>
	<20140722123703.JXZLR.1048.root@viefep32>
Date: Tue, 22 Jul 2014 13:04:45 +0200
Message-ID: <CAEaD8JP=aDWwzYgNRaeSfO6dn8RjYXAHWFw65c5uPRrmRU=tBw@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf300e526bfbdc2c04fec630c4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::231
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
X-List-Received-Date: Tue, 22 Jul 2014 11:04:49 -0000

--20cf300e526bfbdc2c04fec630c4
Content-Type: text/plain; charset=UTF-8

On 22 Jul 2014 12:37, <tuxracer@hispeed.ch> wrote:
>
> The esentially thing that goes allways forgotten; It gives no way ( or no
really good documentation) , to chainloading iso files. It is a monster, to
extract each live.iso then copy the kernel and the initrd, then find out
the correct parameters and loopmout it. Why not a "real chainload" where it
is possible to only say there is/are my iso/s
There is no such thing as an iso chainload. Clarify your terms.
> Ok os-prober is also "shitty" because it fails in 100%
Os-prober is not even part of grub. The setup recommended by us is in
manual.
> My feeling about grub2 is that it can do extremely a lot of things, but
not one of it, it can do perfect. The ideas behind  all together are very
good, but the way to do it is so complex and bad documented that it is not
really useful. i have allways the feeling one esential principle of
developing  software was going forgotten by the authors of grub2. The
"KISS" is missing
> Keep It Simple and Stupid.
> This is why i use grub1 for rpoductive use, and grub2 allways only to
play a little bit with it, and then find out, it is still not final usable
If you have concrete change proposals tell so.
Also you can use easy configs with grub2, you don't have to use all
features for a simple setup.
>
>
> ---- Ben Hildred <42656e@gmail.com> schrieb:
> > On Mon, Jul 21, 2014 at 3:55 PM, Raif S. Berent <rsb@berentweb.com>
wrote:
> >
> > > <snip>
> > > > The netboot images work just fine. (including live images)
> > > Yes, but this is a "minimal image" as I understand and additional
> > > binaries (for example if you want an lxde desktop) will be downloaded.
> > > That's fine for a single install, but requires re-download of same
> > > packages should one aim to install on several systems.
> > >
> > > yes,but a local repo takes care of that. (and that repo can be the
> > contents of the cd)
> >
> >
> > > If there is one, I have not come across a desktop (gnome/kde/lxde)
live
> > > image+netboot iso file in the repository.
> > >
> > you are right that there are no live+netboot/install images (iso or
other),
> > but since grub has great menu capability, you can offer either
netinstall
> > or live (which can be created from any iso created by debian live by
> > extracting the kernel, initrd, cmdline and rootfs (I have done it with a
> > gparted iso))
> >
> >
> > --
> > --
> > Ben Hildred
> > Automation Support Services
> > 303 815 6721
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--20cf300e526bfbdc2c04fec630c4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 22 Jul 2014 12:37, &lt;<a href=3D"mailto:tuxracer@hispeed.ch">tuxracer@h=
ispeed.ch</a>&gt; wrote:<br>
&gt;<br>
&gt; The esentially thing that goes allways forgotten; It gives no way ( or=
 no really good documentation) , to chainloading iso files. It is a monster=
, to extract each live.iso then copy the kernel and the initrd, then find o=
ut the correct parameters and loopmout it. Why not a &quot;real chainload&q=
uot; where it is possible to only say there is/are my iso/s<br>

There is no such thing as an iso chainload. Clarify your terms.<br>
&gt; Ok os-prober is also &quot;shitty&quot; because it fails in 100%<br>
Os-prober is not even part of grub. The setup recommended by us is in manua=
l.<br>
&gt; My feeling about grub2 is that it can do extremely a lot of things, bu=
t not one of it, it can do perfect. The ideas behind =C2=A0all together are=
 very good, but the way to do it is so complex and bad documented that it i=
s not really useful. i have allways the feeling one esential principle of d=
eveloping =C2=A0software was going forgotten by the authors of grub2. The &=
quot;KISS&quot; is missing<br>

&gt; Keep It Simple and Stupid.<br>
&gt; This is why i use grub1 for rpoductive use, and grub2 allways only to =
play a little bit with it, and then find out, it is still not final usable<=
br>
If you have concrete change proposals tell so.<br>
Also you can use easy configs with grub2, you don&#39;t have to use all fea=
tures for a simple setup.<br>
&gt;<br>
&gt;<br>
&gt; ---- Ben Hildred &lt;<a href=3D"mailto:42656e@gmail.com">42656e@gmail.=
com</a>&gt; schrieb:<br>
&gt; &gt; On Mon, Jul 21, 2014 at 3:55 PM, Raif S. Berent &lt;<a href=3D"ma=
ilto:rsb@berentweb.com">rsb@berentweb.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; &lt;snip&gt;<br>
&gt; &gt; &gt; &gt; The netboot images work just fine. (including live imag=
es)<br>
&gt; &gt; &gt; Yes, but this is a &quot;minimal image&quot; as I understand=
 and additional<br>
&gt; &gt; &gt; binaries (for example if you want an lxde desktop) will be d=
ownloaded.<br>
&gt; &gt; &gt; That&#39;s fine for a single install, but requires re-downlo=
ad of same<br>
&gt; &gt; &gt; packages should one aim to install on several systems.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; yes,but a local repo takes care of that. (and that repo can =
be the<br>
&gt; &gt; contents of the cd)<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; &gt; If there is one, I have not come across a desktop (gnome/kde=
/lxde) live<br>
&gt; &gt; &gt; image+netboot iso file in the repository.<br>
&gt; &gt; &gt;<br>
&gt; &gt; you are right that there are no live+netboot/install images (iso =
or other),<br>
&gt; &gt; but since grub has great menu capability, you can offer either ne=
tinstall<br>
&gt; &gt; or live (which can be created from any iso created by debian live=
 by<br>
&gt; &gt; extracting the kernel, initrd, cmdline and rootfs (I have done it=
 with a<br>
&gt; &gt; gparted iso))<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; --<br>
&gt; &gt; Ben Hildred<br>
&gt; &gt; Automation Support Services<br>
&gt; &gt; 303 815 6721<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--20cf300e526bfbdc2c04fec630c4--

