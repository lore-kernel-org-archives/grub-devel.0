Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVxdw-00017X-8Y
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 04:44:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42549)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoIt-0007vQ-Kn
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:45:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoIs-0005lf-T4
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:45:39 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:55828)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <prvs=0196bdc672=mjg59@codon.org.uk>)
	id 1cVoIs-0005lC-M0
	for grub-devel@gnu.org; Mon, 23 Jan 2017 18:45:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=Subject:References:In-Reply-To:Message-Id:Date:Cc:To:From;
	bh=ZOZCuz7mxZoiMi2Q36lWQmlTdqihBZgSmwAteEjx+Qk=; 
	b=boJXkaaoGaFfOZySDEmYQKg3Vd9CRF8D0wCNKf8p+B1j0zefyGitGAfhP8xhfACCFu9XNGtob7JbsaLVPTHYCku7QZt7vNbKIoEfm4xnR6m9GcjXU4Q47hwqr4TWLTezK/O8ND/g1TAOTtCnSaWgRB08dYnu23SBlEqWJUIU8is=;
Received: from [2603:3024:1c06:3af3:3252:cbff:fee6:e579]
	(helo=xps13-mjg59.libcore.so) by cavan.codon.org.uk with esmtpsa
	(TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256) (Exim 4.80)
	(envelope-from <mjg59@codon.org.uk>)
	id 1cVoIo-00026R-2m; Mon, 23 Jan 2017 23:45:36 +0000
From: Matthew Garrett <mjg59@coreos.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@coreos.com>
Date: Mon, 23 Jan 2017 15:45:08 -0800
Message-Id: <20170123234508.22527-4-mjg59@coreos.com>
X-Mailer: git-send-email 2.9.3
In-Reply-To: <20170123234508.22527-1-mjg59@coreos.com>
References: <20170123234508.22527-1-mjg59@coreos.com>
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 2603:3024:1c06:3af3:3252:cbff:fee6:e579
X-SA-Exim-Mail-From: mjg59@codon.org.uk
Subject: [PATCH 4/4] Allow protocol to be separated from host with a semicolon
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
X-List-Received-Date: Mon, 23 Jan 2017 23:45:40 -0000

Some DHCP servers (such as dnsmasq) tokenise parameters with commas, making
it impossible to pass boot files with commas in them. Allow using a
semicolon to separate the protocol from host if a comma wasn't found.
---
 grub-core/net/net.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 585f4f7..efacb30 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -1280,6 +1280,10 @@ grub_net_open_real (const char *name)
       const char *comma;
       char *colon;
       comma = grub_strchr (name, ',');
+      if (!comma)
+	{
+	  comma = grub_strchr (name, ';');
+	}
       colon = grub_strchr (name, ':');
       if (colon)
 	{
-- 
2.9.3


