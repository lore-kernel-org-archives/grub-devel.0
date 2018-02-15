Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emHU2-0005Xy-8X
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:13:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHU0-0005XJ-BZ
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:13:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHTu-000265-Ep
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:13:44 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:59430)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emHTu-00025x-60
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:13:38 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBDV8D057678; Thu, 15 Feb 2018 11:13:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=XT97wUNpUyvKbDe8h3Medk3VAglYTHUxq0/jHgBMqo4=;
	b=d0tsKXoISp3yE7fE5lA9FSPaSdK2YHTKMx+gHaCfH1Ju84owCqAHzw2j+qTCebNGdmzH
	uJNPqR3VUf0XLxBxPSyb/uUtgHAu4kar+ImrumG4ZuXyFDJYMMow+npPiOAlZom79ik3
	Jo35rti2Tp0MQnGM1H3+rbe33CUAUO4AoM9p8ckILdz1BYO4pgdFWkgKFK3p/QrbKrOo
	mcKwpJIfLjdO2wS/FN988KEzmqVIf8OvfZphozYykRikk9TSZgLR8CamMNJBWzawjsDX
	Arn37na+nQ+uaPwHjtoHOvdaoFg4iM1ilfKmG9bLfJjWWp3EUMBIWjmZym9H/9cfLeJe
	Ag== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2g58nm03m5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:13:31 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBCpaG010832
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:12:52 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FBCo4D007437;
	Thu, 15 Feb 2018 11:12:50 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:12:49 -0800
Date: Thu, 15 Feb 2018 12:12:46 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 1/8] xen: add some xen headers
Message-ID: <20180215111246.GT19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-2-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-2-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=825
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150139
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
X-List-Received-Date: Thu, 15 Feb 2018 11:13:45 -0000

On Wed, Nov 29, 2017 at 02:46:43PM +0100, Juergen Gross wrote:
> In order to support grub2 in Xen PVH environment some additional Xen
> headers are needed. Add them.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  include/xen/hvm/hvm_op.h     | 296 +++++++++++++++++++
>  include/xen/hvm/params.h     | 284 ++++++++++++++++++
>  include/xen/hvm/start_info.h |  98 +++++++
>  include/xen/memory.h         | 665 +++++++++++++++++++++++++++++++++++++++++++
>  include/xen/physdev.h        | 387 +++++++++++++++++++++++++
>  include/xen/trace.h          | 339 ++++++++++++++++++++++
>  include/xen/xen.h            | 104 +++++--
>  7 files changed, 2142 insertions(+), 31 deletions(-)
>  create mode 100644 include/xen/hvm/hvm_op.h
>  create mode 100644 include/xen/hvm/params.h
>  create mode 100644 include/xen/hvm/start_info.h
>  create mode 100644 include/xen/memory.h
>  create mode 100644 include/xen/physdev.h
>  create mode 100644 include/xen/trace.h

Is it simple copy from Xen source? If yes and we need all that stuff
(really?) I would not mind if you mention Xen version or commit id
in the commit message from which you copied it.

Daniel

