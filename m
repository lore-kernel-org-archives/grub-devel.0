Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlC6L-0007PQ-Ea
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2015 04:03:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YlC6J-0007PJ-RL
	for grub-devel@gnu.org; Thu, 23 Apr 2015 04:03:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YlC6I-0007qy-T5
	for grub-devel@gnu.org; Thu, 23 Apr 2015 04:03:11 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::5]:38424)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YlC6I-0007qe-IN
	for grub-devel@gnu.org; Thu, 23 Apr 2015 04:03:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1429776187; l=541;
	s=domk; d=aepfle.de;
	h=Content-Disposition:Content-Type:MIME-Version:Subject:To:From:Date;
	bh=ym8Q2M1KbuUGVWVxM0iO6/xeL7A2Y4KIrwMYPi8gnck=;
	b=gBCKiZ0bPMTNVPgrjHSiXnx3KO7EB+7IDUhEHX5X7n8YTCr2RJz7KJWFlr4syqLYwIA
	fUlDksG08LhfT/uanL83Z9W/1I99Eks9Yk7Ape8T8iyBJuRfqTZX4Z1gSSLtmfCMMYz+8
	RXE+LjMYBLLAs8PLR52NZ5qd31lFXZf0qi4=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVo1SFZSlV1o5+W2fPusosI8UFDsorAjgj3RvrQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10b3:cf01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id z07eder3N837dum
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Thu, 23 Apr 2015 10:03:07 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id D30DA50292; Thu, 23 Apr 2015 10:03:06 +0200 (CEST)
Date: Thu, 23 Apr 2015 10:03:06 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: passing options to grub in xen,openfirmware and efi
Message-ID: <20150423080306.GA15265@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::5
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
X-List-Received-Date: Thu, 23 Apr 2015 08:03:12 -0000


Is there a way to pass options to grub in a Xen PV domU, in openfirmware
and in EFI environment?

In a PV domU arguments can be passed to the specified
kernel="/path/file" with the extra="what ever" option.
In openfirmware the arguments may come from the /boot/chosen node.
In EFI it may be possible as well, not my area of expertise.
In the wellknown dumb i386 BIOS no such way exist.

In case grub has code to evalute these things, how can such arguements
be used within grub.cfg? Where is that documented?

Thanks,

Olaf

