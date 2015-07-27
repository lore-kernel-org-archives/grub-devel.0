Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZJoM9-0008JT-0M
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2015 15:46:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZJoM2-0008Gq-L0
	for grub-devel@gnu.org; Mon, 27 Jul 2015 15:46:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZJoLy-000716-L6
	for grub-devel@gnu.org; Mon, 27 Jul 2015 15:46:30 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:45853)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZJoLy-00070y-EP
	for grub-devel@gnu.org; Mon, 27 Jul 2015 15:46:26 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t6RJkGgu016384
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 27 Jul 2015 19:46:17 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id t6RJkF9U024515
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Mon, 27 Jul 2015 19:46:16 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t6RJkF3f022213;
	Mon, 27 Jul 2015 19:46:15 GMT
Received: from olila.local.net-space.pl (/10.175.162.152)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 27 Jul 2015 12:46:15 -0700
Date: Mon, 27 Jul 2015 21:46:08 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Subject: Re: [PATCH v2 01/23] x86/boot: remove unneeded instruction
Message-ID: <20150727194608.GB3492@olila.local.net-space.pl>
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-2-git-send-email-daniel.kiper@oracle.com>
	<20150724162257.GB2220@l.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150724162257.GB2220@l.oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, grub-devel@gnu.org, wei.liu2@citrix.com, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, jbeulich@suse.com,
	phcoder@gmail.com, xen-devel@lists.xenproject.org,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Jul 2015 19:46:34 -0000

On Fri, Jul 24, 2015 at 12:22:57PM -0400, Konrad Rzeszutek Wilk wrote:
> On Mon, Jul 20, 2015 at 04:28:56PM +0200, Daniel Kiper wrote:
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Don't you use it in:
>
>     /* Switch to low-memory stack.  */
> 193         mov     sym_phys(trampoline_phys),%edi
> 194         lea     0x10000(%edi),%esp
> 195         lea     trampoline_boot_cpu_entry-trampoline_start(%edi),%eax
> ?

Yep, but...

> > ---
> >  xen/arch/x86/boot/head.S |    1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/xen/arch/x86/boot/head.S b/xen/arch/x86/boot/head.S
> > index cfd59dc..f63b349 100644
> > --- a/xen/arch/x86/boot/head.S
> > +++ b/xen/arch/x86/boot/head.S
> > @@ -169,7 +169,6 @@ __start:
> >          /* Apply relocations to bootstrap trampoline. */
> >          mov     sym_phys(trampoline_phys),%edx

...relevant value is stored in sym_phys(trampoline_phys) earlier then it is
read into %edx here and...

> >          mov     $sym_phys(__trampoline_rel_start),%edi
> > -        mov     %edx,sym_phys(trampoline_phys)

...it is put back to sym_phys(trampoline_phys) without any change here :-))).
So, I suppose this is remnant from something which was removed once but
somebody forgot to remove this instruction too... This patch fixes it.

Daniel

