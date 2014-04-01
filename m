Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WUtSc-0006gx-Qt
	for mharc-grub-devel@gnu.org; Tue, 01 Apr 2014 03:50:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40169)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WUtSR-0006I1-Qa
	for grub-devel@gnu.org; Tue, 01 Apr 2014 03:50:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WUtSI-0005Qd-Ed
	for grub-devel@gnu.org; Tue, 01 Apr 2014 03:50:07 -0400
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:60643)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WUtSI-0005QU-9W
	for grub-devel@gnu.org; Tue, 01 Apr 2014 03:49:58 -0400
Received: by mail-ob0-f170.google.com with SMTP id uz6so10521367obc.15
	for <grub-devel@gnu.org>; Tue, 01 Apr 2014 00:49:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:mime-version:content-type
	:content-disposition:user-agent;
	bh=vs8lVUudFXD092UVyu9sxbfFE5SHt4hzVav4iNAHNUI=;
	b=t4mxtxB1M55xY8o4F+P628Q/dbtqOWLgQ8deNtCs3APU/GZ/tBPuvZVyBF8nq1qHnJ
	cD5ZNsHwFuM2fv3tfm5etIMrYo6FnOQ5nV7pmbgsUpoiuHVRtsFdFMhRDnWFaApjlwJy
	L6y3mmpymSlu1ooqtxhZZKFXV9cmUHLTU+01w526NlhndugAzZxSSfvnARl74UM/B3M9
	zqzJw61yywaYJFTEnVDeUCtoTEyEDPvizW4ApI9uT+iqrdsS/Oxh/ZoU45EBZEtD8W9o
	rXoYy/HcSFkUsg0h1uCQ4XbXHvwbp705VeOZKveCtz4n9WaUxAIm33HjlBZxRAL3zv+c
	flJw==
X-Received: by 10.182.87.42 with SMTP id u10mr26650300obz.22.1396338597285;
	Tue, 01 Apr 2014 00:49:57 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id fj1sm72189230oeb.5.2014.04.01.00.49.54
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 01 Apr 2014 00:49:56 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 1 Apr 2014 15:46:22 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: pvgrub2 and old grub menu.lst
Message-ID: <20140401074548.GB28903@linux-dsax.tai.apac.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Tue, 01 Apr 2014 07:50:16 -0000

While trying to boot xen pv guest with old grub config (menu.lst),
the pvgrub2 loads it's menu successfully, but when you attemp to boot
the kernel it failed with the following message. 

  error: couldn't load file /boot/vmlinuz-3.0.76-0.11-xen.
  error: you need to load the kernel first.

  Press any key to continue..."

The kernel is there and boots fine with pygrub.

After some investigation, it boils down to the menu.lst has explicitly
set it's root device to (hd0,1) and therefore the root device is not
recognized by pvgrub2.

title Xen -- SUSE Linux Enterprise Server 11 SP3 - 3.0.76-0.11
  root (hd0,1)
  kernel /boot/vmlinuz-3.0.76-0.11-xen root=/dev/xvda2 resume=/dev/xvda1
splash=silent showopts initrd /boot/initrd-3.0.76-0.11.xen

I'd like to know whether old grub configuration is considered or planned
to work with pvgrub2 ? And is it a viable suggestion to have (hdX,Y) a
valid xen disk name because it's quite common in some existing configs ?

Thanks,
Michael

