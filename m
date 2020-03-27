Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHqDY-0004P6-PP
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 10:44:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44907)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <konrad.wilk@oracle.com>) id 1jHqDW-0004Or-6Q
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:44:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <konrad.wilk@oracle.com>) id 1jHqDT-0000E1-LM
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:44:12 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:58440)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
 id 1jHqDT-000071-CT
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:44:11 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 02REdcW2003079;
 Fri, 27 Mar 2020 14:44:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=I9dotHm+uRpk3yj6PNwCDR/dtodi58izvJ95F7NimAE=;
 b=X8azLNTr6cfgDs0Ug6tWF/yoxKTWEAiJnKZlaJyEJmNRLjSUSaLGopKXbbTWo/4Y6DK8
 KYGyjDVFHItL6kRCRn/olvB4Sn6NE4+IbHY6e5KsEsHdXvSwozXMhhCXGvtEmfNDA9d2
 pyaejeKRCnl4VUrAYnM9xIsN2G1jPcHbJ+/2RcztZoi+t5ga+lSI8fwvC9OCDS+hpx1g
 VSXtg0/rcRYFD5mpuKF/He9+jHIHi3IS5WK5I/DSj/Ykgp7wLL8aLCEc9fO3m/ZFtBsc
 WUlFeRZ4YUMe8V7jIhLicIhbq2B6kviHiG43Fqa2Tt5o4rU1UGmRN+/IcfsGPJ52EQOi dw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 301459bg2r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Mar 2020 14:44:05 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 02REc1je171283;
 Fri, 27 Mar 2020 14:44:04 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by aserp3030.oracle.com with ESMTP id 3006raemuh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Mar 2020 14:44:04 +0000
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 02REi3CH001695;
 Fri, 27 Mar 2020 14:44:03 GMT
Received: from char.us.oracle.com (/10.152.32.25)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 27 Mar 2020 07:44:02 -0700
Received: by char.us.oracle.com (Postfix, from userid 1000)
 id CF9F06A013F; Fri, 27 Mar 2020 10:44:09 -0400 (EDT)
Date: Fri, 27 Mar 2020 10:44:09 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
Message-ID: <20200327144409.GB10576@char.us.oracle.com>
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
 <20200325173854.epmdabeb7lo2uayt@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200325173854.epmdabeb7lo2uayt@tomti.i.net-space.pl>
User-Agent: Mutt/1.9.1 (2017-09-22)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9572
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 suspectscore=0
 phishscore=0 spamscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2003270135
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9572
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 mlxlogscore=999
 adultscore=0 suspectscore=0 impostorscore=0 mlxscore=0 spamscore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2003020000 definitions=main-2003270135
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
X-List-Received-Date: Fri, 27 Mar 2020 14:44:15 -0000

On Wed, Mar 25, 2020 at 06:38:54PM +0100, Daniel Kiper wrote:
> On Mon, Mar 23, 2020 at 07:53:15PM +0800, Tianjia Zhang wrote:
> > When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
> > commands instead of 'linux' and 'initrd'.
> >
> > Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> 
> Sorry, NAK! We do not want more "linuxefi" kinda commands in the GRUB upstream.

Are you saying that the existing 'linux' and 'initrd' should be fixed
to work under EFI?

Thanks.

