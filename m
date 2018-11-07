Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKMyx-0006ce-Ge
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2018 07:30:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33808)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gKMyt-0006Zp-2y
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:30:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gKMwE-0007YX-5m
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:28:05 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:58580)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gKMwD-0007XR-SD
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:28:02 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wA7CJMSw002387; Wed, 7 Nov 2018 12:27:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=lJu8ldnRG5btoDvi2sjk1kFNfmevUyx/2DcOq9E0I/8=;
	b=RLLQ730uBOG4VqoeL6wpZETmzFIBJZBFntRBtu7WpJlhIi8hiyoFhDZh8UJFy+45H1ON
	jV/GbZow24q6AGyoKEVA9VbRx/RBm78rqJ8+NQwg9FzNfip4RWxpuHErq+Oj0gFmHoNZ
	Ma0bNEDv73PAZmfnzo2k8Ms8XKWK/11Z7xS5vHEBI/+gYTVttqImEqJx1ojsVlj8/j3d
	k7dROKIrdUKezWXT993t3YNxJgf3XiCX56sHs2XARuvie59sxOgEKj2iWSXHShYp8x3D
	RbvFwxlplh2iuwi0yg82EmubSnszBvUDBmdgXNseGvdAQj9cZp4PqcZe7HJvjqI/rMfN
	qA== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2nh3mpu55k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 07 Nov 2018 12:27:59 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wA7CRwt7018492
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 7 Nov 2018 12:27:58 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wA7CRwiT014578;
	Wed, 7 Nov 2018 12:27:58 GMT
Received: from olila.i.net-space.pl (/10.175.206.179)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Nov 2018 04:27:57 -0800
Date: Wed, 7 Nov 2018 13:27:53 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v4 07/19] xen: add PVH specific defines to offset.h
Message-ID: <20181107122753.GH4358@olila.i.net-space.pl>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-8-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181102123738.16395-8-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9069
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=671
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1811070113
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
X-List-Received-Date: Wed, 07 Nov 2018 12:30:50 -0000

On Fri, Nov 02, 2018 at 01:37:26PM +0100, Juergen Gross wrote:
> include/grub/offsets.h needs some defines for Xen PVH mode.
>
> Add them. While at it line up the values in the surrounding lines to
> start at the same column.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

