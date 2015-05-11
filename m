Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlnR-0000DA-38
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:22:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38314)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlnO-00009q-Ug
	for grub-devel@gnu.org; Mon, 11 May 2015 07:22:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlnO-0005av-3k
	for grub-devel@gnu.org; Mon, 11 May 2015 07:22:50 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::2]:27630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlT1-0006hm-9O
	for grub-devel@gnu.org; Mon, 11 May 2015 07:01:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431342104; l=516;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=6R+iLW5DL3Y1x480HzYB8hzO8g1oLIKRWMXBjUb7YKk=;
	b=pbNCn3BhJHutXZLcqACV2++ksGRlwX33TtwMxhqAmMwuyK1zl/BbUXPIBfQ4jloOuJT
	b6JVu55Mt3tv0M4i63wPkxvVI+q/PtK7+XZ5LMgFFq+K+L+sXF7MBrqPmkJUz10xgpi/j
	sa+8IhLiYikR2ZmTgxxa7IS3kB7JhSuPdbI=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id h07e79r4BB1iEyw
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 13:01:44 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 1EC40502A7; Mon, 11 May 2015 13:01:44 +0200 (CEST)
Date: Mon, 11 May 2015 13:01:43 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Parse commandline in grub-xen
Message-ID: <20150511110143.GA3595@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::2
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
X-List-Received-Date: Mon, 11 May 2015 11:22:52 -0000

On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:

> Do you really own all those installs to be able to speak on behalf of all of
> them?

Since there is zero upstream support for anything regarding grub xen
distros are forced to provide their own grub-xen binary for dom0. This
includes at least some script to do something useful within the very
first grub-xen. So in this sense its up to whoever creates such dom0
binary to handle variables as needed, and document the implemented
features.

Olaf

