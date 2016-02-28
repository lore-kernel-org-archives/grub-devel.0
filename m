Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa2Nz-0003yQ-An
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 09:31:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55041)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa2Nw-0003yI-6d
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:31:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa2Nt-0006Wk-0l
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:31:48 -0500
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:34192)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa2Ns-0006Wa-OF
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:31:44 -0500
Received: by mail-lb0-x22b.google.com with SMTP id of3so67453307lbc.1
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 06:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-transfer-encoding:mime-version:subject:message-id:date
	:references:in-reply-to:to;
	bh=G6XS9JlE4bcriCc0HxZNORqbIkm2JmYbNI4hrlc1Azw=;
	b=Iv1n3hCUddOfQQslOy16Imrnwv/SDqMeg2ZY5q5E4mfuoGtsYw6T4XoV/yccU6745g
	XUa6TzryRNwzxMkVZ6yQzXFFnql55kbxO8fpZn5B251K7pQSfVkDhDqU5xLxrPlEXXQO
	+pS7uvr+tO8EQM1kAyvTWcgHBaDdKvyWG2LntF39wswCdzhQMQoL9+9br4OpA7eK8CSt
	17sY/As5cM0tCJGkUXTtSd7SO2YwNcW63nDBudEvgObbpPeZHfzdPYid+lDQbCzp3g7w
	kaQ7A+xXWILDBsMWi2Yzn1zH6XupeZuvRYxqpiKI47T2gYm4bbauOw6OOsdyklbEG8iI
	FEmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version
	:subject:message-id:date:references:in-reply-to:to;
	bh=G6XS9JlE4bcriCc0HxZNORqbIkm2JmYbNI4hrlc1Azw=;
	b=EYsGNIwRerR9o53hfD6vnxJ12yWvAMkWPRVtEV/G8lTQQRudJvoQJc3zkR2Dqqywm9
	pG0HI/AUtm5cMrdhEE1TeO7xww8+s8fI7Qu4orkLa0TwfPfUe1A4beMsc1I8AcWeyJUJ
	UnG8nwUWj93tLhbJxPMjnCB0vnG2Ln3wZy8WQwvZf1mX27hazA8f1dmNURDm55A9iqNh
	WdSnvT2AhCAamsJ270ngCdTODTePla9J5nccTYHK4zvLWOqX1SsuX6wc/vGYt0m9EivQ
	c4Bhw6km7Gq55YWqbglcZCBvNEl0+h2hFBmoMLFAYgL9NRdsz2RY4Gcudv/x9h2IO4K4
	FpGg==
X-Gm-Message-State: AD7BkJLGktBSc19XxNr9tSdjN0tA9rRzQIWFBm0Z9W/FdURLpRlobGtJNlsqT199R04lHQ==
X-Received: by 10.112.172.42 with SMTP id az10mr3851036lbc.128.1456669903981; 
	Sun, 28 Feb 2016 06:31:43 -0800 (PST)
Received: from [10.184.196.179] ([213.87.158.9])
	by smtp.gmail.com with ESMTPSA id
	j205sm3223048lfd.0.2016.02.28.06.31.42 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 06:31:42 -0800 (PST)
From: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Subject: Re: 2.02~beta3 release
Message-Id: <69F8B321-BD42-4DCC-A170-65B18D701734@gmail.com>
Date: Sun, 28 Feb 2016 17:31:41 +0300
References: <56D30278.1090204@gmail.com>
In-Reply-To: <56D30278.1090204@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (12H321)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22b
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
X-List-Received-Date: Sun, 28 Feb 2016 14:31:49 -0000



=D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhone

> 28 =D1=84=D0=B5=D0=B2=D1=80. 2016 =D0=B3., =D0=B2 17:21, Vladimir '=CF=86-=
coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=
=D0=B0=D0=BB(=D0=B0):
>=20
> Hello, all. I've just released 2.02~beta3. The goal of this release is
> to chase bugs so that we can move to 2.02 release. So from now on if you
> think that your patch should be included in 2.02 rather than in 2.03,
> please add [2.02] to the beginning of your email subject
>=20
> The tarball is available at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>=20
> Signed with following fingerprint:
> E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>=20
> It's also available as a signed tag grub-2.02-beta3 in official git
> repository.
>=20
> If you don't have xz support alternatively you may consider files
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>=20
>=20



You mean gz, right?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

