Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXn9z-0003iA-IH
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 09:37:59 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXn9x-0003ho-Do
	for grub-devel@gnu.org; Mon, 03 Jun 2019 09:37:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hXn9w-0002K9-AJ
	for grub-devel@gnu.org; Mon, 03 Jun 2019 09:37:57 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e]:44480)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sonnie.hook@gmail.com>)
	id 1hXn9w-0002GD-3N
	for grub-devel@gnu.org; Mon, 03 Jun 2019 09:37:56 -0400
Received: by mail-ed1-x52e.google.com with SMTP id b8so26951546edm.11
	for <grub-devel@gnu.org>; Mon, 03 Jun 2019 06:37:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=iFOZ5lAt915Y9M8y4LPNY5xGmJ0QnE5wWLtXLacs4S4=;
	b=bL5/cK27X514zDsMPLmBZG2xWsKOu9rAQB5vCdQj8zHfy/qrznAdCr/rUduKm5ILcB
	rcpSSAGfc+qff8A6VCHreBx1y0l/g8QSNgECXx2fEC4lrXxZt94+Xun60ebJguba8NfN
	cmWJcm8C/EEdYsZ1PBfU8U6awKhGi6llycsevPvZtOWkR5mLtXBZWsBlPa5ymJluF4WT
	GEKaOhMKpFENAjpBRdwhmDdbE3b14AS1AHRYJdzoPKOiJeIie5bzSo6nbAgHW7JVhZYs
	2QFlRE7q5YeXtfZSVzZVrqtKccVkhd8Inn8hPntoswoB5OpOhPEAfa74rpL9Ju53apFI
	atcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=iFOZ5lAt915Y9M8y4LPNY5xGmJ0QnE5wWLtXLacs4S4=;
	b=t77XxLwHu4HFOXfF8YWJ28uj766EeLeYj5CF0odkqTMcu1//rvAs4FAc0KxoJb8kzk
	l7klwBYCEZJO4CjJLxMkAqvv2lEMtmi9gSfOIAbo1yY9klPki0SwLeGT6/G/0i+Uw/R7
	2wT+i2HUk1eR1tI8eIhJGgSLvrJwcBgYaV+laeBeAJlTLPBo7Ykk8Ys4US8AN4+UPcli
	ACwV/1+ygMeP9fG0iP3AihKq875md492IO3VnPUPvJ82AowJ9MtLcZTxi5EkuUIqgnJN
	wdQ0GBCLrzHx9at9hZGVKrdlCo6XAG6v/wzb4sqR9AR82qbR2GfkTNvsAQw32GbzeCzm
	7O5w==
X-Gm-Message-State: APjAAAU66kQxetBJgg6W5cMxEbyOCcgvzcwptflfi4sOk06u1w05LNH7
	3uQN6tCmSa4jnKjYRncT4r4fkRXq/2zzFcWbgJ8d2/xtLtM=
X-Google-Smtp-Source: APXvYqz0jAeRoXJN+sUh7Xn3k4Qas3CO0ENv0QxeQUN42lOXl6ZUdQ5JlguG17VPYsHDqkQM2HmtrOs5jpeaJAzpG6w=
X-Received: by 2002:a50:9164:: with SMTP id f33mr3908684eda.288.1559569074226; 
	Mon, 03 Jun 2019 06:37:54 -0700 (PDT)
MIME-Version: 1.0
From: Sonnie Hook <sonnie.hook@gmail.com>
Date: Mon, 3 Jun 2019 21:37:42 +0800
Message-ID: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
Subject: GRUB failed to install on Fujitsu M10-4
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000ac07f9058a6b7821"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52e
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
X-List-Received-Date: Mon, 03 Jun 2019 13:37:58 -0000

--000000000000ac07f9058a6b7821
Content-Type: text/plain; charset="UTF-8"

When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4, everything
seemed OK except that the GRUB installation reported an EFI warning. I
forced to install GRUB on /dev/sda, finally the installation finished
without any error...but failed to boot with "Can't open boot device".

Then I re-installed the whole OS and before rebooting, I executed a shell
and tried to find the real OBP boot path.
# chroot /target grub-ofpathname /dev/sda
grub-ofpathname: error: failed to get canonical path of `/sys/block/sda'.

It seemed that there was something wrong with GRUB installation , so I
manually executed:
# chroot /target grub-install  --force-extra-removable --force "/dev/sda"
Installing for sparc64-ieee1275 platform.
/proc/devices: fopen failed: No such file or directory
Unknown device "/dev/sda2": No such device
Unknown device "/dev/sda1": No such device
Unknown device "/dev/sda1": No such device
Unknown device "/dev/sda2": No such device
Unknown device "/dev/sda1": No such device
Unknown device "/dev/sda2": No such device
Unknown device "/dev/sda3": No such device
Unknown device "/dev/sda2": No such device
/proc/devices: fopen failed: No such file or directory
Unknown device "/dev/sda2": No such device
/proc/devices: fopen failed: No such file or directory
Unknown device "/dev/sda2": No such device
/proc/devices: fopen failed: No such file or directory
Unknown device "/dev/sda2": No such device
Installation finished. No error reported.

I have spent several days on the installation. Please help me!

--000000000000ac07f9058a6b7821
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">When installing Debian SPARC 10.0(2019-05-24) on=C2=A0Fuji=
tsu M10-4, everything seemed OK except that the GRUB installation reported =
an EFI warning. I forced to install GRUB on /dev/sda, finally the installat=
ion finished without any error...but failed to boot with &quot;Can&#39;t op=
en boot device&quot;.<div><br></div><div>Then I re-installed the whole OS a=
nd before rebooting, I executed a shell and tried to find the real OBP boot=
 path.=C2=A0</div># chroot /target grub-ofpathname /dev/sda<br>grub-ofpathn=
ame: error: failed to get canonical path of `/sys/block/sda&#39;.<div><br><=
/div><div>It seemed that there was something wrong with GRUB installation ,=
 so I manually executed:</div># chroot /target grub-install =C2=A0--force-e=
xtra-removable --force &quot;/dev/sda&quot;<br>Installing for sparc64-ieee1=
275 platform.<br>/proc/devices: fopen failed: No such file or directory<br>=
Unknown device &quot;/dev/sda2&quot;: No such device<br>Unknown device &quo=
t;/dev/sda1&quot;: No such device<br>Unknown device &quot;/dev/sda1&quot;: =
No such device<br>Unknown device &quot;/dev/sda2&quot;: No such device<br>U=
nknown device &quot;/dev/sda1&quot;: No such device<br>Unknown device &quot=
;/dev/sda2&quot;: No such device<br>Unknown device &quot;/dev/sda3&quot;: N=
o such device<br>Unknown device &quot;/dev/sda2&quot;: No such device<br>/p=
roc/devices: fopen failed: No such file or directory<br>Unknown device &quo=
t;/dev/sda2&quot;: No such device<br>/proc/devices: fopen failed: No such f=
ile or directory<br>Unknown device &quot;/dev/sda2&quot;: No such device<br=
>/proc/devices: fopen failed: No such file or directory<br>Unknown device &=
quot;/dev/sda2&quot;: No such device<br>Installation finished. No error rep=
orted.<div><br></div><div>I have spent several days on the installation. Pl=
ease help me!</div></div>

--000000000000ac07f9058a6b7821--

