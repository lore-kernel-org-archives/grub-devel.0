Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WgIhA-0006Lo-4D
	for mharc-grub-devel@gnu.org; Fri, 02 May 2014 15:00:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59169)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WgIgz-0006I8-P7
	for grub-devel@gnu.org; Fri, 02 May 2014 15:00:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WgIgr-0002qa-1d
	for grub-devel@gnu.org; Fri, 02 May 2014 15:00:17 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:51376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WgIgq-0002pT-Rj
	for grub-devel@gnu.org; Fri, 02 May 2014 15:00:08 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id s42J0514024920
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 2 May 2014 19:00:06 GMT
Received: from aserz7022.oracle.com (aserz7022.oracle.com [141.146.126.231])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s42J04MB013218
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 2 May 2014 19:00:05 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s42J04vD013205 for <grub-devel@gnu.org>; Fri, 2 May 2014 19:00:04 GMT
Received: from dhcp-whq-twvpn-2-vpnpool-10-159-161-232.vpn.oracle.com
	(/10.159.161.232) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 02 May 2014 12:00:04 -0700
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
Subject: net.c FINI & tftp stall threshold
Message-Id: <3D2777A2-2613-4B3D-B5DA-337687607E9D@oracle.com>
Date: Fri, 2 May 2014 12:00:16 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
X-Mailer: Apple Mail (2.1874)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Fri, 02 May 2014 19:00:27 -0000

Hi,

  Is there any reason that only the following two variables=92 hooks are =
removed at FINI time (what about the others in INIT?):

1764   grub_register_variable_hook ("net_default_server", 0, 0);
1765   grub_register_variable_hook ("pxe_default_server", 0, 0);

Also, why was the tftp stall threshold lowered to 50 (I know, it=92s =
been that way for a while).  I ask because there is a noticeable =
performance impact to that smaller number for larger files (especially =
when running on machines with a lot of memory, that=92s artificially =
low)?

 Thanks,
 =97S


