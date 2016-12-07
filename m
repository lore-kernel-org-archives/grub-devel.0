Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cEdIR-0000CV-CG
	for mharc-grub-devel@gnu.org; Wed, 07 Dec 2016 09:34:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56843)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cEdIO-0000Aa-NY
	for grub-devel@gnu.org; Wed, 07 Dec 2016 09:34:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cEdIL-0005YG-Kz
	for grub-devel@gnu.org; Wed, 07 Dec 2016 09:34:08 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:40411)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1cEdIL-0005Xq-Ar
	for grub-devel@gnu.org; Wed, 07 Dec 2016 09:34:05 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uB7EY0TZ027811
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 7 Dec 2016 14:34:00 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id uB7EY0rf004768
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 7 Dec 2016 14:34:00 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id uB7EXx3E013256;
	Wed, 7 Dec 2016 14:33:59 GMT
Received: from x230.dumpdata.com (/172.56.23.100)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Dec 2016 06:33:58 -0800
Date: Wed, 7 Dec 2016 09:33:55 -0500
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org,
	andrew.cooper3@citrix.com, arvidjaar@gmail.com,
	eric.snowberg@oracle.com, jgross@suse.com, phcoder@gmail.com,
	seth.goldberg@oracle.com, tsoome@me.com
Subject: Re: [MULTIBOOT2 DOC PATCH v3 07/13] multiboot2: Add description of
	support for EFI boot services
Message-ID: <20161207143354.GD22961@x230.dumpdata.com>
References: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
	<1481064781-16949-8-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1481064781-16949-8-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.7.1 (2016-10-04)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Wed, 07 Dec 2016 14:34:09 -0000

.snip..
> --- a/doc/multiboot.texi
> +++ b/doc/multiboot.texi
> @@ -528,6 +528,66 @@ The physical address to which the boot loader should jump in order to
>  start running the operating system.
>  @end table
>  
> +@subsection EFI i386 entry address tag of Multiboot2 header
> +
> +@example
> +@group
> +        +-------------------+
> +u16     | type = 8          |
> +u16     | flags             |


Would it make sense to describe what 'flags' should contain? Or at least
if there is nothing yet there mention that the value is ignored and
should be zero?

