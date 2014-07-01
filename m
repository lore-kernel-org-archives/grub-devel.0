Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X20dt-0003OC-Ns
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2014 12:10:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X20dr-0003NN-D4
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:10:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X20dq-0008Mq-Av
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:10:47 -0400
Received: from mail-qg0-x22d.google.com ([2607:f8b0:400d:c04::22d]:61112)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X20dq-0008Ml-60
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:10:46 -0400
Received: by mail-qg0-f45.google.com with SMTP id a108so3442670qge.18
	for <grub-devel@gnu.org>; Tue, 01 Jul 2014 09:10:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=/eiO9MfmTVuaUjgSeA7yBSOzJKsLsxy8i55GHaGmcpA=;
	b=n52+3IqK9wyYAX/VjJT16NpXNItY3G+p3FQYPM9ndb4CD1bDBxTX258KusozHBUikZ
	sa12rcErNCY5F3HOx38+9vqLbNo8Wo+V3RHwPImn3K6Bfgyd6hxQJYod8a1+RZ84ONiF
	6Pklsq0Mvi32Td8pwLYRzcBiKjtWarfWA4pCUHlDdhvP4szZM1/cuHQnA1tcJ94lFjs/
	petdzTIpeMdpWWl+Hy6PlXgak9mF3pxhF+0H3a9APNDgvNRnwa3tJu7AxNVzj8IctuQo
	YGPcumP8jcFn/ibjyeFbvtltBTJL1dj79iduzSv+tLKYOSdyJTHPvEVaHZmOAZDQ69jS
	zkqg==
MIME-Version: 1.0
X-Received: by 10.140.32.66 with SMTP id g60mr24039203qgg.17.1404231045537;
	Tue, 01 Jul 2014 09:10:45 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Tue, 1 Jul 2014 09:10:45 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Tue, 1 Jul 2014 09:10:45 -0700 (PDT)
In-Reply-To: <53B2DC70.1040109@ubuntu.com>
References: <53B2DC70.1040109@ubuntu.com>
Date: Tue, 1 Jul 2014 22:10:45 +0600
Message-ID: <CAEaD8JP_t1LbRC4yQGVOVnAhqQs3s15-SDJuDK-ioPeRR4DAnA@mail.gmail.com>
Subject: Re: Loading a 32 bit kernel from 64 bit grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113a7aeaa702fc04fd240407
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22d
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
X-List-Received-Date: Tue, 01 Jul 2014 16:10:48 -0000

--001a113a7aeaa702fc04fd240407
Content-Type: text/plain; charset=UTF-8

Not possible without xen cooperation and xen has no hypercalls for this
(main problem being page table layout)
On 1 Jul 2014 18:06, "Phillip Susi" <psusi@ubuntu.com> wrote:

> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> I have been trying to fix grub to load a 32 bit kernel from the 64 bit
> xen build.  After fixing up one or two minor issues with the elf
> loader, I believe I now have it to the point where it jumps correctly
> to the 32 bit kernel and it crashes there, since it is 32 bit code
> still executing on a cpu in 64 bit mode.  The question is how to
> return the cpu to 32 bit mode *under xen*?
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v2.0.17 (MingW32)
> Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/
>
> iQEcBAEBAgAGBQJTstxwAAoJEI5FoCIzSKrwTrkH/Ro3cvppQdn0vF0E5pJdsap7
> I9ff+HZ+zhUVY+IBGtcQmfPMzeuQGfltHa+sjiFWwFKjhqTdUmbG6pJAvQLErOv0
> q1/h8QUs6VAWXOCyn0veWD8tFOtoJ7LhAA3VYshTGLXclZbqoiKG233YHBPbT7j+
> 0R8qMSLK7jPlYdvFbAAZn0DaXp1kYiulUEMioqtymLVHHR/0JdHn2KyqvuAPpjZU
> +xb4redG8ZV/B2Pe4locncgik0XGb9N7OVrg3wyXUsp3S077TT7kx9sLPkxfhqA+
> bjgO0NQhFoy6ffQzYzvgiWnLBhjmxb0fegGMe3vx7MaYcihpB6mkfHwjzdz1cFs=
> =OqNA
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113a7aeaa702fc04fd240407
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Not possible without xen cooperation and xen has no hypercal=
ls for this (main problem being page table layout)</p>
<div class=3D"gmail_quote">On 1 Jul 2014 18:06, &quot;Phillip Susi&quot; &l=
t;<a href=3D"mailto:psusi@ubuntu.com">psusi@ubuntu.com</a>&gt; wrote:<br ty=
pe=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">
-----BEGIN PGP SIGNED MESSAGE-----<br>
Hash: SHA1<br>
<br>
I have been trying to fix grub to load a 32 bit kernel from the 64 bit<br>
xen build. =C2=A0After fixing up one or two minor issues with the elf<br>
loader, I believe I now have it to the point where it jumps correctly<br>
to the 32 bit kernel and it crashes there, since it is 32 bit code<br>
still executing on a cpu in 64 bit mode. =C2=A0The question is how to<br>
return the cpu to 32 bit mode *under xen*?<br>
<br>
-----BEGIN PGP SIGNATURE-----<br>
Version: GnuPG v2.0.17 (MingW32)<br>
Comment: Using GnuPG with Thunderbird - <a href=3D"http://www.enigmail.net/=
" target=3D"_blank">http://www.enigmail.net/</a><br>
<br>
iQEcBAEBAgAGBQJTstxwAAoJEI5FoCIzSKrwTrkH/Ro3cvppQdn0vF0E5pJdsap7<br>
I9ff+HZ+zhUVY+IBGtcQmfPMzeuQGfltHa+sjiFWwFKjhqTdUmbG6pJAvQLErOv0<br>
q1/h8QUs6VAWXOCyn0veWD8tFOtoJ7LhAA3VYshTGLXclZbqoiKG233YHBPbT7j+<br>
0R8qMSLK7jPlYdvFbAAZn0DaXp1kYiulUEMioqtymLVHHR/0JdHn2KyqvuAPpjZU<br>
+xb4redG8ZV/B2Pe4locncgik0XGb9N7OVrg3wyXUsp3S077TT7kx9sLPkxfhqA+<br>
bjgO0NQhFoy6ffQzYzvgiWnLBhjmxb0fegGMe3vx7MaYcihpB6mkfHwjzdz1cFs=3D<br>
=3DOqNA<br>
-----END PGP SIGNATURE-----<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a113a7aeaa702fc04fd240407--

