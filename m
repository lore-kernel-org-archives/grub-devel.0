Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHQXr-0001bK-W5
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 06:15:00 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hHQXo-0001af-Un
	for grub-devel@gnu.org; Fri, 19 Apr 2019 06:14:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hHQVS-0000By-HH
	for grub-devel@gnu.org; Fri, 19 Apr 2019 06:12:31 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:60140)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hHQVS-0000B4-8T
	for grub-devel@gnu.org; Fri, 19 Apr 2019 06:12:30 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3JABOIQ016026; Fri, 19 Apr 2019 10:12:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=a/E8tqlycd0ZRrtBzOVxE/2csNB68ypg39PoBW/TDRI=;
	b=PtF0wB2ikksXUZ/0B28p7Y7QjkvHuc3jNc21UHfromz/Wl3miRLMeOWqjzUOVWBm0n+P
	4b3qRu0Chjn4RylFSKLvDXClOmJ79IHA+ny2B5MVYFauvt2rECnchsg8Fp9CiN9fGk4u
	ycGEbQnoAj89HHEZloIBxq+hLnL7YhcdI4sGp9ach6pSaxBasPDW9M8XloAHOm4+Q0V/
	/+P4SHgAqHAgV/j2LPIgbK0NF7T5T+RyzjUq362Fw6bi5bZQhcIDAWy0NBWXA7FkJ0HN
	CEAVuELLJnlLkla06/BI+eArPlO1jvuOMnIWvqrRkuxeO8eGm5h26X+cjcU3Oh/xIs8a
	EA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
	by userp2120.oracle.com with ESMTP id 2rusnfb6rp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Apr 2019 10:12:15 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
	by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3JACFkm027915; Fri, 19 Apr 2019 10:12:15 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserp3020.oracle.com with ESMTP id 2rv2twe4n2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Apr 2019 10:12:15 +0000
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3JAC8IX006751;
	Fri, 19 Apr 2019 10:12:08 GMT
Received: from tomti.i.net-space.pl (/10.175.214.26)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Apr 2019 03:12:06 -0700
Date: Fri, 19 Apr 2019 12:12:02 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: adrian15 <adrian15sgd@gmail.com>
Cc: grub-devel@gnu.org, eric.snowberg@oracle.com, glaubitz@physik.fu-berlin.de,
	jesusdf@gmail.com, list@eworm.de, phcoder@gmail.com
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
Message-ID: <20190419101202.x3xpa2bmvjwlhm6u@tomti.i.net-space.pl>
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
	<8e4ccbe7-4316-914f-a619-c1b0fa1e2957@gmail.com>
	<20190418102958.45f2p3iyaqfnwtao@tomti.i.net-space.pl>
	<5aef1f5c-0e85-adf7-2004-da143693e71b@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <5aef1f5c-0e85-adf7-2004-da143693e71b@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9231
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=795
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904190076
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9231
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=824
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904190076
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	x3JABOIQ016026
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 19 Apr 2019 10:14:57 -0000

On Fri, Apr 19, 2019 at 09:19:35AM +0200, adrian15 wrote:
> El 18/04/19 a las 12:29, Daniel Kiper escribi=F3:
> > On Sat, Apr 13, 2019 at 12:54:53PM +0200, adrian15 wrote:
> >> I confirm this patch applied over 2.04rc1 tag enables me to build gr=
ub
> >> on my system.
> >> Thank you very much!
> >
> > May I add "Tested-by: adrian15 <adrian15sgd@gmail.com>" to this patch=
?
> >
> > Daniel
> No problem.

Thanks!

Daniel

