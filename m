Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gVFSI-0004gm-Vt
	for mharc-grub-devel@gnu.org; Fri, 07 Dec 2018 07:42:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gVFSG-0004XW-Mo
	for grub-devel@gnu.org; Fri, 07 Dec 2018 07:42:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gVFSC-0004HM-NV
	for grub-devel@gnu.org; Fri, 07 Dec 2018 07:42:04 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:40936)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gVFSC-0004H1-Dp
	for grub-devel@gnu.org; Fri, 07 Dec 2018 07:42:00 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB7ArwC1130503; Fri, 7 Dec 2018 12:41:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=+xUBe+82J5W6EwROTJEhsXBIfCMMKTTugsqvZbyDqjs=;
	b=T34tJ69f2ZMQc3yQpAZhfzmf4wp3vG0zKVOAO5YTPJVbh8HSeGZ+sitjf+JpYk/N9bbI
	RmbuqRqzpfyhy1s1Gn6yqBgWOF4MeyPleZlniiHvCuTkZJ90KJljSOAmfs4DJiKFYneK
	U2IqDcWGnLgypG94wjXW4J3I9oQI3iP8Ec4/4ECUWh/peT6olirGAskUMZQc3TfNB3b2
	ZLrNh5A0F/GjK4gcDp/VvQJvDbSOndEmFqw4kBEk7cYjLafm1U0aFC/s8urQ/pl8z/xq
	dBgZz8jd1VSVs+3Xj6g//pPtgmQ7HekrOzBImIPRzUCm6a06QYEUDl+qxkpol1IueCts
	/Q== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2p3ftfhmp0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 07 Dec 2018 12:41:58 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wB7Cfv7r015797
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 7 Dec 2018 12:41:57 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wB7Cfu8O008607;
	Fri, 7 Dec 2018 12:41:56 GMT
Received: from tomti.i.net-space.pl (/10.175.204.95)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 07 Dec 2018 04:41:56 -0800
Date: Fri, 7 Dec 2018 13:41:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH v7 00/20] xen: add pvh guest support
Message-ID: <20181207124152.b62texrkg2nmid4s@tomti.i.net-space.pl>
References: <20181207121148.15419-1-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181207121148.15419-1-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9099
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812070095
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Fri, 07 Dec 2018 12:42:05 -0000

On Fri, Dec 07, 2018 at 01:11:28PM +0100, Juergen Gross wrote:
> This patch series adds support for booting Linux as PVH guest.
>
> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> platform grub is booted as a standalone image directly by Xen.
>
> For booting Linux kernel it is using the standard linux kernel
> loader. The only modification of the linux loader is to pass the
> ACPI RSDP address via boot parameters to the kernel, as that table
> might not be located at the usual physical address just below 1MB.
>
> The related Linux kernel patches have been accepted for 4.20-rc4
>
> Changes in V7:
> - fix build failures for various targets (patch 9)

All x86 and ARM test builds passed. If there are no further issues or
objections I will apply this patch series in the first half of next week.

Daniel

