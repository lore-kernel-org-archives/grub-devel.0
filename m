Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVtsa-0005LH-3j
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 22:29:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVtsP-0005J4-Ex
	for grub-devel@gnu.org; Thu, 03 Apr 2014 22:29:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVtsF-0007p4-5X
	for grub-devel@gnu.org; Thu, 03 Apr 2014 22:29:05 -0400
Received: from mail-lb0-x22d.google.com ([2a00:1450:4010:c04::22d]:62719)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVtsE-0007ow-UK
	for grub-devel@gnu.org; Thu, 03 Apr 2014 22:28:55 -0400
Received: by mail-lb0-f173.google.com with SMTP id p9so2005675lbv.32
	for <grub-devel@gnu.org>; Thu, 03 Apr 2014 19:28:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=wRJyd667bUJUna0/211AJlSbD+1vrHpTGiRSRzTmfd8=;
	b=ZBDhzeYy31PXqary/vJ+N3pfF8jh8OVYy50k9zjpBmwDho0lex3k1vhvu5AjtAOh1P
	rzYqMx9xDPlI5SuZiiqUB5R4Y9ptdsqrGjLFTdVJQ8GuW8Z38DTDrCzuzNFRnr/KfKib
	4tlCrYGuOMmrS5wObbeWWv65Yo/nrDHfWb5j35NUvYFQWtx0DOadz80VOENssLnsEkLx
	pmu1yCZe69mDAy7WjoC4DsKwCjU8SLwocMCqls11xoTsdXPEI6iZD2CjGi0KhDiVb1II
	2mRPiEyv3l/jOieRsb7tvh+fpnu5utjz1Whomm3Ef9Xa5L4Ob4CVu5nrbAMm+QrH5c4a
	4MRw==
X-Received: by 10.112.135.106 with SMTP id pr10mr6315458lbb.24.1396578533801; 
	Thu, 03 Apr 2014 19:28:53 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id n9sm4688830lbg.6.2014.04.03.19.28.52
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 03 Apr 2014 19:28:53 -0700 (PDT)
Date: Fri, 4 Apr 2014 06:28:51 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
Message-ID: <20140404062851.1228cd3b@opensuse.site>
In-Reply-To: <20140403203222.GO29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-22-git-send-email-linuxram@us.ibm.com>
	<20140401214945.209b4894@opensuse.site>
	<533B1FF2.9040503@gmail.com>
	<20140403173336.GA16534@ram.oc3035372033.ibm.com>
	<20140403215356.1b953172@opensuse.site>
	<20140403183705.GK29218@ram.oc3035372033.ibm.com>
	<20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22d
Cc: phcoder@gmail.com, linuxram@us.ibm.com, pfsmorigo@br.ibm.com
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
X-List-Received-Date: Fri, 04 Apr 2014 02:29:14 -0000

В Thu, 3 Apr 2014 13:32:22 -0700
Ram Pai <linuxram@us.ibm.com> пишет:

> 
> They generate a 32bit BE grub binary  on a LE system?  No. I dont think
> so. Because the cross-compile tool chain is not enabled do so.
> 

bor@opensuse:/tmp/binaries> file usr/bin/grub2-mkimage
usr/bin/grub2-mkimage: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, version 1 (SYSV), dynamically linked (uses shared libs), for GNU/Linux 3.0.0, BuildID[sha1]=4a9b7759e1c41a2b2de9f4d33bc179186bf04f8f, stripped
bor@opensuse:/tmp/binaries> file usr/lib/grub2/powerpc-ieee1275/kernel.exec
usr/lib/grub2/powerpc-ieee1275/kernel.exec: ELF 32-bit MSB executable, PowerPC or cisco 4500, version 1 (SYSV), statically linked, not stripped
bor@opensuse:/tmp/binaries> 

