Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGPUM-0007nk-KD
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 00:42:06 -0400
Received: from [140.186.70.92] (port=40532 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGPUJ-0007nY-5W
	for grub-devel@gnu.org; Mon, 24 May 2010 00:42:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OGPUI-0008S3-0t
	for grub-devel@gnu.org; Mon, 24 May 2010 00:42:03 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:52119)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OGPUH-0008Ry-Tm
	for grub-devel@gnu.org; Mon, 24 May 2010 00:42:01 -0400
Received: by vws3 with SMTP id 3so160224vws.0
	for <grub-devel@gnu.org>; Sun, 23 May 2010 21:42:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=jEATPQhO8wEeXWDdqZlbc7uX0N/pDRNZf9VYVV/70Tk=;
	b=IZwVIlW89vln5ChS+JA6bqiTr1KFSSkMYxXSeWDLSzxkz9N4BXuHWXxRLEOQdddwTY
	vAe9De9j3Zy0lxwGhJ1emgXMGjgrBu74vzNKr8ZrMFgQsRg2zghVjOJf/TefXCd46VXq
	LcCa8l0vx9nhuAMzw2iJZi8Bm0Lls6MVNBQ58=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=hBRLDq0A8ggg/ONg3O+y5NNlJaDeIy+MzTuZKCNlfS3Dh6yzyl/sgJne7L6HVdzXXz
	+X2VKT8xT812CM6hhorcK3iwiRUPRMEBNGVahEa0E3GnTqVF6oFIC0uqKdrZ4iLQ/sV4
	N3MxBLpzeRPyb3LaEKzQhq+E0/1xlWuQY0X0M=
MIME-Version: 1.0
Received: by 10.220.128.24 with SMTP id i24mr3385564vcs.33.1274676120330; Sun, 
	23 May 2010 21:42:00 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Sun, 23 May 2010 21:42:00 -0700 (PDT)
In-Reply-To: <4BF65BB0.6010303@gmail.com>
References: <4BF65BB0.6010303@gmail.com>
Date: Mon, 24 May 2010 08:42:00 +0400
Message-ID: <AANLkTilA_xm8u7JQJvUSiDfeF2EoblAf3ohUenjj-lqq@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Option handling in grub-mkconfig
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
X-List-Received-Date: Mon, 24 May 2010 04:42:04 -0000

2010/5/21 Gr=E9goire Sutre <gregoire.sutre@gmail.com>:
>
> The processing of option `-o' in grub-mkconfig only works when
> it is the first option.
>

IMO this issue might have been fixed in experimental branch, by
fix-cmdline-parsing (or similar) branch.  I am on travel, so I cannot
confirm this now :-(



--=20
bvk.chaitanya

