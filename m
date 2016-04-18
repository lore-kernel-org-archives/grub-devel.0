Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as0hT-0004fF-JL
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 00:22:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41457)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0hQ-0004UY-AD
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:22:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0hP-00036x-3l
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:22:12 -0400
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:37450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0hO-00036t-PQ
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:22:11 -0400
Received: by mail-wm0-x230.google.com with SMTP id n3so105595073wmn.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 21:22:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:cc;
	bh=4pbmjygGX9Ix4Gq6vvDuyzDGVTApl6hB3sV41ynYXYI=;
	b=neXaykfNLNuctk4jkL9sDp2MEzAa1GKaSwpXWtPIsmM4WXa96Dh1piTRsyD9s2wdiO
	LZnxRPh6+3jeCwHOgiPPCcrjbV1nq/+NYBD89VNMzeIfAAEEl7ImUi/3avd4ECY8KwQ/
	ZHB2Wqy8/kVUEimQI9fDb7Zlhc0mTgvsPEI9K2e3DdfA9PuBlNXNR3R/ZSi02KZf3mxJ
	SGcH/VQmI3FJEi3Iq9GCNzRFGlZg8CGjzetnroX1CBEw7yu/QZH+zSZOdDNNcMIPbr3D
	bf4/OW1pwcnwf4mZ5Yup7EbFUTY7yDhPW9ethFkuQs93CsS2i/uLGFILECJPHjN/j9rp
	UPDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to:cc;
	bh=4pbmjygGX9Ix4Gq6vvDuyzDGVTApl6hB3sV41ynYXYI=;
	b=WX0kdQ0Kln4Hbzj85OctGmdde95HS7wFnq36XsE7GJgHbAuz5j62FhgHAmnB+DAdxU
	cqs+5+CFLH5GVTl0SPW30EICtOTsUDrQZKKJxHbelknvY6awPTVvOQCJFMSslapTUCt+
	yY1Oedx79xeTZ3mOwlD3AQxnGXkXszPkgw9Cxj5OSXQUblxbmPPFgoaq+9V0N1bztA1d
	kv/r4lNLbLj1Db/iITm3I/3psrdjvGXCJ6OQWHgN6acxIB55uR2Ga08apEumSDK/O432
	n00dp/b9rQVdoU1VIMxobdC5NO8IOLGFyTWY7uamHj/NFXssdhIgQKhSLZ3J2udwLu65
	I5jA==
X-Gm-Message-State: AOPr4FXgpDs5hCHWQny1QFqUSO/W1den5blQgQxHr7Np9Dd7wla2XenjrvXFkvWL5UxJ0xGh4fxaycBGJGAcZA==
MIME-Version: 1.0
X-Received: by 10.28.11.133 with SMTP id 127mr16822504wml.32.1460953330225;
	Sun, 17 Apr 2016 21:22:10 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Sun, 17 Apr 2016 21:22:10 -0700 (PDT)
Date: Mon, 18 Apr 2016 06:22:10 +0200
Message-ID: <CAEaD8JNMkst6sOsk3YQZ39QVHyiwvqs9F8gCqBqn9rWtAokxnQ@mail.gmail.com>
Subject: btrfs subvolumes [was Re: Bugs and tasks for 2.02[~rc1] ]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>
Content-Type: multipart/alternative; boundary=001a114422bc4818df0530bab4f4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Mon, 18 Apr 2016 04:22:13 -0000

--001a114422bc4818df0530bab4f4
Content-Type: text/plain; charset=UTF-8

On Wednesday, April 13, 2016, Olaf Hering <olaf@aepfle.de> wrote:

> On Fri, Mar 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > On Wednesday, March 9, 2016, Olaf Hering <olaf@aepfle.de <javascript:;>>
> wrote:
> >     On Wed, Mar 02, Vladimir 'phcoder' Serbinenko wrote:
> >     > I would like to come up with a complete list of 2.02 blockers in
> one week
> >     > time, so that we can have a reasonable timeline
> >     Did anyone took the time to fix btrfs support (convert it from
> handling
> >     btrfs as filesystem into that what it really is: a container of
> >     subvolumes)?
> > What is the problem with current approach? subvolume is little more than
> a
> > directory from a point of view of read-only implementation
>
> A root filesystem in a subvolume is kind of a chroot. For example
> grub.cfg within that subvolume references /boot/initrd. But upstream
> grub can not use such grub.cfg via 'configfile ($root)$subvol/grub.cfg'
> because the referenced path '/boot/initrd' does not take the subvolume
> path into account.  This breaks at least in pvgrub, and makes testing
> upstream grub with SLE12 or Leap impossible.
>
> Why does it break pvgrub? Both grub on BIOS and xen use the same
convention

> The changes made by SUSE tweak grub2 enough to take subvolumes into
> account. Not sure why these changes are missing upstream.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a114422bc4818df0530bab4f4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, April 13, 2016, Olaf Hering &lt;<a href=3D"mailto:ola=
f@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">On Fri, Mar 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; On Wednesday, March 9, 2016, Olaf Hering &lt;<a href=3D"javascript:;" =
onclick=3D"_e(event, &#39;cvml&#39;, &#39;olaf@aepfle.de&#39;)">olaf@aepfle=
.de</a>&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0On Wed, Mar 02, Vladimir &#39;phcoder&#39; Serbinen=
ko wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; I would like to come up with a complete list o=
f 2.02 blockers in one week<br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; time, so that we can have a reasonable timelin=
e<br>
&gt;=C2=A0 =C2=A0 =C2=A0Did anyone took the time to fix btrfs support (conv=
ert it from handling<br>
&gt;=C2=A0 =C2=A0 =C2=A0btrfs as filesystem into that what it really is: a =
container of<br>
&gt;=C2=A0 =C2=A0 =C2=A0subvolumes)?<br>
&gt; What is the problem with current approach? subvolume is little more th=
an a<br>
&gt; directory from a point of view of read-only implementation=C2=A0<br>
<br>
A root filesystem in a subvolume is kind of a chroot. For example<br>
grub.cfg within that subvolume references /boot/initrd. But upstream<br>
grub can not use such grub.cfg via &#39;configfile ($root)$subvol/grub.cfg&=
#39;<br>
because the referenced path &#39;/boot/initrd&#39; does not take the subvol=
ume<br>
path into account.=C2=A0 This breaks at least in pvgrub, and makes testing<=
br>
upstream grub with SLE12 or Leap impossible.<br>
<br></blockquote><div>Why does it break pvgrub? Both grub on BIOS and xen u=
se the same convention=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
The changes made by SUSE tweak grub2 enough to take subvolumes into<br>
account. Not sure why these changes are missing upstream.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a114422bc4818df0530bab4f4--

