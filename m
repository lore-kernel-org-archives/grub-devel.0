Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHQsW-0000jQ-5n
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 06:36:20 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hHQsU-0000jI-0V
	for grub-devel@gnu.org; Fri, 19 Apr 2019 06:36:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hHQsS-00059l-PV
	for grub-devel@gnu.org; Fri, 19 Apr 2019 06:36:17 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:58188)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hHQsS-00059K-IB; Fri, 19 Apr 2019 06:36:16 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3JAYsnE025636; Fri, 19 Apr 2019 10:36:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=8DnAvo3ujbnZTv3Wb9MNxpxoVNaVwvXcZr9rR3sg9/U=;
	b=P3HnLV+0i8NXtRn12xdlUwYTwrK/OrWBzhzGNrN7ypA8KdcNIxrycAHW+p2odUAIyhKI
	ExvfYFfGHJNFSGM8YdzpBlha95SLhnNoM8GPe4YA6CxFUcJkxI5eMjibK4KivZOU2xGk
	yPsH8s7jek+DDjN0F+vN2WaMvrURKnC7mxpwWu/cy5TV3v8v7viLK2e/fMvRve64jP3G
	DJf3N2+KFwA47ZtVTqy/6HI5V3aGnS4twpN0Ee1u+GIS7OtjzdpPQ7zqYiHt4nI+BxZo
	NY+SLN9xvpSQL26qqCnscwsx0YBbZLT/4MaOEv3Sst9O40LlRWGa+8xVm3FhEQvGxvQD
	sw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
	by aserp2130.oracle.com with ESMTP id 2ru59dnc5m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Apr 2019 10:36:07 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
	by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3JAYMBm027094; Fri, 19 Apr 2019 10:36:07 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserp3030.oracle.com with ESMTP id 2rwe7bf8w4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Apr 2019 10:36:07 +0000
Received: from abhmp0020.oracle.com (abhmp0020.oracle.com [141.146.116.26])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x3JAa64k013084;
	Fri, 19 Apr 2019 10:36:06 GMT
Received: from tomti.i.net-space.pl (/10.175.214.26)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Apr 2019 03:36:05 -0700
Date: Fri, 19 Apr 2019 12:36:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: agraf@csgraf.de, leif.lindholm@linaro.org
Cc: xypron.glpk@gmx.de, grub-devel@gnu.org, bug-grub@gnu.org,
	Julien ROBIN <julien.robin28@free.fr>
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Message-ID: <20190419103601.pe3qekm2yvzuexuz@tomti.i.net-space.pl>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9231
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=637
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904190079
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9231
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=666
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904190079
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Fri, 19 Apr 2019 10:36:19 -0000

On Thu, Apr 18, 2019 at 05:14:58PM +0200, Heinrich Schuchardt wrote:
> On 4/18/19 12:41 PM, Daniel Kiper wrote:
> > On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
> > > Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
> > > boundary") grubarm.efi crashes. Let's revert it.
> >
> > Everywhere or on a specific machines?
>
> I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
> qemu-arm-system -machine virt with the current Debian Buster GRUB.

Leif, Alex, could you take closer look at this thread? I would like to
know what to do with reported issues in it and in particular we should
get or not the patch itself.

Daniel

