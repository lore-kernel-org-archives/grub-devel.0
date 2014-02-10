Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WCznk-0007OO-Mt
	for mharc-grub-devel@gnu.org; Mon, 10 Feb 2014 17:58:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37003)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WCznc-0007Dz-6E
	for grub-devel@gnu.org; Mon, 10 Feb 2014 17:58:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WCznX-0006fw-EF
	for grub-devel@gnu.org; Mon, 10 Feb 2014 17:58:00 -0500
Received: from mga03.intel.com ([143.182.124.21]:29341)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WCznX-0006fa-7t
	for grub-devel@gnu.org; Mon, 10 Feb 2014 17:57:55 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by azsmga101.ch.intel.com with ESMTP; 10 Feb 2014 14:57:53 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,820,1384329600"; d="scan'208";a="473066903"
Received: from orsmsx110.amr.corp.intel.com ([10.22.240.8])
	by fmsmga001.fm.intel.com with ESMTP; 10 Feb 2014 14:57:52 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX110.amr.corp.intel.com ([169.254.3.205]) with mapi id
	14.03.0123.003; Mon, 10 Feb 2014 14:57:52 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] EFI - PXE - include details from proxy (altserviceboot)
	offer when available
Thread-Topic: [PATCH] EFI - PXE - include details from proxy
	(altserviceboot) offer when available
Thread-Index: Ac8msuZH8gAjYal5THWaPvBrq3tKaA==
Date: Mon, 10 Feb 2014 22:57:52 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329787074A7E@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.21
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
X-List-Received-Date: Mon, 10 Feb 2014 22:58:05 -0000

Addresses Bug# 41488
https://savannah.gnu.org/bugs/?41488=20

This is my first time submitting a patch. Please let me know what I can do =
to help drive this improvement.

~joe

diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~bet=
a2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c
--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c	2013-12-24 11:29:27.=
000000000 -0500
+++ grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c	2014-02=
-10 16:37:22.566895600 -0500
@@ -250,6 +250,12 @@
 				    &pxe_mode->dhcp_ack,
 				    sizeof (pxe_mode->dhcp_ack),
 				    1, device, path);
+    if (pxe_mode->unused[10])  //ProxyOfferRecieved
+      grub_net_configure_by_dhcp_ack (card->name, card, 0,
+				    (struct grub_net_bootp_packet *)
+				    &pxe_mode->proxy_offer,
+				    sizeof (pxe_mode->proxy_offer),
+				    1, device, path);
     return;
   }
 }

