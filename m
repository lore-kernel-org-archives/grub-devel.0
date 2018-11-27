Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRkkG-0006nX-Bo
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 16:18:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39689)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRkkB-0006jP-HK
	for grub-devel@gnu.org; Tue, 27 Nov 2018 16:18:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRkk3-00061Z-FD
	for grub-devel@gnu.org; Tue, 27 Nov 2018 16:18:05 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:52998)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRkk2-0005zx-Gd
	for grub-devel@gnu.org; Tue, 27 Nov 2018 16:17:59 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wARL4Kcb145955; Tue, 27 Nov 2018 21:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=g8QA/h/i9D+knem/sulML/SqwEev1LwhNg2ZXgAi8ws=;
	b=NP+BjQs+Bh1JpyZFTVa4oFoKQu8SwLfbaLVl8ZTQb05H7zGWcp3s5/zx4IJJVdXNYtE6
	JaJpx0alUnYv+kfNriM5oZkmV+JIe+3//l9w88Gho/yZJocw6U/bbBTcYJXUiqdlqDk6
	39qeLYSLKdRqXRIODvqUjjQr6RLJoUxlfU5iaa9x2Y6cWJA4UTLsX+4KtIf0eGzpwRjy
	9/THmC6G+y8dEWqo9WCFoERplyc6mDXvW+BKVTnJoYCTVIZ2bN+GZpm/WmclQASzCE1Q
	kl4b5ep85TcwJQiw8jc1PpSWuh0kWFh3wSFvD7UQZ47MUglTRV4J43oTvqxOIkRUWEWT
	jA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2nxx2u6nsd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Nov 2018 21:17:54 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wARLHrgG008440
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 27 Nov 2018 21:17:53 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wARLHqRP025730;
	Tue, 27 Nov 2018 21:17:52 GMT
Received: from tomti.i.net-space.pl (/10.175.171.161)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Nov 2018 13:17:52 -0800
Date: Tue, 27 Nov 2018 22:17:48 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v5 15/20] xen_pvh: add build runes for grub-core
Message-ID: <20181127211748.6x6mldxk343v7qvj@tomti.i.net-space.pl>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-16-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181121142855.13537-16-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=845
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811270178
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
X-List-Received-Date: Tue, 27 Nov 2018 21:18:12 -0000

On Wed, Nov 21, 2018 at 03:28:50PM +0100, Juergen Gross wrote:
> Add the modifications to the build system needed to build a xen_pvh
> grub.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> V3: sorted some filenames (Daniel Kiper)
> V4: add bus/pci.c to xen_pvh

V5 drops bus/pci.c from xen_pvh. Is it intentional or mistake?

Daniel

