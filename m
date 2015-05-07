Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqQPH-0001gD-FZ
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 14:20:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YqQPE-0001ez-W7
	for grub-devel@gnu.org; Thu, 07 May 2015 14:20:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YqQP8-0005nO-DT
	for grub-devel@gnu.org; Thu, 07 May 2015 14:20:20 -0400
Received: from mout.gmx.net ([212.227.15.19]:50394)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YqQP8-0005my-3g
	for grub-devel@gnu.org; Thu, 07 May 2015 14:20:14 -0400
Received: from scdbackup.webframe.org ([91.63.108.127]) by mail.gmx.com
	(mrgmx002) with ESMTPSA (Nemesis) id 0MUoma-1Ykxo818E0-00YCui for
	<grub-devel@gnu.org>; Thu, 07 May 2015 20:20:12 +0200
Date: Thu, 07 May 2015 20:19:38 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue problems in argp_parse
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <554B795D.5080403@gmail.com>
In-Reply-To: <554B795D.5080403@gmail.com>
Message-Id: <19157569280390199319@scdbackup.webframe.org>
X-Provags-ID: V03:K0:07PhAF2gHbmcxr6Ruho29YCw2thXAKsWkHDJ3HXmsY9aa7FokP/
	Q2R+fHsKtBMYaLh9pcjcKylu0Z1bieJgQFMOLRBmrf5H+AKdyDUPuj6kvThW8pOevZ4xFSg
	ju4y6ffAJasDedRATKETHaiDMAppkcsGPGtmX3cgKKNjhoB21AqjCQbYTBohQp0Tqucd+U2
	WVeHFlT4equCQL7Y7igrA==
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.15.19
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
X-List-Received-Date: Thu, 07 May 2015 18:20:21 -0000

Hi,

> Can we have --grub* space?

No hard collision to see in the man pages of xorriso and xorrisofs. 

Except the word "grub" with command -boot_image,
there are only some--grub2-* options of -as mkisofs:
  --grub2-boot-info
  --grub2-mbr
  --grub2-sparc-core
All three are supposed to be under control of grub-mkrescue,
and not of its caller. So their use as addon arguments can be
considered as having been discouraged since the beginnings
of grub-mkrescue.


Have a nice day :)

Thomas


