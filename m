Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OD6bJ-0001FK-6e
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 21:55:37 -0400
Received: from [140.186.70.92] (port=54896 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OD6bF-0001EP-EO
	for grub-devel@gnu.org; Fri, 14 May 2010 21:55:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <wc04122833@gmail.com>) id 1OD6bE-00016j-7S
	for grub-devel@gnu.org; Fri, 14 May 2010 21:55:33 -0400
Received: from mail-gx0-f217.google.com ([209.85.217.217]:40947)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <wc04122833@gmail.com>) id 1OD6bE-00016b-4M
	for grub-devel@gnu.org; Fri, 14 May 2010 21:55:32 -0400
Received: by gxk9 with SMTP id 9so2117376gxk.8
	for <grub-devel@gnu.org>; Fri, 14 May 2010 18:55:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=8fOdBfNTsXU6Thm7UFwvXxynckaQICymBv1vu86ikZc=;
	b=EdZQ8iW7dnRF3oO4mDq7nWjBp2GNpK61C/mt07x8emEkTGF6hiabcMRHSWMlIy4fIG
	EpK38r4wLM/uMJ6TNY68AvB+yYfLqc9IFMKa6rmRaCRhuhmtJjb98WfOEcdHZDUoDFYy
	UPoqis04osgvUBr/dzhKZEYNs/YqJ0ATAYQmk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=W+DDm7tttY8zrLqxI0KJMbNtvc/ba/bTlYkwiDHrYLFgNGByEgHuBGobe1lglI7S2J
	brKNPlgEWt30/3RQTgF1fL3ooGQkacTNVtSGJu/y3cF5H2T0v2s3ELbJzwSz3tRZjFaw
	lkVgiRVLkpssuxLJpHrZLMfJvrG31Ji+3oOEc=
MIME-Version: 1.0
Received: by 10.101.206.12 with SMTP id i12mr2318001anq.267.1273888530887; 
	Fri, 14 May 2010 18:55:30 -0700 (PDT)
Received: by 10.100.127.11 with HTTP; Fri, 14 May 2010 18:55:30 -0700 (PDT)
Date: Sat, 15 May 2010 09:55:30 +0800
Message-ID: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
From: bc w <wc04122833@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e68fc5cf5df60304869849b8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 back to lilo ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 May 2010 01:55:35 -0000

--0016e68fc5cf5df60304869849b8
Content-Type: text/plain; charset=ISO-8859-1

Hi

     I think the problem proposed by this article is very important.

    The article URL is
http://www.linuxplanet.com/linuxplanet/tutorials/7004/1/

http://www.linuxplanet.com/linuxplanet/tutorials/7004/2/


    It said

"In the distant past, Linux used a boot loader called lilo. Lilo was a pain,
because whenever you changed anything, like adding a new kernel, you had to
reboot into the distro where you originally installed lilo to update your
disk's boot partition. You couldn't run lilo from anywhere else because of
version incompatibilities. If you forgot which distro was the one allowed to
run lilo, you were in trouble.

In 2001, grub changed that -- you could make a small shared partition for
/boot and update it from anywhere. Huge improvement!

Now, 9 years later, we have grub2 -- and we're back to the bad old days of
lilo."

"Instead, you're supposed to edit files inside */etc/grub.d*, plus another
file, */etc/default/grub*. That's all very well ... except that those
directories aren't accessible to other distros. If you've set up grub on
your Ubuntu 9.10 partition but you're currently running 10.04, or Fedora or
Gentoo, what happens if you need to add a new grub2 entry? Apparently you're
supposed to reboot back to Ubuntu 9.10, and lord help you if you forget and
accidentally run update-grub from some other system. Ouch! Is this a case of
"Those who don't remember the past are doomed to repeat it?""


How can we solve this problem?

--0016e68fc5cf5df60304869849b8
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi<br><br>=A0=A0=A0=A0 I think the problem proposed by this article is very=
 important.<br><br>=A0=A0=A0 The article URL is <a href=3D"http://www.linux=
planet.com/linuxplanet/tutorials/7004/1/">http://www.linuxplanet.com/linuxp=
lanet/tutorials/7004/1/</a><br>
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0 <a href=3D"http://www.linuxplanet.com/linuxplanet/tutorials=
/7004/2/">http://www.linuxplanet.com/linuxplanet/tutorials/7004/2/</a><br><=
br><br>=A0=A0=A0 It said <br><p>
<font face=3D"Verdana, Arial, Helvetica" size=3D"2">&quot;In the distant pa=
st,=20
Linux used a boot loader called lilo.
Lilo was a pain, because whenever you changed anything, like adding
a new kernel, you had to reboot into the distro where you originally
installed lilo to update your disk&#39;s boot partition. You couldn&#39;t
run lilo from anywhere else because of version incompatibilities.
If you forgot which distro was the one allowed to run lilo,
you were in trouble.
</font></p><p>
<font face=3D"Verdana, Arial, Helvetica" size=3D"2">In 2001, grub changed=
=20
that -- you could make a small shared
partition for /boot and update it from anywhere. Huge improvement!
</font></p><p>
<font face=3D"Verdana, Arial, Helvetica" size=3D"2">Now, 9 years later, we=
=20
have grub2 -- and we&#39;re back to the bad old
days of lilo.&quot;</font></p><p><font face=3D"Verdana, Arial, Helvetica" s=
ize=3D"2"><font face=3D"Verdana,=20
Arial, Helvetica" size=3D"2">&quot;Instead, you&#39;re supposed to edit fil=
es inside
 <i>/etc/grub.d</i>,
plus another file, <i>/etc/default/grub</i>. That&#39;s all very well ...
except that those directories aren&#39;t accessible to other distros.
If you&#39;ve set up grub on your Ubuntu 9.10 partition but
you&#39;re currently running 10.04, or Fedora or Gentoo,
what happens if you need to add a new grub2 entry? Apparently
you&#39;re supposed to reboot back to Ubuntu 9.10, and lord help you if
you forget and accidentally run update-grub from some other system.
Ouch! Is this a case of &quot;Those who don&#39;t
remember the past are doomed to repeat it?&quot;&quot;</font></font></p><p>=
<br></p><p><font face=3D"Verdana, Arial, Helvetica" size=3D"2"><font face=
=3D"Verdana,=20
Arial, Helvetica" size=3D"2">How can we solve this problem?<br></font></fon=
t></p>

--0016e68fc5cf5df60304869849b8--

