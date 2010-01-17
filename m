Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWayd-00083G-Di
	for mharc-grub-devel@gnu.org; Sun, 17 Jan 2010 14:39:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWayb-000838-8X
	for grub-devel@gnu.org; Sun, 17 Jan 2010 14:39:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWayV-00081Z-SL
	for grub-devel@gnu.org; Sun, 17 Jan 2010 14:39:55 -0500
Received: from [199.232.76.173] (port=53933 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWayV-00081R-AJ
	for grub-devel@gnu.org; Sun, 17 Jan 2010 14:39:51 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:59481)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NWayU-0001ES-PD
	for grub-devel@gnu.org; Sun, 17 Jan 2010 14:39:51 -0500
Received: by fxm28 with SMTP id 28so269458fxm.26
	for <grub-devel@gnu.org>; Sun, 17 Jan 2010 11:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5JYhxoTYDVymgEqsHyy476cI7FTH7VZWxIQ1ZvfbXok=;
	b=WznMKxiKm0cbIUCrZdYBumEKa097mmhtQfsx3dWHPmyteT6nPl6BHI4DjV7IQ8Qrzb
	VALRnv/Lb+WwOzy2Xv78N4AZcy0TyGvFZnPhRA5GRpWF4BRRJcxPUR/I+EAnZWl6rAta
	OQQyUtcjhdTYsPruP8GojQfBKVqVXZH3lCcHg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BDc4ZMgny4EDPKtz7whURT0yMGxFX0mVEunyfMqllQpnXjW/xXxJDfiefuPm5bSwdb
	iKwbMt6yfQKJ7RULcAN/NgI8J1rFnBtA6GEFfKy573FOtLYf9OOeuzZgT9OSJ5g4shRr
	rzZDPJPu0u0W6HjiOVieW8WFxoIu1C7KHR1pk=
MIME-Version: 1.0
Received: by 10.239.159.203 with SMTP id z11mr507193hbc.183.1263757188318; 
	Sun, 17 Jan 2010 11:39:48 -0800 (PST)
In-Reply-To: <20100117182205.GA9602@thorin>
References: <4B4F4C05.8070003@gmail.com> <20100115161507.GA22087@thorin>
	<4B5350A8.5040108@gmail.com> <20100117182205.GA9602@thorin>
Date: Sun, 17 Jan 2010 13:39:48 -0600
Message-ID: <2e59e6971001171139t6e160e62racf34f08c3a38449@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [multiboot] command-line format
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Jan 2010 19:39:58 -0000

> Also, I firmly believe that we shouldn't be satisfied with flawed solutio=
ns
> just because they're part of our legacy baggage. =C2=A0We can do better t=
han this
> because Free Software is more flexible and more powerful. =C2=A0For examp=
le, NetBSD
> can distribute its own version of GRUB and patch it, and coordinate an
> interface change between GRUB and its kernel, etc.

I think a bootloader with "universal" in its name should be doing
everything possible to avoid this.  If I want to multiboot between
Linux, NetBSD, OpenSolaris, and OpenBSD, do I load my MBR with the BSD
fork of GRUB, the Linux fork of GRUB, or the Solaris fork of GRUB?

This really is a non-solution.

I think that defaulting the first parameter to the value used by what,
90% of kernels, but providing a way to override it (I like the
variable idea) will be the least surprising for users.  The path is
filesystem-relative anyway, so GRUB isn't required to know how the
kernel names its devices, nor do changes to grub device addressing
change the parameter passed.

But the current behavior requiring the user to explicitly specify the
0th parameter certainly works, and if the format is to be changed then
during the switch from GRUB Legacy to GRUB2 is the ideal time to do
it.


