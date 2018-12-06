Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUvWX-0006Fw-11
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2018 10:25:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47408)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUvWV-0006Et-5Z
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:25:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUvWS-0004gx-1U
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:25:07 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:53302)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gUvWR-0004g1-N8
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:25:03 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB6FO6NQ082668; Thu, 6 Dec 2018 15:24:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=yP8mWOHg1XLyy6H/rAZAI7j54U22CIllFv86/smk+gY=;
	b=MZRce1lS3QQsSBkc4UEEDLSXGFVunHshIgzWNAMmUsUod+hE0k+sYLv3riY+muU/ecgQ
	5aZBw8EkKnuwLiLPQP8WLXR4z3mu+x+S9NZ6ELrKrhEqkmpYXH1oiiTrJdkjwkPiYCl1
	z7pkTr8aQg/GdW35pIFuR42D0dPKqt4Jy9MzjJXNoIxhKC8pHmkEWwOLhms+/WM/pTmn
	gdCPcaXIguxfodsZf7A2QR4mkSsn3FfWP6uCrrtB9JMN5JKYeDY2IWrzjZQfS3fpCtO1
	hj+LPVv4HOqmOUfYgwPvUDheMsLXotCuXDWcuEAYUpGDBsfMtRwvWS8H2xH8mD2sG6Jb
	6Q== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2p3hqu8w08-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 06 Dec 2018 15:24:56 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wB6FOtMU006740
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 6 Dec 2018 15:24:56 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wB6FOtmg014889;
	Thu, 6 Dec 2018 15:24:55 GMT
Received: from tomti.i.net-space.pl (/10.175.168.4)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 06 Dec 2018 07:24:54 -0800
Date: Thu, 6 Dec 2018 16:24:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v6 09/20] xen: add basic hooks for PVH in current code
Message-ID: <20181206152450.n3y7mhnv4qeifxdy@tomti.i.net-space.pl>
References: <20181128135530.32545-1-jgross@suse.com>
	<20181128135530.32545-10-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181128135530.32545-10-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9098
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812060131
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2130.oracle.com id
	wB6FO6NQ082668
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 06 Dec 2018 15:25:08 -0000

On Wed, Nov 28, 2018 at 02:55:19PM +0100, Juergen Gross wrote:
> Add the hooks to current code needed for Xen PVH. They will be filled
> with code later when the related functionality is being added.
>
> loader/i386/linux.c needs to include machine/kernel.h now as it needs
> to get GRUB_KERNEL_USE_RSDP_ADDR from there.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> V3: xenpvh->xen_pvh (Daniel Kiper)
>     adjust copyright date (Roger Pau Monn=E9)
> V5: update commit message (Daniel Kiper)
>     move including xen/hvm/start_info.h to the sources really needing
>       it (Daniel Kiper)
> ---

[...]

> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linu=
x.c
> index 375ee80dc..b6015913b 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -35,6 +35,7 @@
>  #include <grub/i18n.h>
>  #include <grub/lib/cmdline.h>
>  #include <grub/linux.h>
> +#include <grub/machine/kernel.h>

This include breaks i386 ieee1275 builds. Could you fix that and repost?

Daniel

