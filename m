Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zl2Fq-0003bP-Td
	for mharc-grub-devel@gnu.org; Sat, 10 Oct 2015 18:04:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34459)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZkzDT-0005I2-1M
	for grub-devel@gnu.org; Sat, 10 Oct 2015 14:49:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZkzDN-00087g-VP
	for grub-devel@gnu.org; Sat, 10 Oct 2015 14:49:58 -0400
Received: from mail.z-51.de ([78.46.183.42]:55151)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZkzDN-000877-M6
	for grub-devel@gnu.org; Sat, 10 Oct 2015 14:49:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
	s=exim; 
	h=Content-Transfer-Encoding:Mime-Version:Date:Content-Type:References:In-Reply-To:To:From:Subject:Message-ID;
	bh=zrecg+AhtmBn47NiE5aViHUpLsy3Q7DDMs4Wu2RmsJg=; 
	b=N2AvloPmRUHPP+VMf9mbR//qh5T19APgyuT2boC2ukmGJ7QzGVu1wP5fsX2oQ6A1DPYgQRT19r94IsTpTGN4WioLt+6eCYpIwWJXAwvbM/a+/lZa1t69CDOmqcjN7odZIVHrOOpIsXJMTmry0JkRd2BxM0t2WCG8oGREwluaJ/4=;
Received: from tmo-106-216.customers.d1-online.com ([80.187.106.216]
	helo=helios)
	by mail.z-51.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84) (envelope-from <fzielcke@z-51.de>) id 1ZkzDE-0005M3-7b
	for grub-devel@gnu.org; Sat, 10 Oct 2015 20:49:44 +0200
Message-ID: <1444502981.11710.3.camel@z-51.de>
Subject: Re: GNU GRUB maintenance
From: Felix Zielcke <fzielcke@z-51.de>
To: grub-devel@gnu.org
In-Reply-To: <20151009012825.GC4190@x230.dumpdata.com>
References: <56158B2B.6040205@gmail.com>
	<CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
	<5615A494.1050901@gmail.com>
	<CAG1y0scFse4kRbmiWLRQN3hzphe04GK4ukD_dL30c1z==kzs=Q@mail.gmail.com>
	<20151009012825.GC4190@x230.dumpdata.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 10 Oct 2015 20:49:41 +0200
Mime-Version: 1.0
X-Mailer: Evolution 3.18.0-2 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 78.46.183.42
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
X-List-Received-Date: Sat, 10 Oct 2015 18:50:00 -0000

Am Donnerstag, den 08.10.2015, 21:28 -0400 schrieb Konrad Rzeszutek
Wilk:
> Also an kernel.org git account could be requested. It is there for
> syslinux, dracut, bluetooth, etc. GRUB2 could be hosted there as
> well?
> 

What features does kernel.org provide which savannah.gnu.org doestn't
have?
Plain Web git and space for the tarballs is already available directly
from GNU.


