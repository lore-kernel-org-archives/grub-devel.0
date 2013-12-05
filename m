Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoPJp-0008GF-MS
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 22:09:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eyestormit@gmail.com>) id 1VoPJm-0008BU-1L
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:09:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eyestormit@gmail.com>) id 1VoPJl-00062y-0q
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:09:33 -0500
Received: from mail-ob0-x235.google.com ([2607:f8b0:4003:c01::235]:45709)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eyestormit@gmail.com>) id 1VoPJk-00062u-QL
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:09:32 -0500
Received: by mail-ob0-f181.google.com with SMTP id uy5so16845993obc.26
	for <grub-devel@gnu.org>; Wed, 04 Dec 2013 19:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=NKXXtA5eCDc0NtEGNAcSh+3KKX/7eOL2reG1xsPkG7U=;
	b=h9m/PmzhlAK5Udlhcv4ZEIGt6WisKyYr5DDpAF/brCaUjSJQw8EJBqbcusvKa0BCpM
	uaHdoO4DNnojDh8x2mEW8++weyOylKuoeuE5DUPLit+3BF9CGzquI5aAumEpMiKPfjYO
	carsx65NK64jpxoz6WgEIckr13qybO04vWBB1IjHPTRlOefrCVBltHSGkWKDN8sjuR6E
	kzNPmRUoNGg4G0h1pfEUGYkVBEcFRFF6WXIhmKVecsO1aV7YIhUMBy90puaRmUJJZNjQ
	zRl2feeB88IXSglH/ueV1OVjLqrram+LvMQxquDmRM6VxsS9gkmqt4dwQeE2Fq7pPqOe
	JYzg==
MIME-Version: 1.0
X-Received: by 10.182.45.195 with SMTP id p3mr66688220obm.29.1386212971859;
	Wed, 04 Dec 2013 19:09:31 -0800 (PST)
Received: by 10.76.172.101 with HTTP; Wed, 4 Dec 2013 19:09:31 -0800 (PST)
Date: Thu, 5 Dec 2013 10:09:31 +0700
Message-ID: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
Subject: Built-in module
From: Trinh Van Thanh <eyestormit@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e01537e42c5576c04ecc0db85
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::235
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
X-List-Received-Date: Thu, 05 Dec 2013 03:09:35 -0000

--089e01537e42c5576c04ecc0db85
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi all,

I see that there is many compiled modules in /boot/grub/. When necessary,
it can load by using "insmod" command. But I want to integrate some modules
into grub. Is this possible?

--=20
*Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh*

Add: No.5, 64/25 Lane, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.

--089e01537e42c5576c04ecc0db85
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"color:rgb(51,102,255=
)">Hi all,</div><div class=3D"gmail_default" style=3D"color:rgb(51,102,255)=
"><br></div><div class=3D"gmail_default" style=3D"color:rgb(51,102,255)">I =
see that there is many compiled modules in /boot/grub/. When necessary, it =
can load by using &quot;insmod&quot; command. But I want to integrate some =
modules into grub. Is this possible?</div>
<div><br></div>-- <br><div dir=3D"ltr"><font><b style=3D"color:rgb(51,51,25=
5)">Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh</b><br style=3D"color:rgb(51,51,255)"=
></font><font><span style=3D"color:rgb(51,51,255)"><br>Add: No.5, 64/25 Lan=
e, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.<br>
</span></font></div>
</div>

--089e01537e42c5576c04ecc0db85--

