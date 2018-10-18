Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDCWN-0003OI-E9
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 13:55:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53843)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDCWJ-0003NS-W6
	for grub-devel@gnu.org; Thu, 18 Oct 2018 13:55:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDCWF-00085Z-K8
	for grub-devel@gnu.org; Thu, 18 Oct 2018 13:55:39 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:49554)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDCWF-0007VF-3F
	for grub-devel@gnu.org; Thu, 18 Oct 2018 13:55:35 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IHrjc1098179; Thu, 18 Oct 2018 17:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=DE6th3x0qZjNOak5MnXasslRw9uPx5usCN7+cSnNrgM=;
	b=zTdonkhitP6PGQUoquSMw0Iy2rFZ+ETtfsF2NIeIeiNGY/NYeibCcub5uf/my/AzWjKD
	dyHyKPWLRxT/7oEV1PvOaC64PMTn5MPnfhWAU07v8WBTv1strXsp/M6ARwmfj24+p+yA
	OpnLeOK2ldeG90A4gWmLzOBwy0GcJZOY37rEyxPtyF4Blt7aCRckmfLEOEafKVS3485e
	v6lLoJy6E1BKf9C0d5Z10lSm4CD26ay8i0aQGpquS2/oYaC42NKbGg5on17DG6m8TnIO
	kh/QPdkjP2t1NlEOe9dV+Fr1aGMRF8KDRpiNPz8UBdluKPclpp6lbehWF86RKS9maBNG
	bg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2n384ug9ar-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 17:55:20 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IHtJj6004655
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 17:55:19 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9IHtH5D010251;
	Thu, 18 Oct 2018 17:55:17 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 10:55:17 -0700
Date: Thu, 18 Oct 2018 19:55:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 06/18] xen: rearrange xen/init.c to prepare it for Xen
	PVH mode
Message-ID: <20181018175513.GG5225@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-7-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-7-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9050
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=775
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180149
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 18 Oct 2018 17:55:42 -0000

On Tue, Oct 09, 2018 at 01:03:05PM +0200, Juergen Gross wrote:
> Rearrange grub-core/kern/xen/init.c to prepare adding PVH mode support
> to it. This includes putting some code under #ifdef GRUB_MACHINE_XEN
> as it will not be used when running as PVH.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

