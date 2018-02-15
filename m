Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emH0M-0005xj-TX
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:43:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emH0H-0005wR-OJ
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:43:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emH0E-0003lL-KL
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:43:01 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:35314)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emH0E-0003l7-D0
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:42:58 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FAfobI185896; Thu, 15 Feb 2018 10:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=vzEO6zaClyfC9l9iPfbcyY1tte2rewHHTt9jLtz7YWU=;
	b=vdNba7x+9oBR1SzG/VGC113pKTojmyVJidBp6sMnQAkNqFflWnvv0yO91AGj7yMjg2om
	3sJjqx/Mbb4Oh8WM3wGX6sfVZ/CFQXYCqqlygP6xiE7P29dISB3vE+K8Jgu3Kx2rMbOo
	MU5C/XAaUoojlEJxSw/ysyXVvI9zRSFw81WI8c02YprNTx+iMGNJqwof1OETh/uTOqid
	zaZ9EQwubqfUxF96tf6fCpElshgsni/kENk7+EOEwwvBTN6kqIPVGLN5t+F9GPqIfCO9
	qRKR6unxeqVcTeMKiMlkZQSHq4QP0nRO3fEkQSUCXuJo41t8p3CtWCvFR8GckDVTyZQk
	gg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2130.oracle.com with ESMTP id 2g58h0r2pw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:42:57 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FAgum5026878
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:42:56 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FAguRa021940;
	Thu, 15 Feb 2018 10:42:56 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:42:56 -0800
Date: Thu, 15 Feb 2018 11:42:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 03/10] make GRUB_LINUX_MAGIC_SIGNATURE
	architecture-specific
Message-ID: <20180215104252.GS19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-4-leif.lindholm@linaro.org>
	<20180215100516.GJ19041@olila.local.net-space.pl>
	<20180215103938.cvxp4qxcjzjr4r3q@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180215103938.cvxp4qxcjzjr4r3q@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=844
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150133
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 15 Feb 2018 10:43:05 -0000

On Thu, Feb 15, 2018 at 10:39:38AM +0000, Leif Lindholm wrote:
> On Thu, Feb 15, 2018 at 11:05:16AM +0100, Daniel Kiper wrote:
> > On Thu, Feb 01, 2018 at 06:18:51PM +0000, Leif Lindholm wrote:
> > > Rename GRUB_LINUX_MAGIC_SIGNATURE GRUB_LINUX_I386_MAGIC_SIGNATURE,
> >
> > Missing "to" between GRUB_LINUX_MAGIC_SIGNATURE and
> > GRUB_LINUX_I386_MAGIC_SIGNATURE.
>
> Both forms are valid (it wasn't a typo).

OK, thanks.

> > I will fix it during commit.
>
> But I don't mind if you change it :)

I will leave it then.

Daniel

