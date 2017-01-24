Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVp5x-0002Zb-Rq
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 19:36:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp5w-0002ZV-8I
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:36:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp5v-0000xi-HA
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:36:20 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:56347)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp5v-0000xO-BW
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:36:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; h=Subject:Message-Id:Date:To:From;
	bh=3+XtK/Y/+V8lNamOvcHYRwmvfGYioGSb0C211MXnYF0=; 
	b=gI/+d+3bVHTZi9v/9yXxmpylgXPOHnkWdYW7LbqIrZhMFSWIoryFZxGXu6pTAbKfnn/uxO+q/rYAfhM+68ARLoOCx+SJmpf7h9ZUxiJEYqbgWmI5DmY2tozu2mLA2bKqRATJlO7JEXQHeEVpDRjaqnVEOR3WFLAQ3VLxjOud/VA=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>) id 1cVp5q-0002Sb-4X
	for grub-devel@gnu.org; Tue, 24 Jan 2017 00:36:16 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Date: Mon, 23 Jan 2017 16:35:57 -0800
Message-Id: <20170124003601.24612-1-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: Misc network boot patches
X-SA-Exim-Version: 4.2.1 (built Mon, 26 Dec 2011 16:54:46 +0000)
X-SA-Exim-Scanned: Yes (on cavan.codon.org.uk)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:1098:0:80:1000:c:0:1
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
X-List-Received-Date: Tue, 24 Jan 2017 00:36:21 -0000

Various patches that we're using to support network boot in our setup. Only
number 3 is a bugfix.


