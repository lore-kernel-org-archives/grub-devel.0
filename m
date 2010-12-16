Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PT8Cb-0002ul-R8
	for mharc-grub-devel@gnu.org; Thu, 16 Dec 2010 02:24:37 -0500
Received: from [140.186.70.92] (port=53489 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PT8CX-0002qW-AL
	for grub-devel@gnu.org; Thu, 16 Dec 2010 02:24:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PT8Bl-0006fq-Jq
	for grub-devel@gnu.org; Thu, 16 Dec 2010 02:23:47 -0500
Received: from mail-fx0-f48.google.com ([209.85.161.48]:35107)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PT8Bl-0006ff-8K
	for grub-devel@gnu.org; Thu, 16 Dec 2010 02:23:45 -0500
Received: by fxm2 with SMTP id 2so2848362fxm.35
	for <grub-devel@gnu.org>; Wed, 15 Dec 2010 23:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=wWwX38ZGYil/ufkYDgrTh3URvGMSUpaPw6jgrGKbYNQ=;
	b=Z09bi9BtSC/v+k8Y1muK10a/w4KPoBwHqPNi3PiTOnD739K/BTGjWUl8W0IKiBw09q
	6ilI85/Gw+C+jLOy7NsLtfevN50oFezSh5NvIBUr9PE2LaH4DhsiTdMz64eeVIHohAi/
	lrJ5SyYcIcqv5FhKfS3QUVnvbCs6v/T0SuM9A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=g67/6vJDUboOGKHM+ojzadKt5tc0yscBObtU3KViKUfH+8QXjSNVddt+ip5gDOz2Yl
	N7PUNGKJwKy3BBVmP/PIwvriWQAtAtZon0KIdMIJmWonNRe3+iJ0Tr+yLETXz1rBmBne
	eY+CGY0DnNL+mOB3hRY2UiKUJ0S13IGexllwY=
MIME-Version: 1.0
Received: by 10.223.73.199 with SMTP id r7mr8529952faj.76.1292484221076; Wed,
	15 Dec 2010 23:23:41 -0800 (PST)
Received: by 10.223.87.66 with HTTP; Wed, 15 Dec 2010 23:23:41 -0800 (PST)
Date: Thu, 16 Dec 2010 16:23:41 +0900
Message-ID: <AANLkTinTyF=cYnehO0HMFvpCfq5VAP1sUxq0SAWFURhA@mail.gmail.com>
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf3054a29de00573049781eed3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How to check if stage1 is or is not in a MBR ?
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
X-List-Received-Date: Thu, 16 Dec 2010 07:24:35 -0000

--20cf3054a29de00573049781eed3
Content-Type: text/plain; charset=ISO-8859-1

Dear all,

For the "Linux uninstaller" project [1], I need your help :
- Is there a reliable way to check (in bash) if a functional (not altered,
e.g. by another bootloader) stage1 is in a MBR ?
- Or/and the contrary (stage1 is altered or not present) ?

I observed that we can read (in hex) the word "GRUB" in the MBRs containing
GRUB.
FYI, please find below [2] a little script I made to detect the word "GRUB"
in a MBR. Are its conclusions always true ?

Thank you in advance for your help.

Best regards
Yann

[1] http://ubuntuforums.org/showthread.php?t=1615667
[2] Script below :


#! /bin/bash
mbr=$(sudo dd if=mbrtobechecked.img bs=446 count=1 | hexdump -C)
control1=$(echo "$mbr" | grep -i "GRUB")
control2a=$(echo "$mbr" | grep -i "G|"); control2b=$(echo "$mbr" | grep -i
"|RUB")
control3a=$(echo "$mbr" | grep -i "GR|"); control3b=$(echo "$mbr" | grep -i
"|UB")
control4a=$(echo "$mbr" | grep -i "GRU|"); control4b=$(echo "$mbr" | grep -i
"|B")
if [ "$control1" ] || [ "$control2a" -a "$control2b" ] || [ "$control3a" -a
"$control3b" ] || [ "$control4a" -a "$control4b" ];then
  echo "the MBR contains the word <grub>, so stage1 is installed into the
MBR."
else
  echo "the MBR does not contain the word <grub>, so stage1 is not installed
into the MBR."
fi

--20cf3054a29de00573049781eed3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear all,<br><br>For the &quot;Linux uninstaller&quot; project [1], I need =
your help :<br>- Is there a reliable way to check (in bash) if a functional=
 (not altered, e.g. by another bootloader) stage1 is in a MBR ? <br>- Or/an=
d the contrary (stage1 is altered or not present) ?<br>
<br>I observed that we can read (in hex) the word &quot;GRUB&quot; in the M=
BRs containing GRUB. <br>FYI, please find below [2] a little script I made =
to detect the word &quot;GRUB&quot; in a MBR. Are its conclusions always tr=
ue ?<br>
<br>Thank you in advance for your help.<br><br>Best regards<br>Yann<br><br>=
[1] <a href=3D"http://ubuntuforums.org/showthread.php?t=3D1615667">http://u=
buntuforums.org/showthread.php?t=3D1615667</a><br>[2] Script below :<br><br=
><br>
#! /bin/bash<br>mbr=3D$(sudo dd if=3Dmbrtobechecked.img bs=3D446 count=3D1 =
| hexdump -C)<br>control1=3D$(echo &quot;$mbr&quot; | grep -i &quot;GRUB&qu=
ot;) <br>control2a=3D$(echo &quot;$mbr&quot; | grep -i &quot;G|&quot;); con=
trol2b=3D$(echo &quot;$mbr&quot; | grep -i &quot;|RUB&quot;)<br>
control3a=3D$(echo &quot;$mbr&quot; | grep -i &quot;GR|&quot;); control3b=
=3D$(echo &quot;$mbr&quot; | grep -i &quot;|UB&quot;)<br>control4a=3D$(echo=
 &quot;$mbr&quot; | grep -i &quot;GRU|&quot;); control4b=3D$(echo &quot;$mb=
r&quot; | grep -i &quot;|B&quot;)<br>
if [ &quot;$control1&quot; ] || [ &quot;$control2a&quot; -a &quot;$control2=
b&quot; ] || [ &quot;$control3a&quot; -a &quot;$control3b&quot; ] || [ &quo=
t;$control4a&quot; -a &quot;$control4b&quot; ];then <br>=A0 echo &quot;the =
MBR contains the word &lt;grub&gt;, so stage1 is installed into the MBR.&qu=
ot; <br>
else<br>=A0 echo &quot;the MBR does not contain the word &lt;grub&gt;, so s=
tage1 is not installed into the MBR.&quot;<br>fi<br><br><br>

--20cf3054a29de00573049781eed3--

