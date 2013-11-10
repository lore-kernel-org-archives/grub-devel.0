Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfWAO-0007V2-OF
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 09:39:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38306)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfWAH-0007Qr-CW
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:39:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfWAB-0003vp-Hr
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:39:01 -0500
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:45487)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VfWAB-0003va-6p
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:38:55 -0500
Received: by mail-lb0-f177.google.com with SMTP id u14so2654261lbd.36
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 06:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=bDyqU4RjkJMOWoUgjc4cYLtsRyk1MKPxv/BIjhFQapE=;
	b=OoNpKH9VRlS1ZKi4fzOFPa5/sNe8pHypPT00C4ixgmFqGZdp/YIjs7o4V1YtLEA6vh
	g1+AW4pgWe7d1WUDzV5ckqWtW2R4D7Oeb5ZNsig6nbbEMpDVLH8/Gjc/+uenOYSxNJJd
	4eU4SVJCpJi//VPG5MmTXKhd0suUdSCsYjbZe4wW7oJtv2bsOzvER9uSFZ7Bh4KyeSRZ
	ax6fG6ZhdKTLnmK9U51u/lCzjt1YEMbJursBS8kEQ1lf4GfW71MoFZxm1T1vl5RfDLSV
	hVZ6ST5Jr3E6FtB5uOAzvcprYOvL4kU47bjMfCtRdnek2j2OOvOZrbyVZc7GQWpsMaX+
	lVZw==
X-Received: by 10.152.121.3 with SMTP id lg3mr18920572lab.0.1384094334079;
	Sun, 10 Nov 2013 06:38:54 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id xf2sm7985834lbb.4.2013.11.10.06.38.53
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 06:38:53 -0800 (PST)
Date: Sun, 10 Nov 2013 18:38:52 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] document GRUB_DISABLE_SUBMENU
Message-ID: <20131110183852.10035707@opensuse.site>
In-Reply-To: <527F9151.6000906@zen.co.uk>
References: <5276D8EA.6050305@gmail.com>
	<1383568994-3969-1-git-send-email-arvidjaar@gmail.com>
	<52779DFC.80107@gmail.com> <20131104182741.28ac7cc4@opensuse.site>
	<5277C6AB.5090808@gmail.com>
	<20131110172010.086e28cf@opensuse.site>
	<527F8BBC.4050203@gmail.com> <527F9151.6000906@zen.co.uk>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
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
X-List-Received-Date: Sun, 10 Nov 2013 14:39:07 -0000

В Sun, 10 Nov 2013 13:59:45 +0000
Barry Jackson <zen25000@zen.co.uk> пишет:

> 
> Is it not inconsistent to use  y/n for GRUB_DISABLE_SUBMENU when all 
> other variables accept true/false ?
> 

GRUB_ENABLE_CRYPTODISK is y/n as well. Both were not officially
documented up to now so I'm fine with changing it. Feel free to submit
a patch :)

