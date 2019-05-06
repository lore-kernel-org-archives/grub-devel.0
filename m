Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hNbJV-0006Pw-CK
	for mharc-grub-devel@gnu.org; Mon, 06 May 2019 06:57:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58097)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hNbJS-0006PL-TI
	for grub-devel@gnu.org; Mon, 06 May 2019 06:57:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hNbJR-0002g1-WC
	for grub-devel@gnu.org; Mon, 06 May 2019 06:57:38 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:38184)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hNbJR-0002dy-P9
	for grub-devel@gnu.org; Mon, 06 May 2019 06:57:37 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x46ArwCr071722; Mon, 6 May 2019 10:57:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=CHV5vRCM2Ovh41e56zQ/aYHRBI4gDuAJGuCQyH5pVZ4=;
	b=a309iLKM7iZLH0swhDd7p9gbKspeqGEKw7bzxuCXJUHduQmuljni9Pj9Hx6QdpWG4v3c
	V/9cXqBvTdEwYqnvrCQXc5x6q84uQoCGlgIqVfNWSZ8iSvMpgYCuLua/vurRU+6bBqkW
	R+xLbRZKvOhfB4vrj+zK9oAOE8OTMNgM0UpfKPdep3MNY+dJivM1ZgyPE/RkfiVGpMxz
	dBKNyYfm+deQbiRHj1rTP3c0JppflfTgX5oTvSeJVMtITM4XEAP6ynF0+Wrchqu9VKA+
	vmxy1R/hXOsPsGwsZBS70UUeU2m8MReo/1gMckGK3A6z39CuThNMkO/2qvwsoQdkaa/C
	GQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by aserp2130.oracle.com with ESMTP id 2s94b5nrsv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 06 May 2019 10:57:22 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x46ArxtY052916; Mon, 6 May 2019 10:55:22 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3030.oracle.com with ESMTP id 2sagyta312-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 06 May 2019 10:55:21 +0000
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x46AtIRf004243;
	Mon, 6 May 2019 10:55:18 GMT
Received: from tomti.i.net-space.pl (/10.175.191.118)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 06 May 2019 03:55:17 -0700
Date: Mon, 6 May 2019 12:55:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Alexander Graf <agraf@csgraf.de>, grub-devel@gnu.org,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>,
	Steve McIntyre <steve@einval.com>, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH v2 0/2] Fix fallout from 4k section alignment patch
Message-ID: <20190506105513.ogrovbaqti5o2pcm@tomti.i.net-space.pl>
References: <20190430204357.25059-1-agraf@csgraf.de>
	<20190501162400.isn2zpcvh5s7wk2o@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190501162400.isn2zpcvh5s7wk2o@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9248
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=896
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1905060096
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9248
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=929
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1905060096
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
X-List-Received-Date: Mon, 06 May 2019 10:57:39 -0000

On Wed, May 01, 2019 at 05:24:00PM +0100, Leif Lindholm wrote:
> On Tue, Apr 30, 2019 at 10:43:55PM +0200, Alexander Graf wrote:
> > Commit a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> > broke ARM builds. There were 2 reasons for that:
> >
> >   1) An NX bug that was lingering forever in the code base and only got
> > triggered because of the change
> >
> >   2) A missing adjustment in the original patch
> >
> > This patch set fixes both issues, making 32bit ARM targets for UEFI
> > fully functional again for me.
>
> This looks good to me.
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> Tested-by: Leif Lindholm <leif.lindholm@linaro.org>

Pushed! Thanks guys for fixing that.

Daniel

PS I am back from vacation. I will try to reply for all lingering
   emails by the end of this week.

