Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9LYk-0004Dx-55
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2014 17:55:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X9LYY-0004A8-Vx
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:55:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X9LYT-0000lv-13
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:55:38 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:37274)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X9LYS-0000lg-Pi
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:55:32 -0400
Received: by mail-wi0-f181.google.com with SMTP id bs8so4850820wib.2
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 14:55:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=d50EfoNH9Hm1moEe1tPNUtSbqFFR0fIUsNDpcA59Q8s=;
	b=GOxNQeH6w/rXbm2TIZXHcHDE0OjoA8Ocur3Bn/jWgi2Rk424P+rpmAJzHlIqUNjydO
	auawgQTeK+Yat8ZvNGc9fnocXgEAPmTCpQdFvDBDz24yDMjGIhRu+uhB8xqV2RYL6VBi
	WFqaYTnRaQy/r5tY82qKk9Zu5FWqtWNfMtGPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=d50EfoNH9Hm1moEe1tPNUtSbqFFR0fIUsNDpcA59Q8s=;
	b=QVLrp+U3KZrumGIjnpneu8r4zIHE0fv3aIHqwHM9j9FTzr1HejoOhDicY8OSNyNGiz
	MmBAj24LVlFDKTUms6xNP7+KdI12VtAHStzZM4MProH8k17TVIxQlWWcUJh1rFJveujd
	N3xPr3ru1jW114g4nlvvlTChUbK4x0p2+jbGQl0p5bMUuklECl7f2j0qEoFX8ndPhiVe
	pHY8+8II8xDKxXhGLx0Q0f/jn8r+F35yli2FPe76wrU6ab8yCNiNMYERZZLFfD6JzP8d
	oGgqc4kfC2zAyK7FPaX4KEfqLPnEtAnFBNvciHo8518tEGhz7V9LvCDfVHgCf/pWUv3I
	YkKQ==
X-Gm-Message-State: ALoCoQne0y5nAm9FkQVOvMUiDTOR2d5kA18lbIfeyGz7dzlpkXYflAI2FtZIvoH+Hx8/doPmR0dx
X-Received: by 10.180.105.202 with SMTP id go10mr8565213wib.66.1405979731216; 
	Mon, 21 Jul 2014 14:55:31 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.217.207]) by mx.google.com with ESMTPSA id
	es1sm46335461wib.16.2014.07.21.14.55.29 for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 21 Jul 2014 14:55:30 -0700 (PDT)
Date: Tue, 22 Jul 2014 00:55:25 +0300
From: "Raif S. Berent" <rsb@berentweb.com>
To: Ben Hildred <42656e@gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
Message-ID: <20140722005525.0872c093@rsbsd.rsb>
In-Reply-To: <CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb> <53CD678D.6090704@gmail.com>
	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 21 Jul 2014 21:55:45 -0000

> Debian has no provisions for booting iso images from a server.=20
The regular live iso also fails to boot from HDD with loopback. As
posted somewhere along the thread, it seems that debian's loopback
kernel module must be extracted and placed on the HDD. Then one must
interrupt the install, drop to a shell, load debian's loopback module,
mount the debian iso with loopback and exit the shell. Only then will
the iso-loopback install work.

I'm not claiming to be correct - it's just what I read and the iso
file's behavior seems to support the theory.

> The netboot images work just fine. (including live images)
Yes, but this is a "minimal image" as I understand and additional
binaries (for example if you want an lxde desktop) will be downloaded.
That's fine for a single install, but requires re-download of same
packages should one aim to install on several systems.

If there is one, I have not come across a desktop (gnome/kde/lxde) live
image+netboot iso file in the repository.

