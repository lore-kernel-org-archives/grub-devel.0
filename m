Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Eg66Z-0000IX-17
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2005 14:53:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Eg66X-0000Hk-4F
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:53:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Eg66T-0000Gh-Uw
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:53:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Eg66T-0000Gd-Rz
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:52:57 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Eg66T-0005cR-EQ
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:52:57 -0500
Received: from kotoba.storever.com (kotoba.oasis.nexedi.com [212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 4565D3C000E77
	for <grub-devel@gnu.org>; Sat, 26 Nov 2005 21:06:45 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 23D933C000E6D
	for <grub-devel@gnu.org>; Sat, 26 Nov 2005 21:06:45 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 26 Nov 2005 20:52:52 +0100
User-Agent: KMail/1.7.2
References: <435B72E9.6070603@nic.fi> <200511252125.29459.okuji@enbug.org>
	<4387AC45.20208@nic.fi>
In-Reply-To: <4387AC45.20208@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200511262052.53100.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500000, version=0.17.2
Subject: Re: Video subsystem draft
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Nov 2005 19:53:01 -0000

On Saturday 26 November 2005 01:28 am, Vesa J=C3=A4=C3=A4skel=C3=A4inen wro=
te:
> > Compression might make the performance horrible, because PPF is very
> > optimized.
>
> When there is a caching implemented in a one day, it's only initial
> cost. So far I haven't seen performance problems with this. But then
> again I haven't tried it too much.

I must test it myself, too. The performance of reading a compressed file is=
=20
slow, because of seeking. Seeking forward is fast, but seeking backward is=
=20
very slow. So compression makes sense for OS images, but not much for font=
=20
files.

The most important part is the initial cost, BTW. Since a boot loader must =
be=20
quick to start up (otherwise, the user loses some seconds every time),=20
caching is not so important.

> Byte order is currently exactly the same as in .hex file :)

Yes.

> It has minor issue with widechar fonts (char width > 1). It like
> contains two different font data. First there is first half of like
> normal 8x16 font and then there is second half. My idea would be to
> store bitmap in scanlines instead of character blocks so I can take
> whole character width and draw that.

I see.

Okuji



