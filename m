Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iFdXc-0002cD-LV
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2019 08:15:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43993)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iFdXa-0002aE-0n
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:15:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iFdXZ-0002xF-0i
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:15:33 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:39322)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iFdXY-0002wv-Ol
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:15:32 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x92C94pu123421;
 Wed, 2 Oct 2019 12:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=YHfpU/ko7gF3hD3J5XcGajwrVf7Nwm9IBZX87fXoMQY=;
 b=kxEOi8fkZZNN6HouaoHTuO1xUollXDLTMPen/CuPm+2a9s1w+G537spsl8Cf6/wpRewk
 Y5O1250oO73wPURbgiwPa/z7ZENzub3axdCqaxuAJe5MYbee9G2hWYw4Q58vbJnwUsFS
 HM2akhLDU9zE049sYclH+HhtHHSjEmCJekGTnRTHUjADf6DF8hxAfIqmXCkqZUF9h3OH
 77RJra+/8RURvPCDiHeREUgJnQRIbQY5IsIFC1C/pWuNETCz4z8VOIWSTKXNn6oy/8fH
 VsYYhCDd5fHtr01grKMN/XsprEgeffUWBpB2v0ME7Ko69ddH92aADB89WqKNUdXgOevP Ag== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 2v9yfqcgnq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 02 Oct 2019 12:15:31 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x92C8aJg102285;
 Wed, 2 Oct 2019 12:15:30 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3020.oracle.com with ESMTP id 2vckynuaq9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 02 Oct 2019 12:15:30 +0000
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x92CFUF6028545;
 Wed, 2 Oct 2019 12:15:30 GMT
Received: from tomti.i.net-space.pl (/10.175.221.225)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 02 Oct 2019 05:15:29 -0700
Date: Wed, 2 Oct 2019 14:15:26 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Prarit Bhargava <prarit@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2] Fix bad test on GRUB_DISABLE_SUBMENU.
Message-ID: <20191002121526.xjkww2n6kqlqspur@tomti.i.net-space.pl>
References: <20190930150016.21041-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190930150016.21041-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9397
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=948
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910020117
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9397
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910020117
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 02 Oct 2019 12:15:35 -0000

On Mon, Sep 30, 2019 at 05:00:16PM +0200, Javier Martinez Canillas wrote:
> From: Prarit Bhargava <prarit@redhat.com>
>
> The GRUB_DISABLE_SUBMENU option is different than the others in the sense
> that it has to be set to "y" instead of "true" to be enabled.
>
> That causes a lot of confusion to users, some may wrongly set it to "true"
> expecting that will work the same than with most options, and some may set
> it to "yes" since for other options the value to set is a word and not a
> single character.
>
> This patch changes all the grub.d scripts using the GRUB_DISABLE_SUBMENU
> option, so they check if it was set to "true" instead of "y", making it
> consistent with all the other options.
>
> But to keep backward compatibility for users that set the option to "y" in
> /etc/default/grub file, keep testing for this value. And also do it for
> "yes", since it is a common mistake made by users caused by this option
> being inconsistent with the others.
>
> Signed-off-by: Prarit Bhargava <prarit@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

