Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjbUv-0006E6-Pi
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 14:27:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34914)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjbUr-0006Cx-9C
	for grub-devel@gnu.org; Wed, 20 Jul 2011 14:27:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjbUo-0002Ps-WA
	for grub-devel@gnu.org; Wed, 20 Jul 2011 14:27:48 -0400
Received: from nm18-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.214]:32466)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjbUn-0002On-U7
	for grub-devel@gnu.org; Wed, 20 Jul 2011 14:27:46 -0400
Received: from [98.139.91.66] by nm18.bullet.mail.sp2.yahoo.com with NNFMP;
	20 Jul 2011 18:27:44 -0000
Received: from [98.139.91.49] by tm6.bullet.mail.sp2.yahoo.com with NNFMP;
	20 Jul 2011 18:27:44 -0000
Received: from [127.0.0.1] by omp1049.mail.sp2.yahoo.com with NNFMP;
	20 Jul 2011 18:27:44 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 20609.54780.bm@omp1049.mail.sp2.yahoo.com
Received: (qmail 79929 invoked by uid 60001); 20 Jul 2011 18:27:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1311186463; bh=P4YYdou6zVZ+2p2XeFeCGOQpZSdvOjA9o4jvgbhgZcM=;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=RFEO/fpa8EY/kHtTn1k15+O6fZh8QfLYkyv/+eUkW4p24fvCm8xcSv3A2O1wXhUAwxum92gJqszc16Ep2/s6LKK3c30QGeHZg6ar/exgofJHSUtcajcW9xp0k2kIkQX4cVeEMksIkLU89V0VuiCspWY4exLHy0Uwv4d7f1xtuco=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=QqVQ4u2PPDTACHYm/RcvkrwEn4dpKzogHs4hIGFoLYOQxVJNSoyHkq2fYkJ7ENWahx8nJJUVVPnyg30aNybWTUbUDnTh2RRqHa574wa21qIm2BZCLn4CLX7hSxPJitqlK9gdTlB1XpwtblyJhGQ29/p0nk0hrYXAUtUYLVkCpHc=;
X-YMail-OSG: Kz4LRQQVM1nHt9xfpS2Z_zkalzXPS6NKdpR5fBkD188LR8B
	yOgW9YF.gFUeatHZdXZ1uDDVWZG2UwOnA98WD1DFuTTkSOFQi1T5tu96.Jj2
	MHC0hACslNIuwrlhm8sNcBKwQuu767MAJMqLrrS_e.pZovHAQriEHepM3Uad
	7h8hBWEM11DAt9hwSyS_oXFtBDAPUMlSj4q4QxZAfxDrqCrHFazzpdD1PWqU
	RmNCZxf3jwEzrEbNAe7iuIUq.oLkkGXw3oIHfPUXn1.dKSkk2uvpHdw25EZB
	crFJ.DAh_HBxtxUHFyRV8IukcMQK_FMw9EzfpKGAEjWs4bdRI8._xkZxtZXl
	hyYszA0GeSiKea05geYEI2mRS2EeH4OgOyb4SCXziYGN.phzRK0HbgyQc1ef
	7YOYd5QcAlw0p
Received: from [75.150.106.249] by web110309.mail.gq1.yahoo.com via HTTP;
	Wed, 20 Jul 2011 11:27:43 PDT
X-Mailer: YahooMailWebService/0.8.112.310352
Message-ID: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
Date: Wed, 20 Jul 2011 11:27:43 -0700 (PDT)
From: Roger Cruz <roger_r_cruz@yahoo.com>
Subject: Variable "chosen" not being set to the last entry booted
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1202130108-1311186463=:79814"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.214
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
X-List-Received-Date: Wed, 20 Jul 2011 18:27:51 -0000

--0-1202130108-1311186463=:79814
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

I was using grub2-1.97~beta4 and had a grub.cfg file which contains=0A=0Ame=
nuentry "=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Windows " {=0A=A0=A0=A0 sa=
ved_entry=3D${chosen}=0A=A0=A0=A0 save_env saved_entry=0A=A0=A0=A0 set root=
=3DNvDisk1=0A=A0=A0=A0 chainloader +1=0A}=0A=0A=0AAfter upgrading to grub2-=
1.99~rc1-13ubuntu3 and that stanza no longer works correctly.=A0 "saved_ent=
ry" is being saved as an empty string and not the Windows entry selected.=
=A0 I can confirm that save_env is indeed working because when I replace=A0=
 "saved_entry=3D${chosen}" with " saved_entry=3D1", the entry number 1 is i=
ndeed the one to be booted on the next reboot and it is also the one writte=
n in the environment file.=0A=0ACan anyone confirm any problems in this are=
a?=0A=0ARoger R. Cruz
--0-1202130108-1311186463=:79814
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ar=
ial, helvetica, sans-serif;font-size:12pt"><div>I was using grub2-1.97~beta=
4 and had a grub.cfg file which contains</div><div><br></div><div>menuentry=
 "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp; Windows " {<br>&nbsp;&nbsp;&nbsp; saved_entry=3D${chosen}<br>&nbsp;&n=
bsp;&nbsp; save_env saved_entry<br>&nbsp;&nbsp;&nbsp; set root=3DNvDisk1<br=
>&nbsp;&nbsp;&nbsp; chainloader +1<br>}<br></div><div><br></div><div>After =
upgrading to grub2-1.99~rc1-13ubuntu3 and that stanza no longer works corre=
ctly.&nbsp; "saved_entry" is being saved as an empty string and not the Win=
dows entry selected.&nbsp; I can confirm that save_env is indeed working be=
cause when I replace&nbsp; "saved_entry=3D${chosen}" with " saved_entry=3D1=
", the entry number 1 is indeed the one to be booted on the next reboot and=
 it is also the one written in the environment
 file.</div><div><br></div><div>Can anyone confirm any problems in this are=
a?</div><div><br></div><div>Roger R. Cruz<br>=0A=0A</div><div><br></div><di=
v></div></div></body></html>
--0-1202130108-1311186463=:79814--

