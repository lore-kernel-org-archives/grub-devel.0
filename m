Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Slkl3-0005P8-Na
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2012 13:49:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49719)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bookworm.as@gmail.com>) id 1Slkky-0005OR-EE
	for grub-devel@gnu.org; Mon, 02 Jul 2012 13:49:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bookworm.as@gmail.com>) id 1Slkkw-0004eL-MZ
	for grub-devel@gnu.org; Mon, 02 Jul 2012 13:49:51 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:48712)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bookworm.as@gmail.com>) id 1Slkkw-0004do-As
	for grub-devel@gnu.org; Mon, 02 Jul 2012 13:49:50 -0400
Received: by yenr5 with SMTP id r5so5113548yen.0
	for <grub-devel@gnu.org>; Mon, 02 Jul 2012 10:49:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:from:content-type:x-mailer:message-id:date:to
	:content-transfer-encoding:mime-version;
	bh=c7UfVINJNhMUWhaulWiTJZB5bXbh36JL86updPDMjWQ=;
	b=kSXfWF+cM1LQC6MapoM1qsvGMEweDwSLrLkDKj9z4mpuQyTTuFux8NdGFzxhK6gXRH
	0Mdd4LOsbRRqLtz4NQ8mgH3esjc/qXwZnbGg7wyGJRJQTerlGKoVRNjeBA8uJUbfkHR0
	WershjJ8tS5Lvnfh66SqkTQ2JcdunosbTbCgqxeqKx3YjCnqmuxyBqufVLp2lFmh7NbC
	XDmxF6wHL0sRfnvodJxC2vqUzesrjpiJ70FEJLVBxMC//78KQ2SsGaTaSzhjBOBqQwcx
	dxuPaUrGRkM6hV9DVLWw/P/SRA3iEBDws2iRiiTsg2fMlE022P8AhXNFeOPvQkNXV7c2
	0i2g==
Received: by 10.50.149.170 with SMTP id ub10mr6159882igb.38.1341251387155;
	Mon, 02 Jul 2012 10:49:47 -0700 (PDT)
Received: from [192.168.1.199] (24-179-244-5.dhcp.roch.mn.charter.com.
	[24.179.244.5])
	by mx.google.com with ESMTPS id ch5sm9097524igb.0.2012.07.02.10.49.45
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 02 Jul 2012 10:49:46 -0700 (PDT)
Subject: Question regarding numbering conventions
From: Cipherboy <bookworm.as@gmail.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-B42297EB-C229-4DDE-9C7C-8EBC59EA9E71
X-Mailer: iPad Mail (9A405)
Message-Id: <CAA05369-19F3-4DE8-8834-7DB5849D2F76@gmail.com>
Date: Mon, 2 Jul 2012 12:49:44 -0500
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.213.169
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
X-List-Received-Date: Mon, 02 Jul 2012 17:49:55 -0000


--Apple-Mail-B42297EB-C229-4DDE-9C7C-8EBC59EA9E71
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

A question to the community of developers,

What is the numbering conventions for scripts set to run with update-grub2 i=
n /etc/grub.d? Specifically, I created a script to detect isos and add them t=
o the grub menu to select on boot which I want to commit back to the communi=
ty. In the README, it says that 20_* is reserved for 3rd party scrips, memte=
st86+ being an example. Would this be the best place to put it, even though p=
eople could potentially have a dozens of live images, bumping other operatin=
g systems (Windows comes to mind) further down the list?


Thank you,
Alex Scheel=

--Apple-Mail-B42297EB-C229-4DDE-9C7C-8EBC59EA9E71
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head></head><body bgcolor=3D"#FFFFFF"><div></div>A question to the co=
mmunity of developers,<div style=3D"font-family: Noteworthy; font-size: 18px=
; font-weight: bold; line-height: 24px; -webkit-tap-highlight-color: rgba(26=
, 26, 26, 0.292969); -webkit-composition-fill-color: rgba(130, 98, 83, 0.089=
8438); -webkit-composition-frame-color: rgba(191, 107, 82, 0.496094); -webki=
t-text-size-adjust: none; "><font class=3D"Apple-style-span" face=3D"Helveti=
ca"><span class=3D"Apple-style-span" style=3D"font-size: 17px; font-weight: n=
ormal; line-height: normal; -webkit-tap-highlight-color: rgba(26, 26, 26, 0.=
300781); -webkit-composition-fill-color: rgba(175, 192, 227, 0.234375); -web=
kit-composition-frame-color: rgba(77, 128, 180, 0.234375); -webkit-text-size=
-adjust: auto;"><br></span></font></div><div style=3D"font-family: Noteworth=
y; font-size: 18px; font-weight: bold; line-height: 24px; -webkit-tap-highli=
ght-color: rgba(26, 26, 26, 0.292969); -webkit-composition-fill-color: rgba(=
130, 98, 83, 0.0898438); -webkit-composition-frame-color: rgba(191, 107, 82,=
 0.496094); -webkit-text-size-adjust: none; "><font class=3D"Apple-style-spa=
