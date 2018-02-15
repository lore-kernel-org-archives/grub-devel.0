Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emI3C-0008Q9-Cx
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:50:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43097)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emI39-0008LU-HA
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:50:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emI34-0002zR-2x
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:50:03 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:46016)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emI33-0002zE-Oz
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:49:58 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBlHWs074582; Thu, 15 Feb 2018 11:49:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=T7clv+jiFaPa4+jSCE7GaRLYQldINIMu5p0sRyLFKog=;
	b=ZBrTVYzXBAXqKwVWTuKlJaZ+C4oU25maOnjmJizraXFopF6FYloxZAp24rIozmKqCsrD
	LsHk3RtsKJznR2Lwsavb89QGymW4mc3kn4dXFySpXXtn68PzbeDsah+Sn+sdYjp4Xldk
	A1Dff8lAwOGeEDdICPrQUpmyTJin4ZhfyEw6BdrMb2vHstJ69AZpC9R5G5twJukKZAJz
	iAXuPQqS1IusHtA6/9v1259zo6ltiAbvCL1pzk3Fef8MiFRiW+1I2DOyFfRQYgLWgikm
	wCDLV7eIqtQcJ8I67Q//cgARqVVMJaQVUYJO7kU8Tiwm4C26DkLlDAmQWamUEor3nXKP
	fw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2g58k908pd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:49:56 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBnsjp001115
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:49:55 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBnsko018006;
	Thu, 15 Feb 2018 11:49:54 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:49:54 -0800
Date: Thu, 15 Feb 2018 12:49:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 7/8] xenpvh: support grub-install for xenpvh
Message-ID: <20180215114950.GZ19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-8-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-8-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=785
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150148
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
X-List-Received-Date: Thu, 15 Feb 2018 11:50:04 -0000

On Wed, Nov 29, 2017 at 02:46:49PM +0100, Juergen Gross wrote:
> Add xenpvh support to grub-install.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

