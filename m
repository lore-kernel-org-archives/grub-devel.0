Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew5fg-0006PA-Dy
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 08:38:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ew5fe-0006NV-Pp
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:38:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ew5fb-00056i-KA
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:38:18 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:39680)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1ew5fb-00050f-AM
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:38:15 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w2ECakqo005124
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 12:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=cBxb1jj/o2yTkqHp/nwZOUd7BiJ8R8BMkD9PW7mbOTY=;
	b=XNVW2OKf9Sk0QVrHAOkDg51fpCRnVizIjyaYYsIotn/UWzbBxB7VDOmBQw3WzHBxpO2p
	DZswKFG0/tcLzJXLakXtPsO1pC530/VEi9rGsxNasunqTnnItsPs0gK3wZJE8ewxgR5x
	KDhx0f3mjFV/WkwI9PE2j2luDmCI8n7nBs++rpHtazEzdqljpzKGO0HzVdwlZvF6IWo8
	pYbSVE3JmOORxTZgCCx6RNTfAcf5yif5zthlhvsWX87qL/i5BuXMOUAnH5J+tvYDXiRE
	GiYklMburj63jhwWn7wzFvqQKgrix/w7c7tyiQGn7iIWLYNGYpVaGcWi9MARrFwn2bnO
	nw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2gq3jw04bc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 12:38:11 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w2ECc9hp013333
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Wed, 14 Mar 2018 12:38:10 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w2ECc8Bk012336
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 12:38:09 GMT
Received: from olila.local.net-space.pl (/10.175.190.94)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Mar 2018 05:38:08 -0700
Date: Wed, 14 Mar 2018 13:38:04 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH V2] ieee1275: split up grub_machine_get_bootlocation
Message-ID: <20180314123804.GC4647@olila.local.net-space.pl>
References: <1520570542-190536-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1520570542-190536-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8831
	signatures=668690
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=835
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803140144
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Wed, 14 Mar 2018 12:38:19 -0000

On Thu, Mar 08, 2018 at 08:42:22PM -0800, Eric Snowberg wrote:
> Split up some of the functionality in grub_machine_get_bootlocation into
> grub_ieee1275_get_boot_dev.  This will allow for code reuse in a follow on
> patch.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed and applied. Please next time in cases like that send
follow up patches together.

Daniel

