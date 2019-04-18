Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH4Qd-00010D-PG
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 06:38:03 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38059)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4Qb-0000jj-Iu
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:38:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4J3-0003jD-1O
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:30:13 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:39704)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hH4J2-0003iH-QN
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:30:12 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IASxRx089040; Thu, 18 Apr 2019 10:30:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=V2KO602GFPET93ehckD8sINGyAKs1uZPVUvCeSDbsMQ=;
	b=y/wqGfwFO8ppZv84Zg6pkDM8Lna4l+wPbZgAjy01Ex4BGuNBhvdOaArebsa/YfFICckf
	DOUmj2YEgUax7MiuNFnA8Yv+vEKGIM0WJH/ZVEKhPMrzfTVmcKs0oU85wbJ00baoRMDi
	g4f42dykLGEIFRLO7ot3SwU0inlq4bVk1qA/V07bx3tJc0JUvabTEfQpZR67oEINWt12
	VfDZWjcZ6PORUc0YhFzKw261CkoBr5QcN0K4L2AuZbGs2YiLg+bz06vUV7YOOfo+g82e
	l70pwM5ed/WVbK0uzl6DS4PqoHOnDa0/FUXiruYu//8Kn/69YLgx7PqY6o7B0X+OhZOM
	NQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
	by aserp2130.oracle.com with ESMTP id 2ru59dg20p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:30:06 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
	by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IASSXK003903; Thu, 18 Apr 2019 10:30:05 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3020.oracle.com with ESMTP id 2rubq7eetu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:30:05 +0000
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3IAU2AJ015027;
	Thu, 18 Apr 2019 10:30:02 GMT
Received: from tomti.i.net-space.pl (/10.175.212.89)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Apr 2019 03:30:02 -0700
Date: Thu, 18 Apr 2019 12:29:58 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: adrian15 <adrian15sgd@gmail.com>
Cc: grub-devel@gnu.org, eric.snowberg@oracle.com, glaubitz@physik.fu-berlin.de,
	jesusdf@gmail.com, list@eworm.de, phcoder@gmail.com
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
Message-ID: <20190418102958.45f2p3iyaqfnwtao@tomti.i.net-space.pl>
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
	<8e4ccbe7-4316-914f-a619-c1b0fa1e2957@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8e4ccbe7-4316-914f-a619-c1b0fa1e2957@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=734
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904180074
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=775
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904180074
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
X-List-Received-Date: Thu, 18 Apr 2019 10:38:02 -0000

On Sat, Apr 13, 2019 at 12:54:53PM +0200, adrian15 wrote:
> I confirm this patch applied over 2.04rc1 tag enables me to build grub
> on my system.
> Thank you very much!

May I add "Tested-by: adrian15 <adrian15sgd@gmail.com>" to this patch?

Daniel

