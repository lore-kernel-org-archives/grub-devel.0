Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j7etu-0005IX-3z
	for mharc-grub-devel@gnu.org; Fri, 28 Feb 2020 07:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48367)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1j7etq-0005HV-Sy
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:37:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1j7etq-0006La-0F
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:37:50 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:60898)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1j7etp-0006LO-OV
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:37:49 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 01SCXCV3149006;
 Fri, 28 Feb 2020 12:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=OKY9dpD4JSGF0VFC82MQJlEUCuLVP2r+9jK6f7fc8CM=;
 b=gPlNXOBxC+je+6Tt5IoPTpnz8zUIGawf82oHLPPmwRrAuGBORIyh6vFReg1b0+cy+JXs
 /ZlDGCdSv/XTC3pk+Rbd9cQ3FKoQ4Z02iwlnOkSvL24LA1RHcsEsrPfUT4nwLHHwtmLa
 1j+BGoDOtfB4l4ZGBmELapD4KRxUR1f80P0blo9qiIHNOfusSSYzCPXfL8SW8ZrCsi8g
 vOGsdX1ixIaEYabsufJgJBmMHGt2xuIyK9RSwRaLkNn2Plqwa8uNau62Yx/NZeujRU60
 wnBrxnnfgPSdzdIFr+WNAOypuum9bUExvYUGZ7ol9DT0rOPJKQq/p1zEfcNfa0ZaYkD8 Ew== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 2ydct3jhph-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2020 12:37:48 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 01SCXmJw012169;
 Fri, 28 Feb 2020 12:37:47 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by aserp3030.oracle.com with ESMTP id 2ydcsf66bv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2020 12:37:47 +0000
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 01SCbkta015341;
 Fri, 28 Feb 2020 12:37:46 GMT
Received: from tomti.i.net-space.pl (/10.175.193.240)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 28 Feb 2020 04:37:45 -0800
Date: Fri, 28 Feb 2020 13:37:42 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] A set of trivial patches from the Fedora package
Message-ID: <20200228123742.oasikodb24dnrxzu@tomti.i.net-space.pl>
References: <20200225122553.1120216-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200225122553.1120216-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9544
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 spamscore=0 mlxlogscore=999 mlxscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2001150001
 definitions=main-2002280103
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9544
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 bulkscore=0
 impostorscore=0 spamscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 phishscore=0 mlxlogscore=999 mlxscore=0 suspectscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2001150001
 definitions=main-2002280103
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
X-List-Received-Date: Fri, 28 Feb 2020 12:37:52 -0000

On Tue, Feb 25, 2020 at 01:25:43PM +0100, Javier Martinez Canillas wrote:
> Hello,
>
> This is another set of patches that we have been carrying in the Fedora
> package for some time. The changes are mostly trivial and I guess won't
> be that controversial.
>
> The paches don't have dependency with each other and can be independently
> applied. I'm posting it as a set because I think that will make the review
> easier, but please let me know if you want them to be posted individually.

Except patches #8 and #9 Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

