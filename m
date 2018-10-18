Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDA59-0004GN-4K
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 11:19:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54835)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDA56-0004Ew-C7
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:19:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDA52-0004Dv-CY
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:19:24 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:36704)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDA51-0004Cp-Bw
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:19:20 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IFEOpS152786; Thu, 18 Oct 2018 15:19:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=zGSzqR8enTQgnBf1Dx0j8eZs5wRS66SclJLDXYHjw0g=;
	b=aX0KTpDh6roVANUXAqW/wgwftOLmZIBz9/lvbTlJ4MB6R1S5HRKBCbY4Jm0RFIBoPtS9
	TuPMC1TF0fFInxzH9ssHEEwKZWlzjXDkQ6G63ASLSnYatGdLpPRkY3RMrUQZtJSEjjga
	W9WyTfMVuVZ0yEZhWFC07dm4QZXCuYPhfsx8xKc1Tpxy3iV7r4ZXkRxAyvCjCiSox+8z
	tr3vo9vCObhpep41YsrtSigaSgiMafUJjGHT96aZR4AV6eN0B7RnrrJrlqTp29JIwheb
	gNBpSV0mpZIBYs88Zd0F23DiT+B1dTb9nBjr9g/bAcoC31GbqC6TASI643pbYuXsQc9R
	zQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2n384ufdcr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 15:19:16 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9IFJFA6024415
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 15:19:15 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IFJFAr007703;
	Thu, 18 Oct 2018 15:19:15 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 08:19:14 -0700
Date: Thu, 18 Oct 2018 17:19:10 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 05/18] xen: add some dummy headers for PVH mode
Message-ID: <20181018151910.GE5225@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-6-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-6-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 18 Oct 2018 15:19:25 -0000

On Tue, Oct 09, 2018 at 01:03:04PM +0200, Juergen Gross wrote:
> Xen PVH mode needs some headers including the common i386 headers.
> Add those to the tree.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  include/grub/i386/xenpvh/boot.h    | 1 +
>  include/grub/i386/xenpvh/console.h | 1 +
>  include/grub/i386/xenpvh/int.h     | 1 +
>  include/grub/i386/xenpvh/memory.h  | 1 +
>  include/grub/i386/xenpvh/time.h    | 1 +
>  5 files changed, 5 insertions(+)
>  create mode 100644 include/grub/i386/xenpvh/boot.h
>  create mode 100644 include/grub/i386/xenpvh/console.h
>  create mode 100644 include/grub/i386/xenpvh/int.h
>  create mode 100644 include/grub/i386/xenpvh/memory.h
>  create mode 100644 include/grub/i386/xenpvh/time.h
>
> diff --git a/include/grub/i386/xenpvh/boot.h b/include/grub/i386/xenpvh/boot.h
> new file mode 100644
> index 000000000..6cd23aa83
> --- /dev/null
> +++ b/include/grub/i386/xenpvh/boot.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/boot.h>
> diff --git a/include/grub/i386/xenpvh/console.h b/include/grub/i386/xenpvh/console.h
> new file mode 100644
> index 000000000..305a46d8e
> --- /dev/null
> +++ b/include/grub/i386/xenpvh/console.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/console.h>
> diff --git a/include/grub/i386/xenpvh/int.h b/include/grub/i386/xenpvh/int.h
> new file mode 100644
> index 000000000..6f9d14a81
> --- /dev/null
> +++ b/include/grub/i386/xenpvh/int.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/int.h>
> diff --git a/include/grub/i386/xenpvh/memory.h b/include/grub/i386/xenpvh/memory.h
> new file mode 100644
> index 000000000..8dd6f7c8c
> --- /dev/null
> +++ b/include/grub/i386/xenpvh/memory.h
> @@ -0,0 +1 @@
> +#include <grub/i386/coreboot/memory.h>
> diff --git a/include/grub/i386/xenpvh/time.h b/include/grub/i386/xenpvh/time.h
> new file mode 100644
> index 000000000..2298ee8f4
> --- /dev/null
> +++ b/include/grub/i386/xenpvh/time.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/time.h>

I do not understand why we need these files. And commit message just states
just that we need them. However, it says nothing why... So, why? Who will
use them?

Daniel

