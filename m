Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emHsy-0002Nu-D5
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:39:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHsw-0002MR-Dw
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:39:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHsr-00077R-0M
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:39:29 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:38770)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emHsq-00074A-MQ
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:39:24 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBbVv5067866; Thu, 15 Feb 2018 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=8ZXRAakwOGW0XkYyifEQBylZMvvRINAgN5Uj9WRjRvw=;
	b=AIPS5L6f6oZ5ZfuSt0Q61/f/JOQS/ZJOFOlh5VM4KSuSHQsFESuZDvovgLSGgq+ob1z3
	xljKxpcx1zLLXevjDqrRjynRf/vaIa/pC5i/0oOBI671fPkgQRs5KD2beP2YtFh7e7BL
	9BdQSklilEnqm3ipBgETQT8CELRM4ix7J3x7dmZGAI+nd9PUHTnRjmOyZPfymxEOuuIz
	3vMgXvvYppFWU2hL9lsD+50rnuwzEqg5eek3V5X+VGNp3mUrfeEpqZVBuLUT4QxiuTJ5
	I/dTEk48alIiR3iL45GHasscg11bP/xdqshAFZCdKjFIOfoSrzPpMHpvblGCE9kbGTHt
	Vg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2g58k907hx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:39:19 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBdIUo005695
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:39:18 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBdFvs013143;
	Thu, 15 Feb 2018 11:39:15 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:39:15 -0800
Date: Thu, 15 Feb 2018 12:39:11 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 5/8] xenpvh: add build runes for grub-core
Message-ID: <20180215113911.GX19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-6-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-6-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=738
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150145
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
X-List-Received-Date: Thu, 15 Feb 2018 11:39:31 -0000

On Wed, Nov 29, 2017 at 02:46:47PM +0100, Juergen Gross wrote:
> Add the modifications to the build system needed to build a xenpvh
> grub.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

