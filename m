Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGTg-0005G4-35
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:09:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGTc-0005EK-I4
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:09:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGTX-0001ay-Kz
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:09:16 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:42428)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGTX-0001aU-9S
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:09:11 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1F9viSS006677; Thu, 15 Feb 2018 10:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=IawQroS8AiJZhRbOkbfTZSk0wxVebWyUFXUfw7ns2ws=;
	b=vlpnL7N2RFEy5KYeK5lqb8gpiZyucbBqPzoI9jreSjdVJwWlafAI21hyf8O4mgrhFPKd
	pfdQzz20OS8VCWuQjEQPKc0u9IG4LVtMSmeys92QX2Pe+iFBg6DWsTyWR7mhpW11XDrI
	jDWwYqgvytViXumJhW+CifWF7p2VmegjZmALTzTSHwdO6XZOd3JHDFzit77rdWTCLBGi
	im9z1QYTmMugRSgheozAvWm5ucpNV7K+ASMB77I7MBKS4MQ05X/C0mH+R22unhsEbTS/
	JiRKZ8LL5dWBqQhVtSKfspVR/KjbUs8LaNQ2bv0dgTY38Z6l7Ze/Fd6eQ6sEdiNx3fzv
	GA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2g57b4g9sh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:09:10 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA98Kc021513
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:09:09 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA9802031693;
	Thu, 15 Feb 2018 10:09:08 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:09:08 -0800
Date: Thu, 15 Feb 2018 11:09:04 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 05/10] arm64: align linux kernel header struct naming
	with i386
Message-ID: <20180215100904.GL19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-6-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-6-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=859
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150125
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
X-List-Received-Date: Thu, 15 Feb 2018 10:09:17 -0000

On Thu, Feb 01, 2018 at 06:18:53PM +0000, Leif Lindholm wrote:
> Rename struct grub_arm64_linux_kernel_header -> linux_arm64_kernel_header.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

