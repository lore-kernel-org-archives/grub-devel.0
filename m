Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrmFX-0005hI-CV
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:51:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrmFV-0005gv-14
	for grub-devel@gnu.org; Mon, 11 May 2015 07:51:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrmFU-0007rn-0x
	for grub-devel@gnu.org; Mon, 11 May 2015 07:51:52 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::2]:9601)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrmFT-0007rZ-Nc
	for grub-devel@gnu.org; Mon, 11 May 2015 07:51:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431345109; l=859;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=WZXlaEzOz9YE1WjIF+GcBb/dARVKjFtVKr9rWb20XqM=;
	b=TyVm292u7boPcCF59R5jv7OfHnarYEj7ujo+3UhVRJWIgkhYg4chC0VrYUNE+Xy78PZ
	22qYwJR6dBLCV6hki4Yka74IK1Y7wQ8TxufpowPEgX1fiGsMsiN9PTMngKnQcL89469CL
	k+gvH15kCwPWWnrOhMPfw4W5GzorsdVo9w4=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id a01458r4BBpn0kS
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 13:51:49 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 08FDA502A7; Mon, 11 May 2015 13:51:48 +0200 (CEST)
Date: Mon, 11 May 2015 13:51:48 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Parse commandline in grub-xen
Message-ID: <20150511115148.GA18883@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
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
X-List-Received-Date: Mon, 11 May 2015 11:51:54 -0000

On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:

> 
> On May 11, 2015 1:23 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> >
> > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> >
> > > Do you really own all those installs to be able to speak on behalf of all
> of
> > > them?
> >
> > Since there is zero upstream support for anything regarding grub xen
> > distros are forced to provide their own grub-xen binary for dom0. This
> > includes at least some script to do something useful within the very
> > first grub-xen. So in this sense its up to whoever creates such dom0
> > binary to handle variables as needed, and document the implemented
> > features.
> >
> And your point is?

That this patch gets in as is?

How do you envison a way to select a boot device, or set debug=all or
whatever a script may interpret?

Olaf

