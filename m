Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X4heh-0002o4-MA
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2014 22:30:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56915)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X4heb-0002ll-Sf
	for grub-devel@gnu.org; Tue, 08 Jul 2014 22:30:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X4hea-00030n-OC
	for grub-devel@gnu.org; Tue, 08 Jul 2014 22:30:41 -0400
Received: from mail-oa0-x22c.google.com ([2607:f8b0:4003:c02::22c]:44007)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X4hea-00030f-IQ
	for grub-devel@gnu.org; Tue, 08 Jul 2014 22:30:40 -0400
Received: by mail-oa0-f44.google.com with SMTP id i7so7404938oag.17
	for <grub-devel@gnu.org>; Tue, 08 Jul 2014 19:30:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=UlMui3UaBUs5T9Xqd67ANSZ6mWuIcHx6YPNbW3r6B8I=;
	b=G80IQWbYsItIxDj+QRIh0Czg4rRc6uJX6tkNrP+cO+uocfoSyefwKfwaMbUk0cX1Rl
	MQ+r+bEMGF/mOCdqwwvXuPz2HMvrnP3y7alszGqu65E91pAzjoeVHi5JzK3esI7jhcsq
	AVw/NtU+aOzBN9M/EGRCFEFc4dwRiPWbtAptVJr+KFIlevygM02dmMWI5NAlAMZJME6P
	28v53QhbWL/7f2vU7KRldZIz4z9g5wRoiNLoM9pMKVZ6oKYtBgzEFDJzJYh1ccx0i4oR
	V0Yw1MjfjXsjq/I6bm+A2zCZ2QftvN4Z+EKZugYeK0yHP37N9jtgHLfQYmJ+hbJbUwTL
	ctYA==
MIME-Version: 1.0
X-Received: by 10.60.74.103 with SMTP id s7mr15984482oev.82.1404873039133;
	Tue, 08 Jul 2014 19:30:39 -0700 (PDT)
Received: by 10.182.234.98 with HTTP; Tue, 8 Jul 2014 19:30:39 -0700 (PDT)
In-Reply-To: <20140709062212.7ad32f73@opensuse.site>
References: <1404868498651.21342@hyvesolutions.com>
	<20140709062212.7ad32f73@opensuse.site>
Date: Tue, 8 Jul 2014 22:30:39 -0400
Message-ID: <CAKCeAn8pyoGhGtp7aJY0G-fzhbAVzZpRu9AvwrJ8-k6bJHuPDw@mail.gmail.com>
Subject: Re: Accessing UEFI variables from GRUB
From: SevenBits <sevenbitstech@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1134cd0473c96a04fdb97ea6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22c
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
X-List-Received-Date: Wed, 09 Jul 2014 02:30:43 -0000

--001a1134cd0473c96a04fdb97ea6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, July 8, 2014, Andrey Borzenkov <arvidjaar@gmail.com> wrote:

> =D0=92 Wed, 9 Jul 2014 01:14:58 +0000
> Michael Mohr <michaelmohr@hyvesolutions.com <javascript:;>> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
>
> > Good evening;
> >
> > Is it possible to read EFI variables from grub-efi (i.e. grubx64.efi)
> via the configuration file?  I would like to change the behavior of a
> server (i.e. boot order, kernel options, etc) based on one or more
> variables from EFI.
> >
>
> No, it is not implemented so far.


On the subject, I wrote a patch to allow this specific feature several
months ago, but it was rejected by Vladimir because it lacked some features
the maintainers deemed desirable. Depending on your specific needs, it may
suffice; I would be happy to send the patch to you. It should work on the
latest GRUB 2.02 beta.

I am considering re-implementing this feature with a new patch, but have
not had the time. I would be happy to resume work if anyone is interested.


>
> _______________________________________________
> Help-grub mailing list
> Help-grub@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/help-grub
>

--001a1134cd0473c96a04fdb97ea6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, July 8, 2014, Andrey Borzenkov &lt;<a href=3D"mailto:arvidjaar@=
gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
=D0=92 Wed, 9 Jul 2014 01:14:58 +0000<br>
Michael Mohr &lt;<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#3=
9;, &#39;michaelmohr@hyvesolutions.com&#39;)">michaelmohr@hyvesolutions.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Good evening;<br>
&gt;<br>
&gt; Is it possible to read EFI variables from grub-efi (i.e. grubx64.efi) =
via the configuration file? =C2=A0I would like to change the behavior of a =
server (i.e. boot order, kernel options, etc) based on one or more variable=
s from EFI.<br>

&gt;<br>
<br>
No, it is not implemented so far.</blockquote><div><br></div><div>On the su=
bject, I wrote a patch to allow this specific feature several months ago, b=
ut it was rejected by Vladimir because it lacked some features the maintain=
ers deemed desirable. Depending on your specific needs, it may suffice; I w=
ould be happy to send the patch to you. It should work on the latest GRUB 2=
.02 beta.</div>
<div><br></div><div>I am considering re-implementing this feature with a ne=
w patch, but have not had the time. I would be happy to resume work if anyo=
ne is interested.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

<br>
_______________________________________________<br>
Help-grub mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Help-gru=
b@gnu.org&#39;)">Help-grub@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" target=3D"_bla=
nk">https://lists.gnu.org/mailman/listinfo/help-grub</a><br>
</blockquote>

--001a1134cd0473c96a04fdb97ea6--

