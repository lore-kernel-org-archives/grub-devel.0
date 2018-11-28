Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRzQX-0001v0-SU
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2018 07:58:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45709)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRzQV-0001ku-Ab
	for grub-devel@gnu.org; Wed, 28 Nov 2018 07:58:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRzQQ-0004cM-6s
	for grub-devel@gnu.org; Wed, 28 Nov 2018 07:58:47 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47500)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRzQP-0004aP-Ul
	for grub-devel@gnu.org; Wed, 28 Nov 2018 07:58:42 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wASCwcFp025638; Wed, 28 Nov 2018 12:58:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=4FCeSvNoZtzaNzegwB5hqjJRgpVhJ4eOTbCxdya6ce0=;
	b=1bik+aKalxVnfL8p1CH9lvGSKpe8NqYmzumgMUPf4g20OgnkonTWytyXPPUsWpE8lDPu
	08CooVEVHl8Tzj3QghYyCBDRROUO0kXn6+lgNAAXbbxlcPVsUiJyCItU4jabClV+PftC
	O90YS+R6zHEX0aYobvjn6ZhDMDlCe2KCU2/Z9bjbKX4WBU9ZrQFBB4dzxtQBVb68z7KU
	U8kvi1YSYqh3Q1ipa5fkt52EPid6pm+itHwJ78z8vuqOZ3yK8gzcIarSLc3QOpuCa8yo
	V196xCXrqXlP2NUpIG1P/vSSlkUfyU7TItcBIfVjKE+PY/Bx4/biVsswsN38QU4gEelM
	8w== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2nxxkqhyaq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 28 Nov 2018 12:58:38 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wASCwYVu031616
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 28 Nov 2018 12:58:35 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wASCwYsx010064;
	Wed, 28 Nov 2018 12:58:34 GMT
Received: from tomti.i.net-space.pl (/10.175.222.155)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 28 Nov 2018 04:58:33 -0800
Date: Wed, 28 Nov 2018 13:58:30 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, julian.klode@canonical.com
Subject: Re: [PATCH] ofnet: fix build regression in
	grub_ieee1275_parse_bootpath
Message-ID: <20181128125830.dkbu5bxb7nct2sev@tomti.i.net-space.pl>
References: <1543360646-135229-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1543360646-135229-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811280115
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Wed, 28 Nov 2018 12:58:48 -0000

On Tue, Nov 27, 2018 at 03:17:26PM -0800, Eric Snowberg wrote:
> The grub_ieee1275_parse_bootpath function (commit a661a32, ofnet: Initialize
> structs in bootpath parser.) introduces a build regression on SPARC:
>
> cc1: warnings being treated as errors
> net/drivers/ieee1275/ofnet.c: In function 'grub_ieee1275_parse_bootpath':
> net/drivers/ieee1275/ofnet.c:156: error: missing initializer
> net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'client_addr.type')
> net/drivers/ieee1275/ofnet.c:156: error: missing initializer
> net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'gateway_addr.type')
> net/drivers/ieee1275/ofnet.c:156: error: missing initializer
> net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'subnet_mask.type')
> net/drivers/ieee1275/ofnet.c:157: error: missing initializer
> net/drivers/ieee1275/ofnet.c:157: error: (near initialization for 'hw_addr.type')
> make[3]: *** [net/drivers/ieee1275/ofnet_module-ofnet.o] Error 1
>
> Initialize the entire structure.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Pushed with minor changes. Thanks!

Daniel

