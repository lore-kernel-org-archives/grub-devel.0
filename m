Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVxdo-0000zQ-CX
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 04:43:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNH-0001fk-L5
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNH-0007wm-3B
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:11 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:55885)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoNG-0007wA-Ta
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:50:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; h=Subject:Message-Id:Date:To:From;
	bh=9eShemBFA6ayImERUg9bH3tNowFKVbzQNT33s6hOqbY=; 
	b=PabGF5Ksb6UZqKVi255QYa9wpABZdaAoybojD2LpUoGe2uhel1RcNDTsPRvwRmMUu8TAynEqT9ldaRO07/L/U6CaweU4NfhN3DQNitSutjQ2UJpwjKVELysVAs5M27Lqbj4ShaTlQNT6lTV4qki0hKXcG7FAY24M1+UHibvFZEs=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>) id 1cVoNB-00028t-NZ
	for grub-devel@gnu.org; Mon, 23 Jan 2017 23:50:07 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Date: Mon, 23 Jan 2017 15:49:47 -0800
Message-Id: <20170123234954.22689-1-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: Add support for TPM measurements on UEFI systems 
X-SA-Exim-Version: 4.2.1 (built Mon, 26 Dec 2011 16:54:46 +0000)
X-SA-Exim-Scanned: Yes (on cavan.codon.org.uk)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:1098:0:80:1000:c:0:1
X-Mailman-Approved-At: Tue, 24 Jan 2017 04:43:51 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Jan 2017 23:50:13 -0000

This patchset adds support for measuring grub components and commands into
TPMs on UEFI systems. It supports both the original TPM and the new TPM 2.0
protocols. Grub will measure each module it loads, along with any Linux
kernels and initrds, multiboot images, the command line passed to Linux and
each command and argument executed by grub.


