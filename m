Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HgRY2-0006v1-DR
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2007 16:23:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HgRY0-0006ui-Gh
	for grub-devel@gnu.org; Tue, 24 Apr 2007 16:23:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HgRXx-0006uV-V3
	for grub-devel@gnu.org; Tue, 24 Apr 2007 16:23:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HgRXx-0006uS-PH
	for grub-devel@gnu.org; Tue, 24 Apr 2007 16:23:33 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1HgRSP-0002a5-Ca
	for grub-devel@gnu.org; Tue, 24 Apr 2007 16:17:49 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.66)
	(envelope-from <stepan@openbios.org>)
	id 1HgRSJ-0005LP-5e; Tue, 24 Apr 2007 22:17:43 +0200
Date: Tue, 24 Apr 2007 22:17:43 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070424201743.GB6125@coresystems.de>
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <462E633A.1030802@aon.at>
X-Operating-System: Linux 2.6.20.2-34-default on an x86_64
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: Linux 2.6 (newer, 1)
Cc: Patrick Georgi <patrick@georgi-clan.de>
Subject: Re: My Summer of Code Project
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Apr 2007 20:23:36 -0000

* Devils-Hawk <devilshawk@aon.at> [070424 22:06]:
> You should probably have a look at http://www.linuxbios.org/FILO maybe
> you can salvage something. FILO supports booting from ElTorito bootable
> CD media, uses 32-bit mode, and it is free of bios calls. Unfortunately
> its x86 only, although some work has been done to get it running on PPC.

FILO has been used on PPC for quite some time. For simplicity, that
version has been integrated into LinuxBIOS directly though. 

There is a GSoC project for porting Grub2 to work in LinuxBIOS. It will
be realized by Patrick Georgi <patrick@georgi-clan.de>.

Maybe you guys can join efforts on solving this issue?

I would like to see FILO die. Which will happen once GRUB2 will work on
an x86 machine without 16bit real mode legacy BIOS. 

Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


