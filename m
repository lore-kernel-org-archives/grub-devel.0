Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObXO1-0004FK-Ed
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2010 07:22:53 -0400
Received: from [140.186.70.92] (port=49988 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObXNy-0004F5-P0
	for grub-devel@gnu.org; Wed, 21 Jul 2010 07:22:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <tuco.xyz@gmail.com>) id 1ObXNx-0003Gf-SI
	for grub-devel@gnu.org; Wed, 21 Jul 2010 07:22:50 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63456)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <tuco.xyz@gmail.com>) id 1ObXNx-0003GQ-OA
	for grub-devel@gnu.org; Wed, 21 Jul 2010 07:22:49 -0400
Received: by wwb31 with SMTP id 31so85427wwb.30
	for <grub-devel@gnu.org>; Wed, 21 Jul 2010 04:22:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=/3Q0Dhorb237wVAcb/CfNeziLA2cRSXhSxl8RN/YPDI=;
	b=gr308476nM+skYQkRJALyZrNEVqtNE7HoWl5yaFbBs1hLorsMkajzdLBuNUMom7oXF
	ZukDF7Kt5IyIqI/0vpFkHVUVx2osW8DP4mKhYqCwviHPBxKTLV76TJCL3bQTA4YFzQZw
	CUsannF2oXiBrINrGavZZbSWTdnHVonh/bIDY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=nKKOpgvp0jB7gAUWtXQaCBkpkweP0/9MUviT0usBzx6JMim/d9uMyinqRt7T5VUhed
	vx821pCbIosFk05ZKGa1w/6bDVpCspbHmflxn0rgwgC1UePZN7o4d+0NDoCW9liEJ8Sv
	jdqL/Wi3Tq3F6sSnXCkQEWkd7oFG9kFhPX+tY=
MIME-Version: 1.0
Received: by 10.216.175.129 with SMTP id z1mr5893194wel.100.1279711367869; 
	Wed, 21 Jul 2010 04:22:47 -0700 (PDT)
Received: by 10.216.202.206 with HTTP; Wed, 21 Jul 2010 04:22:47 -0700 (PDT)
Date: Wed, 21 Jul 2010 13:22:47 +0200
Message-ID: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
From: Tuco <tuco.xyz@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Wed, 21 Jul 2010 11:22:52 -0000

Hello

I've been doing some experiments with ZFS on Debian GNU/kFreeBSD. My
goal is to setup ZFS as root filesystem. I setup the ZFS tools in
Debian with some tricks (my blog has detail about them:
http://tucobsd.blogspot.com/2010/07/how-to-enable-zfs-on-debian-gnukfreebsd.html),
but when trying to install GRUB in a ZFS filesystem I run into
trouble:

/usr/sbin/grub-probe: error: cannot find a device for /boot/grub (is
/dev mounted?).

I checked the command run by grub-install; in a normal (UFS) system
this command prints /dev/ad0s2.

Is this a known problem? Should I investigate? Can you give some guideline?

