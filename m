Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMuzV-0000H8-1l
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 10:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45254)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMuzR-0000Bw-LO
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:18:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMuzQ-00008C-5H
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:18:25 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:33932)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iMuzP-00007o-Ss
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:18:24 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9MDxcO2038998;
 Tue, 22 Oct 2019 14:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=NRWa2TlyuJ885pUlIO9OOMXyxM8ilofK/jxIgCjldtI=;
 b=W978GyTVW2GhXVP3NLc38wpGRcnbEXlWWqRYOGcvdjWmKs3QYd10J+rFNjKLHy4kpSUP
 GrH7XhQuioSGSjAjDe07A9jfoibOq7cLmkonWBaJAZGb8/qHb/kb42G8sJpoCZaDqHoa
 soLypDBQKkCk3JwAF/srS4vP2fY05tKSh2cWrmYCWXUGNXVcyY4kgEdXYBeKPS4d07fj
 Xrh6B9qrMZfh+GsYmibeeIIZceZMgHXzCXwesgBf1OBFzfLvxGlOhBC4jGV8bMngF5Cm
 YK9sma9Rrrbb6rvE6G1LBUpUDT8mZP7zbV6/UCqkdOj9jMC2fo6M4IDw2Ua5EF6QOMny Dw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2vqswtf466-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2019 14:18:20 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9ME78kw102612;
 Tue, 22 Oct 2019 14:16:19 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by aserp3030.oracle.com with ESMTP id 2vsx22tm2a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2019 14:16:19 +0000
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x9MEGFvZ024907;
 Tue, 22 Oct 2019 14:16:17 GMT
Received: from tomti.i.net-space.pl (/10.175.193.241)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Tue, 22 Oct 2019 07:16:14 -0700
Date: Tue, 22 Oct 2019 16:16:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Subject: Re: [PATCH v3 2/5] net/dhcp: Consistently use hexadecimal numbers
 for options enum
Message-ID: <20191022141611.3xvviuvk6hvvzftc@tomti.i.net-space.pl>
References: <20191022084814.8071-1-javierm@redhat.com>
 <20191022084814.8071-3-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191022084814.8071-3-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9417
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910220131
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9417
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910220131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Oct 2019 14:18:27 -0000

On Tue, Oct 22, 2019 at 10:48:11AM +0200, Javier Martinez Canillas wrote:
> The bootp/dhcp options enum values are a mixture of hexadecimal and decimal
> numbers. Change this to consistently use hexadecimal numbers for all values.
>
> Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
> Changes in v3:
> - Add patch to cleanup bootp/dhcp options enum.
>
> Changes in v2: None
>
>  include/grub/net.h | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
>
> diff --git a/include/grub/net.h b/include/grub/net.h
> index 4a9069a1474..a6982990ab0 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -462,13 +462,13 @@ enum
>      GRUB_NET_BOOTP_DOMAIN = 0x0f,
>      GRUB_NET_BOOTP_ROOT_PATH = 0x11,
>      GRUB_NET_BOOTP_EXTENSIONS_PATH = 0x12,
> -    GRUB_NET_DHCP_REQUESTED_IP_ADDRESS = 50,
> -    GRUB_NET_DHCP_OVERLOAD = 52,
> -    GRUB_NET_DHCP_MESSAGE_TYPE = 53,
> -    GRUB_NET_DHCP_SERVER_IDENTIFIER = 54,
> -    GRUB_NET_DHCP_PARAMETER_REQUEST_LIST = 55,
> -    GRUB_NET_DHCP_TFTP_SERVER_NAME = 66,
> -    GRUB_NET_DHCP_BOOTFILE_NAME = 67,
> +    GRUB_NET_DHCP_REQUESTED_IP_ADDRESS = 0x32,
> +    GRUB_NET_DHCP_OVERLOAD = 0x34,
> +    GRUB_NET_DHCP_MESSAGE_TYPE = 0x35,
> +    GRUB_NET_DHCP_SERVER_IDENTIFIER = 0x36,
> +    GRUB_NET_DHCP_PARAMETER_REQUEST_LIST = 0x37,
> +    GRUB_NET_DHCP_TFTP_SERVER_NAME = 0x42,
> +    GRUB_NET_DHCP_BOOTFILE_NAME = 0x43,

Ugh... Checked RFC 2132. And it uses decimals instead of hexes.
So, could you convert all of them to decimals? If you do that
feel free to add my RB here. Sorry for the confusion. I should
consult the RFC earlier.

Daniel

