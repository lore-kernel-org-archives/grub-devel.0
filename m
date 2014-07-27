Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XBSuH-00061C-Fn
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2014 14:10:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54552)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XBSuF-00060e-5n
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:10:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XBSuE-0004HD-4A
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:10:47 -0400
Received: from mail-yk0-x22a.google.com ([2607:f8b0:4002:c07::22a]:46580)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XBSuD-0004H2-Vq
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:10:46 -0400
Received: by mail-yk0-f170.google.com with SMTP id 9so4197969ykp.29
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 11:10:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=eQc8lMW13XKmiArrw5yxbKMPYqVqSSVwCpKlyOClEqg=;
	b=v7mPBmNXnKbl+RG2L6OLPB1sTYb3THrjSwmmzdhlva8FC+FNOJmTlLiCKGsJMHpJ/E
	d3IHMToa8PHyrltqxjV2AP3iWdQBMjJSQ7dOM41/bZ+XfaMtTsIo2m17aGiAChyNOSuP
	ebg+bVZQGrefmxwfXu2/EPbpZ9kMJ1K5BzU6M/u/H0wF4QZ1i2oz9EkwAgdlkw8nBwkJ
	8hQptS+KwhEnGsYzsKVpD+8efC6Hs00HL2EB4fql3daSCmShHxGA8rSboULODcwRpRPJ
	jqUbbRZGCabvH+vMROOYAycXrvHxGIuc29WYKdfLxoXZNjbfRt3l9T4j69vun+51vHIx
	MRlQ==
MIME-Version: 1.0
X-Received: by 10.236.101.42 with SMTP id a30mr4749798yhg.144.1406484645428;
	Sun, 27 Jul 2014 11:10:45 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Sun, 27 Jul 2014 11:10:45 -0700 (PDT)
Received: by 10.170.92.85 with HTTP; Sun, 27 Jul 2014 11:10:45 -0700 (PDT)
In-Reply-To: <CAJ0EP40S=pWoBqmuzbv5t3V_qDOarbchBBMSqwFp7YOB_p0z3Q@mail.gmail.com>
References: <20140403220112.3741074b@opensuse.site>
	<53CF6732.4030500@gmail.com>
	<CAJ0EP40S=pWoBqmuzbv5t3V_qDOarbchBBMSqwFp7YOB_p0z3Q@mail.gmail.com>
Date: Sun, 27 Jul 2014 20:10:45 +0200
Message-ID: <CAEaD8JM2BBM1_mbPSzEPLmzX2cP7NnGoOXfJtbp_K6D2psNQ0A@mail.gmail.com>
Subject: Re: HOST_* flags are not used by gnulib
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf300e51d5ac446804ff30b94c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22a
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
X-List-Received-Date: Sun, 27 Jul 2014 18:10:48 -0000

--20cf300e51d5ac446804ff30b94c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27 Jul 2014 20:07, "Mike Gilbert" <floppym@gentoo.org> wrote:
>
> On Wed, Jul 23, 2014 at 3:41 AM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
> <phcoder@gmail.com> wrote:
> > On 03.04.2014 20:01, Andrey Borzenkov wrote:
> >> I noticed that host flags are not propagated to gnulib. This does not
> >> feel right; in particular I noticed it because attempt to enable
> >> debugging for host tools (HOST_CFLAGS=3D-g) did not work for gnulib
files.
> >>
> > It should be just CFLAGS (refer to INSTALL)
>
> Last I checked, CFLAGS ends up getting used for both host utilities
> and at least some of the target/boot code. That might be a bug in the
> build system.
>
>
CFLAGS is used as default for TARGET_CFLAGS. If it happens in another
context it's most likely a bug. Can you provide more details?
_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--20cf300e51d5ac446804ff30b94c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 27 Jul 2014 20:07, &quot;Mike Gilbert&quot; &lt;<a href=3D"mailto:floppy=
m@gentoo.org">floppym@gentoo.org</a>&gt; wrote:<br>
&gt;<br>
&gt; On Wed, Jul 23, 2014 at 3:41 AM, Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt; On 03.04.2014 20:01, Andrey Borzenkov wrote:<br>
&gt; &gt;&gt; I noticed that host flags are not propagated to gnulib. This =
does not<br>
&gt; &gt;&gt; feel right; in particular I noticed it because attempt to ena=
ble<br>
&gt; &gt;&gt; debugging for host tools (HOST_CFLAGS=3D-g) did not work for =
gnulib files.<br>
&gt; &gt;&gt;<br>
&gt; &gt; It should be just CFLAGS (refer to INSTALL)<br>
&gt;<br>
&gt; Last I checked, CFLAGS ends up getting used for both host utilities<br=
>
&gt; and at least some of the target/boot code. That might be a bug in the<=
br>
&gt; build system.<br>
&gt;<br>
&gt;<br>
CFLAGS is used as default for TARGET_CFLAGS. If it happens in another conte=
xt it&#39;s most likely a bug. Can you provide more details? ______________=
_________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--20cf300e51d5ac446804ff30b94c--

