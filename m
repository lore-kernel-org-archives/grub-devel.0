Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bfc3Y-0005Di-IT
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2016 20:10:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1bfYNj-0005I9-Db
	for grub-devel@gnu.org; Thu, 01 Sep 2016 16:14:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1bfYNe-00055C-0r
	for grub-devel@gnu.org; Thu, 01 Sep 2016 16:14:38 -0400
Received: from mail-ua0-x236.google.com ([2607:f8b0:400c:c08::236]:35046)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1bfYNd-000556-RF
	for grub-devel@gnu.org; Thu, 01 Sep 2016 16:14:33 -0400
Received: by mail-ua0-x236.google.com with SMTP id i32so160352946uai.2
	for <grub-devel@gnu.org>; Thu, 01 Sep 2016 13:14:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=canonical-com.20150623.gappssmtp.com; s=20150623;
	h=from:mime-version:date:message-id:subject:to;
	bh=FItdGeqtPpbv+/418tcBxhNOMNHQeu2oQW6Eainc9UY=;
	b=s6hC+abJDijRz3olxnfKcVGUAPsOBm6umWlJJKy87hptUu+HXExJKXJJfnC51DrJfT
	f44m14VT4pyc3LyZThUahrgdmndGFSUH0VXN7NkBSPMl+5+X+n2ViQFdGqIS2pEBze3I
	BZb95/OVpJuD1zFkLd7VkrbXJmo3EDlSrjfQOhiUssYDpys2BrVe7EB6Q8MSKvKfOCyF
	hq5Fp+AgaHNsis/kaCU2U3eVV3P9PcQbfT6nTiCav+/be5i2th7yN4sdgAwM2up+6eo8
	7r2ihAMpNsx1YI46Z1Ifcl0koRzRkqEeX0cSkPQe5rTC3FAYlwE4HwBb5TUnl0pO+3UX
	uukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:mime-version:date:message-id:subject:to;
	bh=FItdGeqtPpbv+/418tcBxhNOMNHQeu2oQW6Eainc9UY=;
	b=mp5QXBIJwg4OOxDQOYXPzNqTo7C61A4C1wk0vNjjbcP64nZO1rDPH04FqcjPzRkB4l
	uL5NjIQPEx4+gNtcsbepktOo4vpb3bDRmC+ABommyhgKbIYXg0y78cen7NEjaMAByAyP
	D2mKgee8OWChwjCVIxLTf8hDL1QmiVTqEjIjb6sN8nZw9gAY6U4yooh1fI7Tf7N4C32m
	06kyD4jFoUZmENMsvlpADk08Diyg000IVSjBhgj6cmSc+nBo24Bvyztkyd8rl7xf2QrH
	/jC/+LmY+SFdk5YPc/hE8DrMttrovxRVRVTT59AgELUIfWsBs4R3fR7x38cAyVMS6I0W
	RnJw==
X-Gm-Message-State: AE9vXwPHx6D5tZPKN+re+sW4JwRcUccO4WsCt9EqflF8K5ZxvNvO3/KkSmobihGm5aQvz7es
X-Received: by 10.159.37.225 with SMTP id 88mr9423943uaf.130.1472760872690;
	Thu, 01 Sep 2016 13:14:32 -0700 (PDT)
Received: from mail-vk0-f53.google.com (mail-vk0-f53.google.com.
	[209.85.213.53]) by smtp.gmail.com with ESMTPSA id
	a192sm1117610vke.27.2016.09.01.13.14.32 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Sep 2016 13:14:32 -0700 (PDT)
From: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
X-Google-Original-From: Mathieu Trudel-Lapierre <cyphermox@ubuntu.com>
Received: by mail-vk0-f53.google.com with SMTP id v189so5641366vkv.1
	for <grub-devel@gnu.org>; Thu, 01 Sep 2016 13:14:32 -0700 (PDT)
X-Received: by 10.31.86.129 with SMTP id k123mr10641462vkb.111.1472760871784; 
	Thu, 01 Sep 2016 13:14:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.103.26.67 with HTTP; Thu, 1 Sep 2016 13:14:31 -0700 (PDT)
Date: Thu, 1 Sep 2016 16:14:31 -0400
X-Gmail-Original-Message-ID: <CACfMzvr_cuf02-T3QZfOLtZ1rBqVLyj=7P00+ViqAHSBnMKHJQ@mail.gmail.com>
Message-ID: <CACfMzvr_cuf02-T3QZfOLtZ1rBqVLyj=7P00+ViqAHSBnMKHJQ@mail.gmail.com>
Subject: Trouble booting EFI grub binaries built using binutils 2.27.
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a114e1ca49a1d49053b77dc9d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::236
X-Mailman-Approved-At: Thu, 01 Sep 2016 20:10:03 -0400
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
X-List-Received-Date: Thu, 01 Sep 2016 20:14:40 -0000

--001a114e1ca49a1d49053b77dc9d
Content-Type: text/plain; charset=UTF-8

Hi,

Is anyone else having issues booting grub EFI images when grub has been
built using binutils 2.27?

The build completes successfully, but then I get the following error at
boot:

no symbol table
Aborted. Press any key to exit.

I don't have anything else to report unfortunately; but rebuilding with
binutils 2.26.1 seems to work correctly. My best bet is that there is some
difference in how things are done in objcopy, but I'm not sure.

Kindly,

Mathieu Trudel-Lapierre <cyphermox@ubuntu.com <mathieu.tl@gmail.com>>
Freenode: cyphermox, Jabber: mathieu.tl@gmail.com
4096R/65B58DA1 818A D123 0992 275B 23C2  CF89 C67B B4D6 65B5 8DA1

--001a114e1ca49a1d49053b77dc9d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div><div><div>Hi,<br><br></div>Is anyone e=
lse having issues booting grub EFI images when grub has been built using bi=
nutils 2.27?<br><br></div>The build completes successfully, but then I get =
the following error at boot:<br><br></div>no symbol table<br></div>Aborted.=
 Press any key to exit.<br><br></div>I don&#39;t have anything else to repo=
rt unfortunately; but rebuilding with binutils 2.26.1 seems to work correct=
ly. My best bet is that there is some difference in how things are done in =
objcopy, but I&#39;m not sure.<br><br></div>Kindly,<br><div><div><br clear=
=3D"all"><div><div><div><div><div><div><div><div><div class=3D"gmail_signat=
ure" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><span><div><div di=
r=3D"ltr">Mathieu Trudel-Lapierre &lt;<a href=3D"mailto:mathieu.tl@gmail.co=
m" target=3D"_blank">cyphermox@ubuntu.com</a>&gt;<br>Freenode: cyphermox, J=
abber: <a href=3D"mailto:mathieu.tl@gmail.com" target=3D"_blank">mathieu.tl=
@gmail.com</a><br>4096R/65B58DA1 818A D123 0992 275B 23C2 =C2=A0CF89 C67B B=
4D6 65B5 8DA1</div></div></span></div></div></div>
</div></div></div></div></div></div></div></div></div></div>

--001a114e1ca49a1d49053b77dc9d--

