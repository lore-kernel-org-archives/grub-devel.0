Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9okI-0000c4-Em
	for mharc-grub-devel@gnu.org; Fri, 29 Mar 2019 06:28:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38893)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h9okG-0000Zu-10
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:28:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h9okE-0002Ab-0W
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:28:19 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:48510)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h9okA-00024Y-8L
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:28:16 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2TAOKHZ006773
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:28:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Fjh17AP7+tDUgWMhCW7iDEGei3iODJAnfz62eSKVdNA=;
	b=f6Hi++mByMq2vd5Bh1oVmLVm2PX7xPfxuNfirNco8IG8eLDBvg/6yMBaeUavhe22Csts
	1egUW8MfJxpxTasNiOBQWES9+EuJHXjqfJVVPBjFnrfSE8AxdpKiFLNtf4ftuLtLWscq
	Xp0tYrbTtSYabw3mxmcui5rL+fPX6SGN1YcQ+Eo3hM2lDi81eODTPlo38cAjEC4bgBal
	NIiOy9vxG4OKjykypDmlB9I/Hmp/ztoabQ6I4ZMfdKa0n3xIyXD4u25H4wudIjHBC+kN
	oZljknPrdOny2OqCQeoBVR4OJnuLxYKyEfNdiUUBAfuSkDWJDb454lcdVbTZVrxI8hPH
	zw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2re6g1kkkb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:28:04 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2TAS3wG005431
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:28:03 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2TAS2Xr026740
	for <grub-devel@gnu.org>; Fri, 29 Mar 2019 10:28:03 GMT
Received: from tomti.i.net-space.pl (/10.175.169.172)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 29 Mar 2019 03:28:02 -0700
Date: Fri, 29 Mar 2019 11:27:58 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] efidisk: null pointer dereference in is_child
Message-ID: <20190329102758.2i5kcge2n5zydwsq@tomti.i.net-space.pl>
References: <cover.1553807708.git.eric.snowberg@oracle.com>
	<611df2359bdc9299a2998ac4c2c589ca0ea4ea0c.1553807708.git.eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <611df2359bdc9299a2998ac4c2c589ca0ea4ea0c.1553807708.git.eric.snowberg@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9210
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=850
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
X-List-Received-Date: Fri, 29 Mar 2019 10:28:21 -0000

On Thu, Mar 28, 2019 at 03:26:36PM -0600, Eric Snowberg wrote:
> Function grub_efi_find_last_device path may return NULL when called
> from is_child.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

