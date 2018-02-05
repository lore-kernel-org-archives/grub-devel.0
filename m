Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eiYsP-00019B-N4
	for mharc-grub-devel@gnu.org; Sun, 04 Feb 2018 23:59:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <koleygr@gmail.com>) id 1eiWNa-0007pd-6U
	for grub-devel@gnu.org; Sun, 04 Feb 2018 21:19:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <koleygr@gmail.com>) id 1eiWNZ-00016e-15
	for grub-devel@gnu.org; Sun, 04 Feb 2018 21:19:34 -0500
Received: from mail-pl0-x22e.google.com ([2607:f8b0:400e:c01::22e]:35596)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <koleygr@gmail.com>) id 1eiWNY-00016H-Pc
	for grub-devel@gnu.org; Sun, 04 Feb 2018 21:19:32 -0500
Received: by mail-pl0-x22e.google.com with SMTP id j19so10798103pll.2
	for <grub-devel@gnu.org>; Sun, 04 Feb 2018 18:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=uPFOUrlMI9meu9zupDfg33FYNxfYIbMCtNkcdvOjp84=;
	b=iQ/mG2Fk3jdy83nhz2mqbcVYD9DSdQcdqCtFeyOagBrmupoQfLUmuSPD/iCIcRrv/k
	kB39shdMab5Hx93nX6P806UlRHGd4WG6bFTavhxEA2YlpBLsy9EGhN2TapNsZ+I99nF2
	bz+5OkQMRNd1HPocPswHxq4osH69HiIZbM8YsRAPInUCDsgnL2xNt1WzkCCxmwHnOkvW
	J/f4NABlq1fBw2BvDzmjsmPE6Gp+BFNdUzvs+v34xY0u+hvf8hI3LjbXpgzpN/wWF8Cz
	qRLLth2GCENGvnrrBsZmr3xluzVlq7hLKlVJksb1TH2Mvm65QBXi7SFHiwu/Q++Mqd9M
	olPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=uPFOUrlMI9meu9zupDfg33FYNxfYIbMCtNkcdvOjp84=;
	b=gtHE79arQxgPltnuYhgjiNr99ou5Hos5yCGAQu21sdU2vPA7a2tdm6l8QIhWI3Dq3w
	LgjJDyBjIzsiZGC0o/dSYNinV5unFzxvaRJ+C3j6aD3/Z6R2vEkNZZKpYoNh83G9sbwp
	LZIMvjlpt20fS30vv2N+9DPDYc79G0Fq3oHkp4czfgoI94gTh0Cp3N2Kp3dvSyhW5hwC
	sUkVS/ZOsJV4gQMhRVl+L7I6r9Mdk3LyswjoPJrTuWNV8PNKBWjrOssz24eTGCFPD34i
	BUb1RPhs+/OnLJGchn8ogx3/Kls8nGi9DDaL4aYgk3UqNIT2YrDGcedqICG0V35dMtbZ
	mG/w==
X-Gm-Message-State: AKwxytfrnJdHB1cA16DdYENygenFGPthD6mdtXWh3ommX2z0xVx+dO85
	qyneNw70h/3FmT+KjfNO6mEgdrJOJ/McBUcbTycw2Q==
X-Google-Smtp-Source: AH8x224Nh8dk202PrJ5HE1Q0tZC40t9MIlc0CNdvu18MJtG2RDHZyvSVMtqzkeFIAssJIsPImj6WZb9H/SDUjmUOjsM=
X-Received: by 2002:a17:902:9005:: with SMTP id
	a5-v6mr41930827plp.251.1517797170879; 
	Sun, 04 Feb 2018 18:19:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.236.140.20 with HTTP; Sun, 4 Feb 2018 18:19:00 -0800 (PST)
From: Kostis Leledakis <koleygr@gmail.com>
Date: Mon, 5 Feb 2018 04:19:00 +0200
Message-ID: <CAE4Op1rUPN+TkZcq9khhfYPC-97EidAKxQ8+8w2cV1TFSkVpuQ@mail.gmail.com>
Subject: Idea for improving grub (Recognize more "same distros" without
	showing the same entry names)
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000003623ec05646db14a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::22e
X-Mailman-Approved-At: Sun, 04 Feb 2018 23:59:32 -0500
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
X-List-Received-Date: Mon, 05 Feb 2018 02:19:35 -0000

--0000000000003623ec05646db14a
Content-Type: text/plain; charset="UTF-8"

I had problem with multiple debian distros but many people has similar
problems with multiple ubuntu or similar.

I decided to use my partition labels in the name of the menuentries.

The whole idea is here: https://unix.stackexchange.com/a/408540/237337

I added a variable :

PTLABEL="`echo $(blkid -po udev  ${DEVICE} |grep LABEL_ENC| sed 's/^.*=//')`"

that is been used in my entries.

An easy fix for the developers is to add such a variable and use it if
the $OS variable

is common with a previous entry.

--0000000000003623ec05646db14a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div>I had problem with multiple debian distros =
but many people has similar problems with multiple ubuntu or similar.<br><b=
r></div>I decided to use my partition labels in the name of the menuentries=
.<br><br></div>The whole idea is here: <a href=3D"https://unix.stackexchang=
e.com/a/408540/237337">https://unix.stackexchange.com/a/408540/237337</a><b=
r><br></div>I added a variable : <br><pre><font size=3D"4"><code>PTLABEL=3D=
&quot;`echo $(blkid -po udev  ${DEVICE} |grep LABEL_ENC| sed &#39;s/^.*=3D/=
/&#39;)`&quot;<br></code></font><code><font size=3D"2"><br><font size=3D"4"=
><span style=3D"font-family:arial,helvetica,sans-serif">that is been used i=
n my entries.<br><br></span></font></font></code></pre><pre><code><font siz=
e=3D"2"><font size=3D"4"><span style=3D"font-family:arial,helvetica,sans-se=
rif">An easy fix for the developers is to add such a variable and use it if=
 the $OS variable <br></span></font></font></code></pre><pre><code><font si=
ze=3D"2"><font size=3D"4"><span style=3D"font-family:arial,helvetica,sans-s=
erif">is common with a previous entry.<br></span></font></font></code></pre=
></div>

--0000000000003623ec05646db14a--

