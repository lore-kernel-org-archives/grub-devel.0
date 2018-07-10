Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fcrd6-0007dc-5Y
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2018 08:20:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58026)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fcrd3-0007bY-F7
	for grub-devel@gnu.org; Tue, 10 Jul 2018 08:20:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fcrcz-0003l7-C5
	for grub-devel@gnu.org; Tue, 10 Jul 2018 08:20:25 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:33700)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fcrcz-0003if-2G
	for grub-devel@gnu.org; Tue, 10 Jul 2018 08:20:21 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6ACIvrX009040; Tue, 10 Jul 2018 12:20:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=WZ9faxgPmvp1CFwZU7KtV+k19H53srH/EcZx2SfhGiE=;
	b=TppJXIeAxD69kluE++geC0LG5aP7McU8L7kQkLNy3upcOHPbb4j4lGQ78w5Npk1j51Ki
	vBrb0YxyTY/oKlDO9TdP9s7f7wADK0dkDZUQxnZit1UdkvR1DtlhXyxqh+wH5kRVoQEt
	r2tvNcdoIivYbUy0KdxE5rCl9IKNtKIVl1e8atsmCAHN5/bItfUWxYSyajrt0gKJYrXv
	gb0J6Jzmoyk1dP5/+DJU5Ds0166Y+0XIyfQjaAmejqYG1yORa/2SA/5SFrKDHFLXohCm
	wLwghhKDZf3+/9SVg1/O9vbaOXTB+IYZ0tToMFLmO6YF++/2MVbbqoFzy+PSg7p9bU/c
	rw== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2k2p7dsne3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 10 Jul 2018 12:20:17 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w6ACKGhb008559
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 10 Jul 2018 12:20:16 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w6ACKGJu009909;
	Tue, 10 Jul 2018 12:20:16 GMT
Received: from olila.local.net-space.pl (/10.175.213.225)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 10 Jul 2018 05:20:15 -0700
Date: Tue, 10 Jul 2018 14:20:10 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 0/6] efi: arm linux loader unification and correctness
Message-ID: <20180710122010.GA26572@olila.local.net-space.pl>
References: <20180709173305.17588-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180709173305.17588-1-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8949
	signatures=668705
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=710
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807100135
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
X-List-Received-Date: Tue, 10 Jul 2018 12:20:26 -0000

On Mon, Jul 09, 2018 at 06:32:59PM +0100, Leif Lindholm wrote:
> The existing linux loader for 32-bit ARM is really only a piggy-back
> on the U-Boot loader, and for UEFI it's entirely possible to reuse
> the same loader across multiple architectures.
>
> This set will stop the ability to boot non-efistub kernels on arm-efi,
> but that has really only ever worked by luck.
>
> Also, both arm and arm64 have certain requirements with regards to
> placement of the initrd, which weren't honored by the existing loader -
> leading to theoretical issues on arm and some very observable ones on
> arm64 systems with large amounts of RAM or large holes in the memory
> map. So ensure the unified loader respects these requirements.

Entire patchset LGTM. If there are no objections I will apply
it in a week or so.

Daniel

