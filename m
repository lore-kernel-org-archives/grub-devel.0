Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X0Yhf-0007gE-Av
	for mharc-grub-devel@gnu.org; Fri, 27 Jun 2014 12:08:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55578)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X0YhX-0007dv-8L
	for grub-devel@gnu.org; Fri, 27 Jun 2014 12:08:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X0YhR-0004iK-AN
	for grub-devel@gnu.org; Fri, 27 Jun 2014 12:08:35 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:50881)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X0YhR-0004iC-21
	for grub-devel@gnu.org; Fri, 27 Jun 2014 12:08:29 -0400
Received: by mail-la0-f54.google.com with SMTP id mc6so3056102lab.41
	for <grub-devel@gnu.org>; Fri, 27 Jun 2014 09:08:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=CxInW+RYBeID9/OKU/yCiLfPfTEQfNnUfW4+j9R/rtc=;
	b=iUbt1UWr7SJW1I91EEJqUfiM10WvDpzNoPnYFfwSejrQN/q8ADoaUle3FHTCLxnjpF
	YCYq/pIrWoDDyU9Loc0m0EeUPNR3sMNpjNPhmI9SKwJ70WQd+4UQ7FRr9q8yaM/LX83T
	wmX3ADpsnKjiMbuJ9afBWDgdKVgoDkAncBJrAjPPt6LZmzwmJ6C9kybv/BfkWzxSMZl4
	tO5qcYkRTJjM3fbTa/w52V039UshBZuT3zUNTSHD9a5LV83oFI+agAXAWDlcPLfbqSMq
	Tpq8NHRxSYJVjfnR0vwZdo4w8RR0/YSCRVmSYKKxKjskb096Xiy4hwM9/l4iS8sY3NQM
	PmBg==
X-Received: by 10.152.42.172 with SMTP id p12mr17007342lal.5.1403885307984;
	Fri, 27 Jun 2014 09:08:27 -0700 (PDT)
Received: from opensuse.site (ppp94-29-76-101.pppoe.spdop.ru. [94.29.76.101])
	by mx.google.com with ESMTPSA id
	v15sm4590823laz.45.2014.06.27.09.08.27 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 27 Jun 2014 09:08:27 -0700 (PDT)
Date: Fri, 27 Jun 2014 20:08:26 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Beeblebrox <zaphod@berentweb.com>
Subject: Re: PXE-Grub has no menu - File not found
Message-ID: <20140627200826.6b9ab414@opensuse.site>
In-Reply-To: <20140627092605.38ea0961@rsbsd.rsb>
References: <CAPSTsksdDeQd9MCvZkorguiZifdy0CL3Bnisp=rxN87uO=Fp8g@mail.gmail.com>
	<20140608092200.55f3c290@opensuse.site>
	<CAPSTsksFgcqFepLAzw0HRd2GYHcZK9Jcf8w80Woh64d26dQpVQ@mail.gmail.com>
	<20140623223943.15d2a963@rsbsd.rsb>
	<20140624181900.10517d67@rsbsd.rsb>
	<20140626195851.70df3c79@opensuse.site>
	<20140627092605.38ea0961@rsbsd.rsb>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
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
X-List-Received-Date: Fri, 27 Jun 2014 16:08:41 -0000

В Fri, 27 Jun 2014 09:26:05 +0300
Beeblebrox <zaphod@berentweb.com> пишет:

> 
> > How did you create your netboot directory and grub image? Your grub
> > requests /boot/grub/i386-pc/normal.mod, *NOT* grub/i386-pc/normal.mod.
> > It has wrong prefix.
> 
> my tftp & dhcp are running in a jail (consider it like a VM) and the
> jail(VM)'s root (data/amd64) is NFS exported so that it can be mounted
> as " / ro ".
> 
> My settings for tftp & dhcp:
> tftp: -s /boot
> dhcp for Grub: filename "grub/i386-pc/core.0";
> dhcp for btx: filename "pxeboot";
> 
> As far as boot sequence goes, the tftp + dhcp combined path as
> "/boot/grub/i386-pc/core.0" should be correct?

This path should be accessible by your tftp server. It is unlikely that
both paths are correct.
 
>                                               Netboot dir made as:
> cd /data/amd64 && grub-mknetdir --net-directory=./
> 

How /data/amd64 is related to /boot which is your tftp root?

grub-mknetdir should have printed exact instructions how you need to
configure your boot server; but it assumes that --net-directory points
to your tftp server root.

