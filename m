Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3nbH-00054U-5W
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 09:07:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56073)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3nb7-00053s-NP
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:07:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3nb0-0003KF-Db
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:07:05 -0500
Received: from mout.gmx.net ([212.227.17.22]:65494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3nb0-0003K7-3k
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:06:58 -0500
Received: from scdbackup.webframe.org ([87.167.175.77]) by mail.gmx.com
	(mrgmx003) with ESMTPSA (Nemesis) id 0MYx2x-1VpgbT0haF-00Vcxd for
	<grub-devel@gnu.org>; Thu, 16 Jan 2014 15:06:56 +0100
Date: Thu, 16 Jan 2014 15:05:44 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <20140116124937.GP5883@riva.ucam.org>
In-Reply-To: <20140116124937.GP5883@riva.ucam.org>
Message-Id: <701645057540198427@scdbackup.webframe.org>
X-Provags-ID: V03:K0:lbkaFvv34WXIrCaICOO2hfjgg/dybAKLXDefZxv9cgUo6axbx2R
	J4HwWXa53i4E99NI355+j+SPaX6v/XU2YERf/WLWoo+wQuyF+7svcL5jAfUPtKCbFU0j00D
	9WER7juaBDprWGwBrdTkVisldBpPIhiU7xTcMU/3OHoB15GTbQpNFcvf5P5/mCye6Wg94vK
	BF0ZEWad3xidyEM2SnPDA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Thu, 16 Jan 2014 14:07:13 -0000

Hi,

> +    mkrescue_args="${mkrescue_args} -- -no-pad"

This "--" is most probably not what you want.

man grub-mkrescue says (and xorriso indeed does it):

  "Option -- switches to native xorriso command mode."

But -no-pad is not a native xorriso command.

  $ xorriso -as mkisofs -- -no-pad

throws

  xorriso : FAILURE : Not a known command:  '-no-pad'

Better do it without the double-dash so that it gets
interpreted by the mkisofs emulation which knows it
as option:

  mkrescue_args="${mkrescue_args} -no-pad"


Have a nice day :)

Thomas


