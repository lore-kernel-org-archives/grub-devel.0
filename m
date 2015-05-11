Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrl9U-0004j7-Tw
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 06:41:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58519)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrl9S-0004ij-9J
	for grub-devel@gnu.org; Mon, 11 May 2015 06:41:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrl9R-0001Ue-GX
	for grub-devel@gnu.org; Mon, 11 May 2015 06:41:34 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::3]:61883)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrl9R-0001UH-60
	for grub-devel@gnu.org; Mon, 11 May 2015 06:41:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431340890; l=514;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=Whh7/hLOW/kXb3Zt8pFG/Y7FN33aaZVNlOwc7/ohtjE=;
	b=khtEZUA1MPWFeaDEHjPUv9OYptkYRAERX5t21YefR8QmVmYLvvuAPPH8fIWOuy6ida1
	Hyja//tKywVueWxOtDwGZVWbbikOlEVhapkP3l35tUYHV7EPzXj329ixk/cuy2LNvGzuT
	PsNjIq9EhembGHpASMrdH6GseGwPP+WHzTE=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id Q06638r4BAfUDOW
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 12:41:30 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 3148C502A7; Mon, 11 May 2015 12:41:30 +0200 (CEST)
Date: Mon, 11 May 2015 12:41:30 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Parse commandline in grub-xen
Message-ID: <20150511104130.GA29233@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::3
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
X-List-Received-Date: Mon, 11 May 2015 10:41:35 -0000

On Mon, May 11, Andrei Borzenkov wrote:

> On Mon, May 11, 2015 at 12:43 PM, Olaf Hering <olaf@aepfle.de> wrote:
> > Futhermore what freedom would you like to hand out to those who
> > implement the scripts? In my testing some variables such as root= and
> > prefix= are overriden anyway.
> You do not know what variables will be used by modules/configuration files.

Of course. But since kernel= and extra= is one unit it does not matter.
Who ever is in charge for both decides: the host admin.

Olaf