n" face=3D"Helvetica"><span class=3D"Apple-style-span" style=3D"font-size: 1=
7px; font-weight: normal; line-height: normal; -webkit-tap-highlight-color: r=
gba(26, 26, 26, 0.300781); -webkit-composition-fill-color: rgba(175, 192, 22=
7, 0.234375); -webkit-composition-frame-color: rgba(77, 128, 180, 0.234375);=
 -webkit-text-size-adjust: auto;">What is the numbering conventions for scri=
pts set to run with update-grub2 in /etc/grub.d? Specifically, I created a s=
cript to detect isos and add them to the grub menu to select on boot which I=
 want to commit back to the community. In the README, it says that 20_* is r=
eserved for 3rd party scrips, memtest86+ being an example. Would this be the=
 best place to put it, even though people could potentially have a dozens of=
 live images, bumping other operating systems (Windows comes to mind) furthe=
r down the list?</span></font></div><div style=3D"font-family: Noteworthy; f=
ont-size: 18px; font-weight: bold; line-height: 24px; -webkit-tap-highlight-=
color: rgba(26, 26, 26, 0.292969); -webkit-composition-fill-color: rgba(130,=
 98, 83, 0.0898438); -webkit-composition-frame-color: rgba(191, 107, 82, 0.4=
96094); -webkit-text-size-adjust: none; "><font class=3D"Apple-style-span" f=
ace=3D"Helvetica"><span class=3D"Apple-style-span" style=3D"font-size: 17px;=
 font-weight: normal; line-height: normal; -webkit-tap-highlight-color: rgba=
(26, 26, 26, 0.300781); -webkit-composition-fill-color: rgba(175, 192, 227, 0=
.234375); -webkit-composition-frame-color: rgba(77, 128, 180, 0.234375); -we=
bkit-text-size-adjust: auto;"><br></span></font></div><div style=3D"font-fam=
ily: Noteworthy; font-size: 18px; font-weight: bold; line-height: 24px; -web=
kit-tap-highlight-color: rgba(26, 26, 26, 0.292969); -webkit-composition-fil=
l-color: rgba(130, 98, 83, 0.0898438); -webkit-composition-frame-color: rgba=
(191, 107, 82, 0.496094); -webkit-text-size-adjust: none; "><font class=3D"A=
pple-style-span" face=3D"Helvetica"><span class=3D"Apple-style-span" style=3D=
"font-size: 17px; font-weight: normal; line-height: normal; -webkit-tap-high=
light-color: rgba(26, 26, 26, 0.300781); -webkit-composition-fill-color: rgb=
a(175, 192, 227, 0.234375); -webkit-composition-frame-color: rgba(77, 128, 1=
80, 0.234375); -webkit-text-size-adjust: auto;"><br></span></font></div><div=
 style=3D"font-family: Noteworthy; font-size: 18px; font-weight: bold; line-=
height: 24px; -webkit-tap-highlight-color: rgba(26, 26, 26, 0.292969); -webk=
it-composition-fill-color: rgba(130, 98, 83, 0.0898438); -webkit-composition=
-frame-color: rgba(191, 107, 82, 0.496094); -webkit-text-size-adjust: none; "=
><font class=3D"Apple-style-span" face=3D"Helvetica"><span class=3D"Apple-st=
yle-span" style=3D"font-size: 17px; font-weight: normal; line-height: normal=
; -webkit-tap-highlight-color: rgba(26, 26, 26, 0.300781); -webkit-compositi=
on-fill-color: rgba(175, 192, 227, 0.234375); -webkit-composition-frame-colo=
r: rgba(77, 128, 180, 0.234375); -webkit-text-size-adjust: auto;">Thank you,=
</span></font></div><div>Alex Scheel</div></body></html>=

--Apple-Mail-B42297EB-C229-4DDE-9C7C-8EBC59EA9E71--

