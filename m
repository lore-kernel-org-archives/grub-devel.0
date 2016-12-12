Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cGSKe-0000TL-9t
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2016 10:16:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cGS8y-0004pE-Kz
	for grub-devel@gnu.org; Mon, 12 Dec 2016 10:03:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cGS8s-0003cw-OD
	for grub-devel@gnu.org; Mon, 12 Dec 2016 10:03:56 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:38645)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cGS8s-0003bX-GQ
	for grub-devel@gnu.org; Mon, 12 Dec 2016 10:03:50 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uBCF3m5A030964
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 12 Dec 2016 15:03:48 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id uBCF3mqm014845
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 12 Dec 2016 15:03:48 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id uBCF3k0x031507
	for <grub-devel@gnu.org>; Mon, 12 Dec 2016 15:03:47 GMT
Received: from kholmanskikh.ru.oracle.com (/10.162.81.165)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 12 Dec 2016 07:03:45 -0800
From: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
To: grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: [V3] Implementing the receive buffer for ofnet
Date: Mon, 12 Dec 2016 18:03:37 +0300
Message-Id: <1481555019-15777-1-git-send-email-stanislav.kholmanskikh@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Mon, 12 Dec 2016 15:03:57 -0000

Hi!

This is V3 of the series:

http://lists.gnu.org/archive/html/grub-devel/2016-04/msg00015.html

Changes since V2:

http://lists.gnu.org/archive/html/grub-devel/2016-12/msg00005.html

- Removed the patch which adds a check for error for grub_netbuff_reserve(nb, 2)
- Keep 'return 0' in search_net_devices() if we fail to allocate
  memory for txbuf or rcvbuf
- Removed the patch which frees memory on module unload.
- Put the ofnet_alloc_netbuf() wrapper into the patch enabling
  the receive buffer.

Thanks.


