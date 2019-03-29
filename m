Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9omz-0003Ct-US
	for mharc-grub-devel@gnu.org; Fri, 29 Mar 2019 06:31:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h9omv-0003BP-J7
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:31:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h9omu-0003TU-In
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:31:05 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:51354)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h9omu-0003Ss-5i
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:31:04 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2TAO52J006628
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:31:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=jxkuncggooypjCQYQrF1mb5MdOW2tBc0hP2Dv6YsUAc=;
	b=0J0M+HzE7WEdPG1fiWXSBKLDTs12NGzqX7Ir8CHpjZPcPMW5RbkWUno84Q79ejJffSaC
	7FGLFTCQDx4Y4G1YK5suGFOoUhnJhg7PKM4d5kuXDoTGANPJQ2CFUZjz8EwVF845aapL
	iufzHk59POkx4AKvyDQ3jkCNFu0DQAntJdojlxqoscn5KEx2ZGhuoPbsPKh9y3qXX1wK
	leumB/6rNy1cQMIJr9OaP56eTzF5GCcbBK6GjcG3ENPuHxKmHhmVa+Pv6RaYgdp8mtxP
	pE4wpslNt+AWyIEj8mgwuVIx02Dv5nFIbgv7NoqfxZJw4mCOmUwqmo7+S9eNh07c7+Bx
	TA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2re6g1kkyp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:31:03 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2TAV2fp025759
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:31:02 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2TAV2GG028443
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:31:02 GMT
Received: from tomti.i.net-space.pl (/10.175.169.172)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 29 Mar 2019 03:31:01 -0700
Date: Fri, 29 Mar 2019 11:30:58 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] efidisk: null pointer dereference in
	grub_efidisk_get_device_name
Message-ID: <20190329103058.jogs63dbyo2xvaey@tomti.i.net-space.pl>
References: <cover.1553807708.git.eric.snowberg@oracle.com>
	<3ed0c20c8f25434978a18fd0402e492639f36b14.1553807708.git.eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3ed0c20c8f25434978a18fd0402e492639f36b14.1553807708.git.eric.snowberg@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9210
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=965
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903290076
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
X-List-Received-Date: Fri, 29 Mar 2019 10:31:08 -0000

On Thu, Mar 28, 2019 at 03:26:37PM -0600, Eric Snowberg wrote:
> Function grub_efi_find_last_device_path may return NULL when called
> from grub_efidisk_get_device_name
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

