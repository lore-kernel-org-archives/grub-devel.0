Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fwoXh-0005I9-8g
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2018 09:05:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fwoXf-0005I0-3M
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:05:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fwoXa-0002lf-SE
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:05:18 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:53146)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fwoXa-0002fk-Gf
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:05:14 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w83D4HSP020858; Mon, 3 Sep 2018 13:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=6Kl7egSW5afFENoM9frD/EL5hExPG/Shb2Gurhn1aGM=;
	b=goBlomWk9xvO57mxIY1mtcyPE9y6QPGc152+EZgQQKu2FRXm/pyJKx5y6N5Zpn3FG0cD
	Jx8kv4yN9XCmHwnTmZxVSwfQQOtdcWEone636Sh/SV2JEvRytefzksXiQ/bssiCZRGZd
	NWBSsqKPnqJDmcAqf0Bm/zZ6ZqSsyCUrG/UZE7vaktjFYh0E95SXfORYmplLbEJhARSE
	kPQG8KLWzlPjwFKsgwY6InhaaHQWKmaSexQRrFqOYdyHkKzhyk0U6hwuBFP/CZsZrR0Q
	w9bZrbo4QWS65QzVPm3loU2bTpbEqW42mLWpIG3x8ZKgilhfCK/uYOUflB7DuW1AC7nl
	kg== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2m7j6t7x7v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 03 Sep 2018 13:05:09 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w83D58tK000589
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 3 Sep 2018 13:05:08 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w83D573o025391;
	Mon, 3 Sep 2018 13:05:07 GMT
Received: from olila.i.net-space.pl (/10.175.220.79)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 03 Sep 2018 06:05:07 -0700
Date: Mon, 3 Sep 2018 15:05:04 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-module-verifier: report the filename or modname in
	errors.
Message-ID: <20180903130504.GD4609@olila.i.net-space.pl>
References: <20180801162303.15532-1-pjones@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180801162303.15532-1-pjones@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9004
	signatures=668708
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=836
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1809030139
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
X-List-Received-Date: Mon, 03 Sep 2018 13:05:20 -0000

On Wed, Aug 01, 2018 at 12:23:03PM -0400, Peter Jones wrote:
> Make it so that when grub-module-verifier complains of an issue, it tells you
> which module the issue was with.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

