Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X7Jtr-000662-SK
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2014 03:45:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X7Jtp-00065T-BB
	for grub-devel@gnu.org; Wed, 16 Jul 2014 03:45:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X7Jto-0002vM-4A
	for grub-devel@gnu.org; Wed, 16 Jul 2014 03:45:13 -0400
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:65210)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X7Jtn-0002uS-Sn
	for grub-devel@gnu.org; Wed, 16 Jul 2014 03:45:12 -0400
Received: by mail-wi0-f179.google.com with SMTP id f8so796549wiw.0
	for <grub-devel@gnu.org>; Wed, 16 Jul 2014 00:45:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=8VZkOJdE7Yel7uBfOrfE79TeNobaA3vf+pZne1/0FYM=;
	b=ja+jV6LEQHtqb5X0dSjS/iVP1xLYP9JJQyv2f6gd3jybrjvsbzL0FarFzC8XcI8HDJ
	6I+Uh2Whbe9AESznqO+1pV6Chtd+gAEoZwBzojrzgwcGcIt5R16bf7nyT7dTcX17OwVb
	VSPzR2uzM1oeDBeCQRCho23RtslmvHv88/hu8jQqbCbGqg1OBiy/f21Grn5PH4Nw2JNT
	beG4KCpKeOBPS7Tp5Lf7vtxVYAyBVD/5y32QFeUsYBe/FHsQEGBYrEZykCcD9jWgNaqJ
	tPEkbc/NUyuIgogyLTUf4m1V8DLkpJho0f4zWKVjgsCxC0lbgY0ItjE+3zQb6N0h9m8t
	j54g==
MIME-Version: 1.0
X-Received: by 10.194.200.229 with SMTP id jv5mr33325687wjc.90.1405496710956; 
	Wed, 16 Jul 2014 00:45:10 -0700 (PDT)
Received: by 10.180.188.235 with HTTP; Wed, 16 Jul 2014 00:45:10 -0700 (PDT)
Received: by 10.180.188.235 with HTTP; Wed, 16 Jul 2014 00:45:10 -0700 (PDT)
In-Reply-To: <CADOTBT3QuQ8XVUp+GKDDwb6O_K1k5iM1YT7ahL3+s9D4FPQR9Q@mail.gmail.com>
References: <CADOTBT3QuQ8XVUp+GKDDwb6O_K1k5iM1YT7ahL3+s9D4FPQR9Q@mail.gmail.com>
Date: Wed, 16 Jul 2014 09:45:10 +0200
Message-ID: <CAEaD8JOyk7YjnYeWvr7hdBvScduq+zpXDGOF9P-vE_78ymyLtw@mail.gmail.com>
Subject: Re: Booting from devices with 128k sector size
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bb70b68308c0304fe4ab4d1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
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
X-List-Received-Date: Wed, 16 Jul 2014 07:45:14 -0000

--047d7bb70b68308c0304fe4ab4d1
Content-Type: text/plain; charset=UTF-8

On 16 Jul 2014 08:45, "vijaikumar k" <vijaikumar.k@mistralsolutions.com>
wrote:
>
> Hi All,
>          Does Grub 2 support booting from devices with 128k sector size?
>
Can you provide link to the actual device?
> Regards
> Vijai Kumar K
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bb70b68308c0304fe4ab4d1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 16 Jul 2014 08:45, &quot;vijaikumar k&quot; &lt;<a href=3D"mailto:vijaik=
umar.k@mistralsolutions.com">vijaikumar.k@mistralsolutions.com</a>&gt; wrot=
e:<br>
&gt;<br>
&gt; Hi All,<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Does Grub 2 support booting from dev=
ices with 128k sector size?<br>
&gt;<br>
Can you provide link to the actual device?<br>
&gt; Regards<br>
&gt; Vijai Kumar K<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--047d7bb70b68308c0304fe4ab4d1--

