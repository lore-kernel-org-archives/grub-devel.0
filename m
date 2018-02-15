Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emHXg-0007gF-0q
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:17:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHXd-0007fe-CB
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:17:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHXZ-0003ty-9X
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:17:29 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:51872)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emHXZ-0003t6-1R
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:17:25 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBHMVB053859; Thu, 15 Feb 2018 11:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=Q+N1JJKQQOEZqZYL40MbTPWFKLJaO9hU1MPG1ciQiuw=;
	b=ReGG5c1sALjQ/yh50KNVyBH41ZO1Z7qoFr5MdJ/ROnmgJnLgBE9YYlO7hioCmqxzrgZc
	deYE1fF509hK+s5LpxVeCqsR7q3U2bECRV1UehEy7GFPtZktLqqmN5ezUCy0iMPq02H0
	uHxw2PJgQ+5Gsbwfp3B1XsWj+k5HQM7d0TkBMDUg0+ifnlp8vhbyvpyNFTFq2+8mPJlr
	nurhjf/4QOvsReJtFqitxMAnkr4yTqdzb20RVPeUF9gqCsufTXUNv82Ld1b1lWud5oCR
	TTEU8OVxp3AYPBx3MvgrLfZUSEi645D5Pm6AAynEUABWcFQfWbqYGKmzjgGfdKej3GAE
	Kg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2g58k90583-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:17:21 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBHKcx001688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:17:21 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBHJTB001719;
	Thu, 15 Feb 2018 11:17:20 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:17:19 -0800
Date: Thu, 15 Feb 2018 12:17:16 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 2/8] loader/linux: support passing rsdp address via boot
	params
Message-ID: <20180215111716.GU19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-3-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-3-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=798
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150140
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 15 Feb 2018 11:17:30 -0000

On Wed, Nov 29, 2017 at 02:46:44PM +0100, Juergen Gross wrote:
> Xen PVH guests will have the RSDP at an arbitrary address. Support that
> by passing the RSDP address via the boot parameters to Linux.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

You told me that this patch should be rewritten so I am skipping it
and looking forward to new version of it.

Daniel

