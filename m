Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD8cU-0007df-L9
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 09:45:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51068)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD8cT-0007cq-9w
	for grub-devel@gnu.org; Thu, 18 Oct 2018 09:45:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD8cQ-0005Jv-3N
	for grub-devel@gnu.org; Thu, 18 Oct 2018 09:45:45 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:56062)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD8cP-0004yv-Qd
	for grub-devel@gnu.org; Thu, 18 Oct 2018 09:45:42 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IDcZGX066468; Thu, 18 Oct 2018 13:45:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=8m7U4K9G2KtsU/jBQEKN+zWCILMaMtsscOiKY3hAQBU=;
	b=Irah4zTdZwDHxqiVmJsQxzycwgXubjaeJz0as3dVP+G+uZjM3lSyJZ1RTxBSLOou4RoE
	gfL+KmdVR20TqV1AoQ76Mqv47LAjY31IbDV5TStjX9CiDPy6JvX9dHIKaf6McwTpdjBF
	wv9xxJYzIavJ7c7YLk8ZKmI9s4KL/5lWmHQX2JYpUsAeOGwohna/o5J/1HjEJ0LMf2lf
	39dDqYoVDd5cQ/iteXWmGUTbthY4EoxqlG81XyGujj0e20SnhGKgTkOz2qVLbc1UzPCd
	XZOka1xO/x3B3ZzYstqS/nkVtMOuFl8aB2z1wAKd3bzFR2vdiJKmtbUezN8vgBhGxCBM
	0g== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2n38nqej2d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 13:45:33 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IDjWen014468
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 13:45:32 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IDjU4d009255;
	Thu, 18 Oct 2018 13:45:30 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 06:45:29 -0700
Date: Thu, 18 Oct 2018 15:45:16 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 01/18] xen: add some xen headers
Message-ID: <20181018134516.GA4549@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-2-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-2-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=856
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180121
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 18 Oct 2018 13:45:46 -0000

On Tue, Oct 09, 2018 at 01:03:00PM +0200, Juergen Gross wrote:
> In order to support grub2 in Xen PVH environment some additional Xen
> headers are needed as grub2 will be started in PVH mode requiring to
> use several HVM hypercalls and structures.
>
> Add the needed headers from Xen 4.10 being the first Xen version with
> full (not only experimental) PVH guest support.

Should not we use the latest one? 4.11?

Daniel

