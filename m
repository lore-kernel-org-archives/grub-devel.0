Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNdrV-0000VL-5l
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 10:13:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36434)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iNdrN-0000FM-NP
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:13:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iNdrM-0002go-8N
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:13:05 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:47730)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iNdrM-0002Pa-0U
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:13:04 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9ODugNP145763;
 Thu, 24 Oct 2019 14:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=IbOn9yvHUxgaMijszk7C7sxCnm6bndZrTsMGD/uFNng=;
 b=duUECgdNk3744Y1OOP5QIr508N+kJSHRThQP8mQmec/TtpgcS6T/Gg4aGHuPqA5uoqMj
 5VCpP3ALX0eBGbi+4md9fsFKZgNTN3an9OqPhBbaJi+73LgVMk0JYXki2x/heR8QzbKL
 33JQATP0m/PQ5bH2x463sKMxqVmlJ/qe7vApVTSc3VVyFMD1eOftX3QZDfcSOfFv+Ono
 nHjR0g2qeipqeX/Y1JPKtoSc59tth6VgswaU8ZszXAtdIaOM35Z7GObHPzv1bDx50G76
 mKhGTHWtVkJRqAdFCQ9l3u5C9H1fdcbrvrOG9ce7BCajfwha2tmWDi1tOiI4WgZVzSWI MQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 2vqu4r3rcp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2019 14:12:00 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9ODqw5f110264;
 Thu, 24 Oct 2019 14:12:00 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by userp3020.oracle.com with ESMTP id 2vtsk4vx0b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2019 14:12:00 +0000
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x9OEBxMa029762;
 Thu, 24 Oct 2019 14:11:59 GMT
Received: from tomti.i.net-space.pl (/10.175.165.209)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Thu, 24 Oct 2019 07:11:59 -0700
Date: Thu, 24 Oct 2019 16:11:55 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 2/5] net/dhcp: Consistently use decimal numbers for
 DHCP/BOOTP options enum
Message-ID: <20191024141155.2ut6fcdxcbluy7an@tomti.i.net-space.pl>
References: <20191023130034.12834-1-javierm@redhat.com>
 <20191023130034.12834-3-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191023130034.12834-3-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9419
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910240133
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9419
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910240133
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Thu, 24 Oct 2019 14:13:12 -0000

On Wed, Oct 23, 2019 at 03:00:30PM +0200, Javier Martinez Canillas wrote:
> The DHCP Options and BOOTP Vendor Extensions enum values are a mixture of
> decimal and hexadecimal numbers. Change this to consistently use decimal
> numbers for all since that's how these values are defined by RFC 2132.
>
> Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

