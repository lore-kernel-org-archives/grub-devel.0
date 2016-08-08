Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bWsl3-0002Xv-7s
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2016 18:10:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <henry.fang@oracle.com>) id 1bWs7l-00042m-Vj
	for grub-devel@gnu.org; Mon, 08 Aug 2016 17:30:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <henry.fang@oracle.com>) id 1bWs7g-0002HB-WD
	for grub-devel@gnu.org; Mon, 08 Aug 2016 17:30:16 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:27706)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <henry.fang@oracle.com>) id 1bWs7g-000268-Mg
	for grub-devel@gnu.org; Mon, 08 Aug 2016 17:30:12 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u78LTmIs015569
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 8 Aug 2016 21:29:48 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u78LTlt4002743
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Mon, 8 Aug 2016 21:29:48 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u78LTlD9025709
	for <grub-devel@gnu.org>; Mon, 8 Aug 2016 21:29:47 GMT
Received: from [10.142.243.244] (/10.142.243.244)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 08 Aug 2016 14:29:47 -0700
To: grub-devel@gnu.org
From: Huangwei Fang <henry.fang@oracle.com>
Subject: A black window pop out after I select a boot entry in grub2
Organization: Oracle Corporation
Message-ID: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
Date: Mon, 8 Aug 2016 14:29:52 -0700
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
X-Mailman-Approved-At: Mon, 08 Aug 2016 18:10:52 -0400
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
X-List-Received-Date: Mon, 08 Aug 2016 21:30:19 -0000

Hi everyone,

When I boot a system, system takes me to the grub screen to select a 
boot entry. After I choose a boot entry, a black window pops out within 
the colorful grub screen. In that window, it prints out the "Loading" 
boot archive message and the progress. That black window gives the bad 
visual part of booting a system. I was wondering how can I disable this 
black window pop out. Does anyone know how to do it or can provide any 
help? Thanks in advance.

Best,

Henry


