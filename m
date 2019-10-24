Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNdyk-0006nX-BD
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 10:20:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37531)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iNdyb-0006j8-NF
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:20:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iNdya-00062A-Cq
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:20:33 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:46092)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iNdya-00061U-1I
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:20:32 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9OEFDSD184748;
 Thu, 24 Oct 2019 14:20:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=733Me0HBVjizhtoZb1LdrJjegsDyh0MD/Vv4qNmjsoM=;
 b=NKXxuqKfzhxfzkCtmw79Vgob65hIf8MQoS9RNT6TwlZ8TVw0jT+2LuzVffQfKw914np3
 pwCYCXhAQ09nIu+Pvl8xmP17EO2hXXKAbnn5fygfJolnKWHqXuSUE6z745uRsb3ULvWr
 oNgEMwa/g6RSMSQtvTO700pRuQvaF4yWkIyXLhkUDhUwtq0779QfY3gkMFbaSVD4jD8p
 SJ8CuFSqHeiyONMOamn8GKzKv9C3HA5ECWHQHbialXsLFJJOlaXiQvabf2q+8ih0yXYW
 Fc5yhBX7gFAnqkrdsPJzu9YZo7p6biy+pYJffS0MkIrYrjaFdeXbuVMkoDf0M+DMZXrz AA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2vqswtv3my-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2019 14:20:27 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9OEEPX9068617;
 Thu, 24 Oct 2019 14:20:26 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by aserp3030.oracle.com with ESMTP id 2vtm24maew-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2019 14:20:25 +0000
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x9OEKMgm002410;
 Thu, 24 Oct 2019 14:20:24 GMT
Received: from tomti.i.net-space.pl (/10.175.165.209)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Thu, 24 Oct 2019 07:20:21 -0700
Date: Thu, 24 Oct 2019 16:20:17 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Robert Marshall <rmarshall@redhat.com>
Subject: Re: [PATCH v4 5/5] docs: Update info with grub.cfg netboot selection
 order
Message-ID: <20191024142017.hy2iam7hiogkn4hc@tomti.i.net-space.pl>
References: <20191023130034.12834-1-javierm@redhat.com>
 <20191023130034.12834-6-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191023130034.12834-6-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9419
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910240134
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9419
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910240134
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
X-List-Received-Date: Thu, 24 Oct 2019 14:20:35 -0000

On Wed, Oct 23, 2019 at 03:00:33PM +0200, Javier Martinez Canillas wrote:
> From: Robert Marshall <rmarshall@redhat.com>
>
> Add documentation to the grub info page that specifies the order
> netboot clients use to select a grub configuration file.
>
> Signed-off-by: Robert Marshall <rmarshall@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

