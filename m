Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1esrI4-0001y6-Ks
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 09:40:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57659)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1esrI2-0001wf-R0
	for grub-devel@gnu.org; Mon, 05 Mar 2018 09:40:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1esrHz-0006oW-Fs
	for grub-devel@gnu.org; Mon, 05 Mar 2018 09:40:34 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:58498)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1esrHz-0006mY-33
	for grub-devel@gnu.org; Mon, 05 Mar 2018 09:40:31 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w25EdITa027931; Mon, 5 Mar 2018 14:40:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=OY4EptqP45ykvER8xP4/NtcRQJ5Z/c3540YoiDbvlL8=;
	b=PT+001zTmX5xOpxJ1OnX9VmWXs0Z/Hds6ci4sEQRgavYX1kUcNgw2G23i3VbdnuTbA8H
	RCFybMApnYZRt2vHabOvozm3PP6UV1Toh8vU7SnZdxpWm1w3htoTY5OVvepub7+tQJUY
	cOh2GYzhqdLXuzESo5lGbKPUcUrWDRacLSrq2jXZsPhO4MXI/U319GHSUMQ5EZZJ8SD7
	jLCRNoqUWHErIiH1tnjtI4G8tBymUPdVjeUtdafVJG5gXOziOHKxe6C5JwXJsRoN1BYr
	c/vtJpf9TXEtk/KjuNV1wjtLUX7U0GgnEAM7ru0Hg5DFuWoA3D8pPSP/jj/mMz7Dbyf6
	pw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2gh7umr16j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 05 Mar 2018 14:40:28 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w25EeQge031375
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Mon, 5 Mar 2018 14:40:27 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w25EePQd014454;
	Mon, 5 Mar 2018 14:40:26 GMT
Received: from olila.local.net-space.pl (/10.175.205.113)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 05 Mar 2018 06:40:24 -0800
Date: Mon, 5 Mar 2018 15:40:21 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH] sparc64: Limit nvme of_path_of_nvme to just SPARC
Message-ID: <20180305144021.GY20614@olila.local.net-space.pl>
References: <1519961109-24917-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1519961109-24917-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8822
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=723
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803050174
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
X-List-Received-Date: Mon, 05 Mar 2018 14:40:35 -0000

On Thu, Mar 01, 2018 at 07:25:09PM -0800, Eric Snowberg wrote:
> Limit NVMe of_path_of_nvme to just SPARC hardware for now.  It has been
> found that non-Open Firmware hardware platforms can some how access
> this function.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Applied with other SPARC stuff.

Thanks,

Daniel

