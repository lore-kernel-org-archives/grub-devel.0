Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cptbm-0003T7-DG
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2017 05:28:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cptbk-0003Ru-Bq
	for grub-devel@gnu.org; Mon, 20 Mar 2017 05:28:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cptbe-00027M-TJ
	for grub-devel@gnu.org; Mon, 20 Mar 2017 05:28:08 -0400
Received: from mail-ua0-x22f.google.com ([2607:f8b0:400c:c08::22f]:33033)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cptbe-00027H-Of
	for grub-devel@gnu.org; Mon, 20 Mar 2017 05:28:02 -0400
Received: by mail-ua0-x22f.google.com with SMTP id u30so72633162uau.0
	for <grub-devel@gnu.org>; Mon, 20 Mar 2017 02:28:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=6tLztNqfWvq6w8jMXA6Fq/if0TbFUn+XTVagt63C7vA=;
	b=aidzx76KT+gmKcAzMajOTc0fnE1Yfv/6Jt3XZFg8VfRg7zNENxT6qxt4vYZXDZ4Mvt
	pXd9OF7gfa/zXYtOTun5/ukGOs70Y50NXPwQgiLdZKa4kIi97BDP3GRZrp828c+oLE4G
	HA7+BYIL+VYMxx8x0L8pGOOfqtxUwmIUuMLJiHph8rUohCGi/c97X6sxOIQxY6YIZd11
	RCoLUl+Ev1NRV751Y1NqvFBj1Uzy6Q+QFQso564uG7qlHh1mC3IhCJ5Ocv48SfLgxKHH
	lPC+hO9RvhBT1T6UQAyKeV/PjhBek3+9sdaOLxCZiSFn22vFNBBLhUJaQU9MDmg5bdfV
	8F3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=6tLztNqfWvq6w8jMXA6Fq/if0TbFUn+XTVagt63C7vA=;
	b=e/YLQLNXI34qDHEB6O0wW5OgBV92sCuQ3MnWOOGH7rWC5JkgCTgRSD6PQ7dqtG1ZLa
	JpXfubraxvak/YKZSYZzKv4huf1I9da/x5Zk6en1ALTvOzHxJA44+R1YYwk7fGu435tq
	ishu2qimdGzrR4UqvGQyUIVXezCB5kU2Pp/yj71ehUFzTxbGxoyZi+9GhDqMWpP0PN1o
	hw2x9PARI9ckP7hqNIWg0KO4f5LboTa/k41rl2/uIyB585bxPd9inVKxDabt66u9ZunF
	ii3Wy6MtvIoWlNDJJe8XJqFLBTVjItBUqtAN9bQbZIr4kZ1L4uqDpKSs7nEXio7mW+yL
	6I/A==
X-Gm-Message-State: AFeK/H2MF74wj8aTIXJfzCu4n9Z/53LZ8pUT8jIMihxFDWzQAPOZYrNig2tOXpbnbeKni0cGuDPazfUU6fys/w==
X-Received: by 10.176.23.66 with SMTP id k2mr11587328uaf.23.1490002081882;
	Mon, 20 Mar 2017 02:28:01 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Mon, 20 Mar 2017 02:28:01 -0700 (PDT)
From: Gailu Singh <gailu96@gmail.com>
Date: Mon, 20 Mar 2017 14:58:01 +0530
Message-ID: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
Subject: Disable graphics completly
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f40304361abcce28be054b262472
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22f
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
X-List-Received-Date: Mon, 20 Mar 2017 09:28:09 -0000

--f40304361abcce28be054b262472
Content-Type: text/plain; charset=UTF-8

Hi Experts,

We are using coreboot + grub to load Linux. We display splash screen in
coreboot but this splash screen is wiped out by GRUB. Our requirement is to
continue same splash screen (loaded by coreboot) on display until Linux
booting is completed. Grub console/menu is needed on on serial port but not
on display

Is this possible? If yes how can I achieve it in grub.cfg.

Thanks in Advance

--f40304361abcce28be054b262472
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Experts,<br></div><div><br></div><div>We are using=
 coreboot + grub to load Linux. We display splash screen in coreboot but th=
is splash screen is wiped out by GRUB. Our requirement is to continue same =
splash screen (loaded by coreboot) on display until Linux booting is comple=
ted. Grub console/menu is needed on on serial port but not on display</div>=
<div><br></div><div>Is this possible? If yes how can I achieve it in grub.c=
fg.</div><div><br></div><div>Thanks in Advance</div></div>

--f40304361abcce28be054b262472--

