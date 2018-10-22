Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEYuo-0005bv-MR
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 08:02:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYuh-0005bA-HY
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:02:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYuV-000868-JT
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:02:23 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:36006)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gEYuP-000804-U9
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:02:11 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9MBxSn7175200; Mon, 22 Oct 2018 12:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=ds0lgMfLikrA6/bVtgiu4cjpvUv0Em7wBcszhvdCp4I=;
	b=Y2+DfYnBuQriWOsYo8yenchn5fodrOlWPLg8z7iO4nCw/ojHEWIG+1s7S6jAifGZ9n1n
	fBFoYNMnBsg+Q/vJ0I75vJ12dOXtuiTo0osBgexHO6mJ38ZUl+HcxpMsL9PPkcRs3DqM
	57ovDbergCnw3sVoqarJJs4THGTNbYFQklsJucXixUmmrWfZGu0JQMznUaBlFKQB26zR
	2dZK5HLhymcCPMZXUDk/ujM0ztvVJQQKdxRPlpKZFs5Re+kvrF5XwGqvxD+YBECeddUN
	GHXJr6QX5IPF7Wkp6eADjKot4e9e6XI9G60loEVDkiRPabetn0v/FAMlzZogTaGtZDTW
	zw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2n7vapnya4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 22 Oct 2018 12:02:03 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9MC226Y009745
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 22 Oct 2018 12:02:03 GMT
Received: from abhmp0020.oracle.com (abhmp0020.oracle.com [141.146.116.26])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9MC21ZU010377;
	Mon, 22 Oct 2018 12:02:02 GMT
Received: from olila.i.net-space.pl (/10.175.186.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Oct 2018 05:02:01 -0700
Date: Mon, 22 Oct 2018 14:01:57 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 17/18] xenpvh: support grub-install for xenpvh
Message-ID: <20181022120157.GG4548@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-18-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-18-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9053
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=888
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810220105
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
X-List-Received-Date: Mon, 22 Oct 2018 12:02:31 -0000

On Tue, Oct 09, 2018 at 01:03:16PM +0200, Juergen Gross wrote:
> Add xenpvh support to grub-install.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

+/- XENPVH play still Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

