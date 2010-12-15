Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSkBo-0006wF-Pp
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2010 00:46:12 -0500
Received: from [140.186.70.92] (port=58025 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSkBl-0006vu-Q0
	for grub-devel@gnu.org; Wed, 15 Dec 2010 00:46:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PSkBk-0000En-PW
	for grub-devel@gnu.org; Wed, 15 Dec 2010 00:46:09 -0500
Received: from mail-fx0-f48.google.com ([209.85.161.48]:55498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PSkBk-0000Eg-LK
	for grub-devel@gnu.org; Wed, 15 Dec 2010 00:46:08 -0500
Received: by fxm2 with SMTP id 2so1567817fxm.35
	for <grub-devel@gnu.org>; Tue, 14 Dec 2010 21:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=rEd+2VQCtHH7jNUUDJcw9CsXv2Yxk2YqxBzSor0ozO4=;
	b=Y8Vre9yvGgT7v+8UYxkAEoNG4WjrZyVVKLp+3ipu4yeqiHNEFNQTxiS7Y/ltp4aFi1
	Ekw5B8wi3qtcNTPID8FggPeRYKyp55pUXo9wl4G8/O5ZMjog3l3MkILeVt5oVsptD5F/
	tAIm2sIkWZMaViIE6KP3AU6bVQ77P2F9XuDj0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=BbfbJzIjf6+H/iunYswNzlaxYi2RfPNWpMfbSGKq1MaJUvuv0AUfCxGDvKrF942+lB
	cVg9HZicwG7fyo7hQ+QpN1gY7/rEh2AoZjOvUKW7XkEj5Fe+Q/+s3QGam48GI5Rb9/qt
	EvBOsla7+q45cBDW6mU4qC6ZkwDwyut7s3fKQ=
MIME-Version: 1.0
Received: by 10.223.83.11 with SMTP id d11mr244093fal.37.1292391966861; Tue,
	14 Dec 2010 21:46:06 -0800 (PST)
Received: by 10.223.87.66 with HTTP; Tue, 14 Dec 2010 21:46:06 -0800 (PST)
Date: Wed, 15 Dec 2010 14:46:06 +0900
Message-ID: <AANLkTi=STv50x7h6TG-QMMe5_7ArOcYOxM1Y-6ey2oYo@mail.gmail.com>
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf3054a549186a9804976c74c6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How to hide an OS from os-prober ?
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
X-List-Received-Date: Wed, 15 Dec 2010 05:46:11 -0000

--20cf3054a549186a9804976c74c6
Content-Type: text/plain; charset=ISO-8859-1

Dear all,

I did the following test :
- install Ubuntu 10.04 on my dev/sda3 , it is correctly recognized by
os-prober
- move all its files into a folder (to simulate its deletion while being
able to easily restore it) :
sudo mount /dev/sda3 /mnt ; sudo mkdir /mnt/test_delete;  sudo mv /mnt/*
/mnt/test_delete
- Result : os-prober still detects it !

1) Is it an expected result ?
2) How can I hide an OS from os-prober (without deleting it) ?

Thank you in advance
Yann

--20cf3054a549186a9804976c74c6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear all,<br><br>I did the following test :<br>- install Ubuntu 10.04 on my=
 dev/sda3 , it is correctly recognized by os-prober<br>- move all its files=
 into a folder (to simulate its deletion while being able to easily restore=
 it) :<br>
sudo mount /dev/sda3 /mnt ; sudo mkdir /mnt/test_delete;=A0 sudo mv /mnt/* =
/mnt/test_delete<br>- Result : os-prober still detects it !<br><br>1) Is it=
 an expected result ?<br>2) How can I hide an OS from os-prober (without de=
leting it) ?<br>
<br>Thank you in advance<br>Yann<br><br><br>

--20cf3054a549186a9804976c74c6--

