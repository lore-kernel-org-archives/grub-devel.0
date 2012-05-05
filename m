Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQhRh-0004YA-W2
	for mharc-grub-devel@gnu.org; Sat, 05 May 2012 12:02:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59249)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQhRf-0004Xy-Q0
	for grub-devel@gnu.org; Sat, 05 May 2012 12:02:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQhRY-0002xb-50
	for grub-devel@gnu.org; Sat, 05 May 2012 12:02:55 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:36136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQhRX-0002xG-Qn
	for grub-devel@gnu.org; Sat, 05 May 2012 12:02:48 -0400
Received: by yenm8 with SMTP id m8so4309965yen.0
	for <grub-devel@gnu.org>; Sat, 05 May 2012 09:02:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=MqhJh27VdXaakrvKrpdaUgGTHAWvPtXDPJ7Polc3QQo=;
	b=XQAvQyIx50Mso9x4QGhZJPD4IOmQmmiWTYIoq9tUBsQ1bcR6XvH/YPr99gRjGCtzcr
	ty6UUJUzFr/P92NT4fTWKRgW00lCS/TX/288EMFRZtf5efwJFORIRUncI5RieLMb831s
	ISdS7o97qa+UNLEU0XhuXEYRI0dq/5CbmY99aaM8di2QCe7iphy8Ngb5DrgsycR35Yjx
	U75O/u8ABNgsq2ohG+E8eLUIQq7JFRi+M2plORzGciiDj/13JC/rShO7Ks+RrBBJWCNN
	R6vpsU1Tzq8NDt5IaGGsmz5U6CZMiZCAQ8GruD4sQQo6rcYgqkOGfVCk25hG7JetG0dW
	AtgA==
MIME-Version: 1.0
Received: by 10.43.56.196 with SMTP id wd4mr3714830icb.40.1336233765115; Sat,
	05 May 2012 09:02:45 -0700 (PDT)
Received: by 10.50.6.169 with HTTP; Sat, 5 May 2012 09:02:45 -0700 (PDT)
Date: Sat, 5 May 2012 18:02:45 +0200
Message-ID: <CAHCtW1jo_B4A0Ma3==7vaS7RV+Sgk693W2gVy+aCMheko55u7Q@mail.gmail.com>
Subject: How to modify "grub-pc/install_devices" without dpkg-reconfigure
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec531444be8153204bf4c2a93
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
X-List-Received-Date: Sat, 05 May 2012 16:02:57 -0000

--bcaec531444be8153204bf4c2a93
Content-Type: text/plain; charset=ISO-8859-1

Dear GRUB devs,
First of all, thanks for your work.

The "debconf-show grub-pc" command shows a list of parameters, including
"grub-pc/install_devices".
Where is located the file where this "grub-pc/install_devices" parameter is
located, please?
(i am searching a way to modify it, not via dpkg-reconfigure, but via a
command line without user interaction)

Regards
Yann

--bcaec531444be8153204bf4c2a93
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear GRUB devs,<br>First of all, thanks for your work.<br><br>The &quot;deb=
conf-show grub-pc&quot; command shows a list of parameters, including &quot=
;grub-pc/install_devices&quot;.<br>Where is located the file where this &qu=
ot;grub-pc/install_devices&quot; parameter is located, please? <br>
(i am searching a way to modify it, not via dpkg-reconfigure, but via a com=
mand line without user interaction)<br><br>Regards<br>Yann<br>

--bcaec531444be8153204bf4c2a93--

