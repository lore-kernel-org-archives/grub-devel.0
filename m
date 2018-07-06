Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbT3I-00046o-NV
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 11:53:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33969)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbT3H-00045F-0p
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:53:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbT3D-0001XQ-VO
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:53:43 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:45520)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbT3D-0001Wk-L2
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:53:39 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66Fn7cM101805; Fri, 6 Jul 2018 15:53:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=pcNfgiP0sd64zq3yZe4UPeMho/Appv6wofCd60ZVkJg=;
	b=wP69U9mHL+f4s2ewMUy7Xl6Jsdgs2ClMJRD5a6jSedNl7qMbxbEuqUy7Jg3Hfu5ataoB
	f8RjOYX7ZKykZIhsazh1d8Qd+M6+4KDAKJeGxaCniS/XqPCE+cSFtbQNkAAPpgthLgD6
	Z/qTlSCqMoHSV+Ujx2tJzlhQ8bLkwXJQH2utfHmzY5qKBWFQJT+WexqVgwoqmGS+fxoc
	+1UCsj42haux+zlY2QzhqiXhEkVIpNofAhA0Sa2FxSmwz37dhj5uGxPioG5wxBCrc1RX
	Vt/nbWInTtEI0usiPxByKyVmAkJ/xoDBQZploFfxGko36OIekXKf4bs3qenH5E1GghTX
	mQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2k0dnjt7vj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 15:53:38 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w66Frb0C018710
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 15:53:37 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w66FrbeR017301;
	Fri, 6 Jul 2018 15:53:37 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 08:53:37 -0700
Date: Fri, 6 Jul 2018 17:53:33 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 5/6] arm: delete unused efi support from loader/arm
Message-ID: <20180706155333.GQ26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-6-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-6-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060175
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Fri, 06 Jul 2018 15:53:44 -0000

On Wed, Jun 27, 2018 at 06:17:19PM +0100, Leif Lindholm wrote:
> The 32-bit arm efi port now shares the 64-bit linux loader, so delete
> the now unused bits from the 32-bit linux loader.
>
> This in turn leaves the grub-core/kern/arm/efi/misc.c unused, so
> delete that too.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

LGTM.

Daniel

