Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWeN7-00086u-Ck
	for mharc-grub-devel@gnu.org; Wed, 07 Jul 2010 19:49:45 -0400
Received: from [140.186.70.92] (port=34010 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWeN4-00086o-4r
	for grub-devel@gnu.org; Wed, 07 Jul 2010 19:49:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OWeN2-0007pI-Po
	for grub-devel@gnu.org; Wed, 07 Jul 2010 19:49:42 -0400
Received: from jankymail-mx1.g.dreamhost.com ([208.97.132.126]:35599
	helo=homiemail-a63.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OWeN2-0007p2-Kd
	for grub-devel@gnu.org; Wed, 07 Jul 2010 19:49:40 -0400
Received: from homiemail-a63.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a63.g.dreamhost.com (Postfix) with ESMTP id 2AAC12F4072
	for <grub-devel@gnu.org>; Wed,  7 Jul 2010 16:49:38 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=hyarros.com; h=mime-version
	:content-type:content-transfer-encoding:date:from:to:subject
	:in-reply-to:references:message-id; q=dns; s=hyarros.com; b=y3X/
	IQ88OCm+XYiPXDbcAK+lhgb7eVPfU9s6BW6BuXEPrDkED418WWRTFGzOxQv4loX6
	SGQyIMbp3FUTYMz4ieOOOBmqwsJlMMkZv3MgC+tA0zxm85B7im6rDgPnlgRZlsFD
	oaXh/TTkwwFvWqokQT8J2/zXOWx7o+c3OHqdgkI=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=hyarros.com; h=
	mime-version:content-type:content-transfer-encoding:date:from:to
	:subject:in-reply-to:references:message-id; s=hyarros.com; bh=Xm
	XjgrQMebgdb19OF2WcTOJyKho=; b=aGiPerTQdTuJLxKIxViwcP+6K5IaWizBKx
	nwU9e56qdpoiOLpHS27j0j6UiL/nK3P+OK3F1vKHiKVwZveN7QVSzam8SpzB4j/i
	vnkZg85pNYX8Ugw3XcYkB56lAGTGvzrLFYtCLXCTG90HCdp+7y7y/Asud9aUkigW
	diIhVnaYQ=
Received: from www.hyarros.com (praia.dreamhost.com [69.163.187.77])
	(Authenticated sender: stephen@hyarros.com)
	by homiemail-a63.g.dreamhost.com (Postfix) with ESMTPA id 280C22F406D
	for <grub-devel@gnu.org>; Wed,  7 Jul 2010 16:49:38 -0700 (PDT)
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: 7bit
Date: Wed, 07 Jul 2010 16:49:37 -0700
From: <stephen@hyarros.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <e1d97d6ff7446e8a3765e5a479f5fbd0@mail.hyarros.com>
References: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
	<20100630094029.GN21862@riva.ucam.org>
	<ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
	<alpine.DEB.2.00.1007010805550.3242@birdy>
	<812455549bed0694b404058d9ebde40a@mail.hyarros.com>
	<29469ec35f179518469146be812f293b@mail.hyarros.com>
	<06881849-C7DC-47DA-85CE-1F154C067354@oracle.com>
	<4887b11d3258f60d58afeba6f4bdb343@mail.hyarros.com>
	<alpine.DEB.2.00.1007021541520.8280@birdy>
	<e1d97d6ff7446e8a3765e5a479f5fbd0@mail.hyarros.com>
Message-ID: <1fbeffd6c99bddefb3f082fafdac9c74@mail.hyarros.com>
X-Sender: stephen@hyarros.com
User-Agent: RoundCube Webmail/0.3-beta
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: UEFI Boot with Grub-Experimental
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
X-List-Received-Date: Wed, 07 Jul 2010 23:49:43 -0000

I've gotten UEFI booting working on some platforms, while other
platforms are not working.  Specifically, booting on Intel's own
motherobards using Intel's own BIOS software (Specifically, the SOX5810J
motherboard) does not seem to work.  I get the blank screen before the
kernel is about to come alive and after grub hands off execution to the
kernel.  It boots fine with the noefi flag, but without noefi it doesn't
work.

I've tried all sorts of kernel flags to try to get some sort of output:
earlyprintk, debug=all, loglevel=7, vga=771, etc.  However, nothing
works -- the system is hung (numlock doesn't cause the LED to turn
on/off).

Although I suspect this to be a kernel bug, could it be that grub is
setting up the video improperly or something?  The AMIBIOS boards have
some special video mode that uses the gnu unicode font.  The intel
boards only use the default system font.  

Any ideas on how to get some sort of output or kernel panic would be
appreciated.

Thanks,
Stephen

