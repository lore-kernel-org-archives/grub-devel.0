Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmlp0-0000c1-5v
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56759)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dmlov-0000ZV-8e
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dmloq-0007jz-B5
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:05 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:23488)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1dmloq-0007ja-1L
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:00 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v7TJ4vB7003816
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 29 Aug 2017 19:04:58 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v7TJ4vS4027833
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 29 Aug 2017 19:04:57 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v7TJ4uhg000775;
	Tue, 29 Aug 2017 19:04:56 GMT
Received: from olila.local.net-space.pl (/10.175.188.240)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 29 Aug 2017 12:04:56 -0700
Date: Tue, 29 Aug 2017 21:04:52 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: xen-devel@lists.xenproject.org, grub-devel@gnu.org
Subject: Re: [PATCH 2/2] Use grub-file to figure out whether multiboot2
	should be used for Xen.gz
Message-ID: <20170829190452.GD4452@olila.local.net-space.pl>
References: <1503945615-1720-1-git-send-email-konrad.wilk@oracle.com>
	<1503945615-1720-3-git-send-email-konrad.wilk@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1503945615-1720-3-git-send-email-konrad.wilk@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 29 Aug 2017 19:05:09 -0000

On Mon, Aug 28, 2017 at 02:40:15PM -0400, Konrad Rzeszutek Wilk wrote:
> The multiboot2 is much more preferable than multiboot. Especiall
> if booting under EFI where multiboot does not have the functionality
> to pass ImageHandler.
>
> Signed-off-by: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> ---
> v2: Rebase on top of  d33045ce7ffcb7c1e4a60c14d5ca64b36e3c5abe
> ---
>  util/grub.d/20_linux_xen.in | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index 083bcef..29e015b 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -212,6 +212,10 @@ while [ "x${xen_list}" != "x" ] ; do
>      else
>  	xen_loader="multiboot"
>  	module_loader="module"

Could you put these two lines into else below?

> +	if ($grub_file --is-x86-multiboot2 $current_xen); then
> +		xen_loader="multiboot2"
> +		module_loader="module2"

Too much tabs. It should be one tab and four spaces.

Daniel

