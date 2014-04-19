Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJS9-000667-MX
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:48:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47311)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJS1-000660-LK
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:48:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJRv-0001d1-Fx
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:48:13 -0400
Received: from mga03.intel.com ([143.182.124.21]:20050)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJRv-0001cv-8S
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:48:07 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 18 Apr 2014 17:48:06 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; d="scan'208";a="420960595"
Received: from orsmsx110.amr.corp.intel.com ([10.22.240.8])
	by azsmga001.ch.intel.com with ESMTP; 18 Apr 2014 17:48:05 -0700
Received: from orsmsx154.amr.corp.intel.com (10.22.226.12) by
	ORSMSX110.amr.corp.intel.com (10.22.240.8) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 18 Apr 2014 17:48:05 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX154.amr.corp.intel.com ([169.254.11.38]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:48:04 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Remove classful causing incorrect routing behavior 
Thread-Topic: RFC Remove classful causing incorrect routing behavior 
Thread-Index: Ac9baPKSbU50+9mVR9apic4tzIULOw==
Date: Sat, 19 Apr 2014 00:48:04 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665E90@ORSMSX109.amr.corp.intel.com>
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
X-List-Received-Date: Sat, 19 Apr 2014 00:48:19 -0000

Hello:

Currently, the DHCP logic assumes that if a gateway is received in the DHCP=
 packet the boot server is on a remote network. Given that CIDR is now over=
 20 years old, I think it is a safe assumption that a netmask will be offer=
ed in DHCP options.=20

Can this be removed? Or is there still a need to cover the classful case?

Thank you for any attention you can pay this matter.

~joe


diff -Naur grub-2.02~beta2/grub-core/net/bootp.c grub-2.02~beta2-jtm-clean/=
grub-core/net/bootp.c
--- grub-2.02~beta2/grub-core/net/bootp.c	2013-12-24 11:40:31.000000000 -05=
00
+++ grub-2.02~beta2-jtm-clean/grub-core/net/bootp.c	2014-04-18 20:38:05.858=
208600 -0400
@@ -191,18 +227,6 @@
   if (bp->gateway_ip)
     {
       grub_net_network_level_netaddress_t target;
-      grub_net_network_level_address_t gw;
-      char *rname;
-	 =20
-      target.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
-      target.ipv4.base =3D bp->server_ip;
-      target.ipv4.masksize =3D 32;
-      gw.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
-      gw.ipv4 =3D bp->gateway_ip;
-      rname =3D grub_xasprintf ("%s:gw", name);
-      if (rname)
-	grub_net_add_route_gw (rname, target, gw);
-      grub_free (rname);
=20
       target.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
       target.ipv4.base =3D bp->gateway_ip;

