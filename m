Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLdf-0001Jb-II
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:16:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36784)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1epLdd-0001JK-GN
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:16:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1epLdY-0001XS-I5
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:16:21 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:53986)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1epLdY-0001Wy-9V
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:16:16 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1NMBwjf039134; Fri, 23 Feb 2018 22:16:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=p5XHghkrxtrKWVcpLI/8aSrciB0n5kV16aCs11iWHh8=;
	b=l3w9fzSh91cxhyclqohGs6MSkDyPmpM9tU58RnM1Q9qGpWKAlV/Av0ZYTx+7xfYM9V9z
	xSSOqatNWKE84raJhGfm30x9MDIGjDFb34c/H9z0quDdLyhkgFVk8FJppguHzYPqzNPW
	cb4lRHD5YKTd2LLLBMP0d8reo82Xp9Mu5Le7i9cMT/pU1RrLBHeSzEJraODf+3ARfW+8
	9EkqiLU41yyZ1pEiAzfzSC5faEBtwzWxQzcF33/gOq7Ksr8m8usIRJ/H3/Nx3HP0FIW/
	VVaIT3tX8MZONwFT8T5Rf5y0W1LEmaeUpZQO5B4MORNEKHBhL+OKl80HOSmfW7LP9MyB
	/w== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2gaub302kb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 23 Feb 2018 22:16:13 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1NMBCnm017096
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Fri, 23 Feb 2018 22:11:12 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1NMBB3W013790;
	Fri, 23 Feb 2018 22:11:11 GMT
Received: from olila.local.net-space.pl (/10.175.181.254)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Feb 2018 14:11:11 -0800
Date: Fri, 23 Feb 2018 23:11:08 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] various cleanup
Message-ID: <20180223221108.GI20614@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180215103418.GR19041@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180215103418.GR19041@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8813
	signatures=668678
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802230269
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Fri, 23 Feb 2018 22:16:22 -0000

On Thu, Feb 15, 2018 at 11:34:18AM +0100, Daniel Kiper wrote:
> Sorry for delay.
>
> On Thu, Feb 01, 2018 at 06:18:48PM +0000, Leif Lindholm wrote:
> > So, sorry I dropped the ball on this last year.
> >
> > This series contains what I would hope to be non-contentious
> > cleanup in preparation for the functional changes (/fixes) for
> > the arm64 linux loader and its reuse in the arm-efi port.
> >
> >    1/10 Simply moves the EFI_PAGE definition to <grub/efi/memory.h>.
> >  2-7/10 Cleans up and aligns the macro and struct naming for
> >         <grub/cpu/linux.h>.
> >    8/10 Makes it possible to include <grub/arm/linux.h> in a non-native
> >         command or utility.
> > 9-10/10 Switches to use the arm/arm64 kernel header structs in the
> >         "file" command".
>
> I am OK, excluding patch 9, with this patch series. If there are no
> objections I will apply patches 1-8 and 10 next week.

Due to conflicts in patch 10 I have just applied patches 1-8.
Please repost patches 9 and 10.

FYI, this is last time when I sent commit confirmation.
If I send one in the future then this will be rather
exception than rule. So, if you receive my reviewed-by
and patch is not committed in a week or two then it means
that it fallen into abyss and you have to ping me.

Have a nice weekend,

Daniel

