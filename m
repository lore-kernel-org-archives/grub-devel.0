Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKMzn-000740-Mb
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2018 07:31:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34262)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gKMzj-0006tt-MS
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:31:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gKMq6-0002WP-0d
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:21:46 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:52488)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gKMpx-0002Lj-PD
	for grub-devel@gnu.org; Wed, 07 Nov 2018 07:21:36 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wA7CIqG0001905; Wed, 7 Nov 2018 12:21:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=AmAyYnoR11LuFxigpHCzX6gpEmnVd7iEoOYXpLN9ykE=;
	b=r7UBj3xsKu2nDqGzD7Yi3W+akldT+HmqarIIeBM5PKR1smFH1taEh1rmDqtFW3KPfCxi
	BBKixEN1aS19Nf+eXGhHe8LhInKaVEqdtCezCNjVADmCQTTAMOIpmzq6vrN/JzzIlQlz
	RRPyjI9z11MPC6OcdbhTdFo8Q0SODbTRx5STvUKc3J/+hx9qPbtuqxKRIF+r5n776kbp
	UIO6f/1zPO0voUfrhOpWT1fHK6YysxKukgpi5d1ofU+g/HoHkDXNM7eUgTJL6ZfWJ/tU
	8/B4U9u2b/vLKEVMeZblHeroem+t356s38QHy7/A+rSOd/yGLUrbKHyeGNs2eyGA4lNA
	lQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2nh3mpu4bu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 07 Nov 2018 12:21:23 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wA7CLMg1017539
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 7 Nov 2018 12:21:23 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wA7CLMNe011603;
	Wed, 7 Nov 2018 12:21:22 GMT
Received: from olila.i.net-space.pl (/10.175.206.179)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Nov 2018 04:21:21 -0800
Date: Wed, 7 Nov 2018 13:21:15 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v4 05/19] xen: add some dummy headers for PVH mode
Message-ID: <20181107122115.GG4358@olila.i.net-space.pl>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-6-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181102123738.16395-6-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9069
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1811070113
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Wed, 07 Nov 2018 12:31:42 -0000

On Fri, Nov 02, 2018 at 01:37:24PM +0100, Juergen Gross wrote:
> With Xen PVH mode adding a new machine type the machine related headers
> need to be present for the build to succeed. Most of the headers just
> need to include the related common i386 headers. Add those to the tree.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
> V3: updated commit message (Daniel Kiper)
>     xenpvh->xen_pvh (Daniel Kiper)
> ---
>  include/grub/i386/xen_pvh/boot.h    | 1 +
>  include/grub/i386/xen_pvh/console.h | 1 +
>  include/grub/i386/xen_pvh/int.h     | 1 +
>  include/grub/i386/xen_pvh/memory.h  | 1 +
>  include/grub/i386/xen_pvh/time.h    | 1 +
>  5 files changed, 5 insertions(+)
>  create mode 100644 include/grub/i386/xen_pvh/boot.h
>  create mode 100644 include/grub/i386/xen_pvh/console.h
>  create mode 100644 include/grub/i386/xen_pvh/int.h
>  create mode 100644 include/grub/i386/xen_pvh/memory.h
>  create mode 100644 include/grub/i386/xen_pvh/time.h
>
> diff --git a/include/grub/i386/xen_pvh/boot.h b/include/grub/i386/xen_pvh/boot.h
> new file mode 100644
> index 000000000..6cd23aa83
> --- /dev/null
> +++ b/include/grub/i386/xen_pvh/boot.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/boot.h>
> diff --git a/include/grub/i386/xen_pvh/console.h b/include/grub/i386/xen_pvh/console.h
> new file mode 100644
> index 000000000..305a46d8e
> --- /dev/null
> +++ b/include/grub/i386/xen_pvh/console.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/console.h>
> diff --git a/include/grub/i386/xen_pvh/int.h b/include/grub/i386/xen_pvh/int.h
> new file mode 100644
> index 000000000..0f1f9ee62
> --- /dev/null
> +++ b/include/grub/i386/xen_pvh/int.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/int_types.h>

I think that this begs for explanation in the commit message
why not grub/i386/pc/int.h.

> diff --git a/include/grub/i386/xen_pvh/memory.h b/include/grub/i386/xen_pvh/memory.h
> new file mode 100644
> index 000000000..8dd6f7c8c
> --- /dev/null
> +++ b/include/grub/i386/xen_pvh/memory.h
> @@ -0,0 +1 @@
> +#include <grub/i386/coreboot/memory.h>

Hmmm... Why not include/grub/i386/pc/memory.h?

> diff --git a/include/grub/i386/xen_pvh/time.h b/include/grub/i386/xen_pvh/time.h
> new file mode 100644
> index 000000000..2298ee8f4
> --- /dev/null
> +++ b/include/grub/i386/xen_pvh/time.h
> @@ -0,0 +1 @@
> +#include <grub/i386/pc/time.h>

Daniel

