Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVp8Y-00047c-Kv
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8W-00047W-Rz
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8W-0002EU-6r
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:00 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:56423)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=019756dbb8=mjg59@codon.org.uk>)
	id 1cVp8L-0002Bl-UC
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:39:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; h=Subject:Message-Id:Date:To:From;
	bh=1P+UNvhXf8XjBN654zELeOWE+qvTTnItrT4ixcMcbOw=; 
	b=BM11j90D/0wvN04kzm8U7SerPUZAr3q8jFx0EqZPtzPKyOED1p2zxIx+/BU7zXV+Jppxq77RaXlHVfiyXg0KFwjpQQlIIVbMYHQQct/1E+TxuGUli4JJBIJiK2hDc9/Bn7hS3Yx/xfKOarSv83U3ZGBSrnTogsOSotmt002PbZ0=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>) id 1cVp8I-0002UT-Am
	for grub-devel@gnu.org; Tue, 24 Jan 2017 00:38:48 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Date: Mon, 23 Jan 2017 16:38:21 -0800
Message-Id: <20170124003828.24762-1-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: Support for TPM measurements on UEFI systems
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
X-List-Received-Date: Tue, 24 Jan 2017 00:39:01 -0000

This patchset adds support for measuring components of grub and what it's
loading into the TPM. It supports both TPM 1.2 and 2.0 devices via the
standard UEFI protocols.


