Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SehFu-0003SZ-JM
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2012 02:40:38 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46723)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1SehFn-0003Rf-G4
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 02:40:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1SehFi-0003Gf-Tb
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 02:40:31 -0400
Received: from mail-gg0-f169.google.com ([209.85.161.169]:44081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1SehFi-0003Ga-Mo
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 02:40:26 -0400
Received: by ggm4 with SMTP id 4so163279ggm.0
	for <Grub-devel@gnu.org>; Tue, 12 Jun 2012 23:40:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=KtYwbq2pmCyt9NcsxszQCyKi6e2K/mo6DMWtlkjJbsk=;
	b=Ym5OHhAUC2CK1mOwOmh3cRnmY5p9lLeog8KpcJcJIf/CGSbXyZc+lpv4y6LdrVEPi/
	tHpIWlK/BRi6hXhqMkeX+9AWf8fzIOVIxXOgnWtbBgTUN4d6cXZPAtgxZSWNNNAui+RC
	ILYr2JMEULolQbJR4yCKuY+8XuSW/NiLADUOt0zVhg2ZWEqFfRetrdoWOEaRhRIwzbrv
	xwPIifkBTfx+l4tkZJ1Dy+csIey+B9wjcHNdScm/ySyGc9lKBrvRuBYgI1T3yt7+Rbxz
	N+sOrpYUvCym/JOICsFNxMic3OHrICkSPou8Y5xIWu9lOnch9uMZfpKHweYyiGl1oT7h
	ZwsQ==
MIME-Version: 1.0
Received: by 10.50.237.9 with SMTP id uy9mr9944774igc.40.1339569624652; Tue,
	12 Jun 2012 23:40:24 -0700 (PDT)
Received: by 10.231.238.73 with HTTP; Tue, 12 Jun 2012 23:40:24 -0700 (PDT)
Date: Wed, 13 Jun 2012 14:40:24 +0800
Message-ID: <CADoB5KEDRPzByaynLZdpeYk6n6d3ufdL5qeNicNFUTuGQ5OSAA@mail.gmail.com>
Subject: EHCI return GRUB_USB_ERR_TIMEOUT in grub_usb_device_initialize.
From: yanxiang fang <fangyanxiang@gmail.com>
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d044786eda11ba504c254db21
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Wed, 13 Jun 2012 06:40:37 -0000

--f46d044786eda11ba504c254db21
Content-Type: text/plain; charset=ISO-8859-1

Hi, everyone.

I have just used the ehci driver in grub2. It got a error code
GRUB_USB_ERR_TIMEOUT when calling "grub_usb_device_initialize" (in
grub_usb_hub_add_dev). I have run it many times, and get the same
error code. Is this a bug?


Best regards.

Frank.

--f46d044786eda11ba504c254db21
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<pre style><pre style=3D"white-space:pre-wrap">Hi, everyone.</pre><pre styl=
e=3D"white-space:pre-wrap">I have just used the ehci driver in grub2. It go=
t a error code GRUB_USB_ERR_TIMEOUT when calling &quot;grub_usb_device_init=
ialize&quot; (in grub_usb_hub_add_dev). I have run it many times, and get t=
he same error code. Is this a bug?</pre>

<pre style=3D"white-space:pre-wrap"><br></pre><pre style=3D"white-space:pre=
-wrap">Best regards.</pre><pre style=3D"white-space:pre-wrap">Frank.</pre><=
/pre>

--f46d044786eda11ba504c254db21--

