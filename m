Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZUaHb-0000yA-Qy
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2015 08:58:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56479)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZUaHZ-0000xl-OA
	for grub-devel@gnu.org; Wed, 26 Aug 2015 08:58:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZUaHU-0005F5-FV
	for grub-devel@gnu.org; Wed, 26 Aug 2015 08:58:25 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:17204)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZUaHU-0005Ez-9h
	for grub-devel@gnu.org; Wed, 26 Aug 2015 08:58:20 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t7QCwDcx012894
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 26 Aug 2015 12:58:13 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t7QCwCth018451
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Wed, 26 Aug 2015 12:58:13 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id t7QCwCZF007932;
	Wed, 26 Aug 2015 12:58:12 GMT
Received: from olila.local.net-space.pl (/10.175.168.7)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 26 Aug 2015 05:58:12 -0700
Date: Wed, 26 Aug 2015 14:58:05 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Jan Beulich <JBeulich@suse.com>
Subject: Re: [PATCH v2 10/23] efi: build xen.gz with EFI code
Message-ID: <20150826125805.GC10861@olila.local.net-space.pl>
References: <1437402558-7313-11-git-send-email-daniel.kiper@oracle.com>
	<55D610DB020000780009C3F6@prv-mh.provo.novell.com>
	<20150822135919.GY7143@olila.local.net-space.pl>
	<55DB1D99020000780009CAAC@prv-mh.provo.novell.com>
	<20150824205445.GG7143@olila.local.net-space.pl>
	<55DC7705020000780009CE76@prv-mh.provo.novell.com>
	<20150825163141.GJ7143@olila.local.net-space.pl>
	<55DD7CDE020000780009D086@prv-mh.provo.novell.com>
	<20150826123356.GB10861@olila.local.net-space.pl>
	<55DDCFD6020000780009D226@prv-mh.provo.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <55DDCFD6020000780009D226@prv-mh.provo.novell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, wei.liu2@citrix.com,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	keir@xen.org, richard.l.maliszewski@intel.com,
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
X-List-Received-Date: Wed, 26 Aug 2015 12:58:26 -0000

On Wed, Aug 26, 2015 at 06:40:22AM -0600, Jan Beulich wrote:
> >>> On 26.08.15 at 14:33, <daniel.kiper@oracle.com> wrote:
> > Do you suggest that I should put this functionality (PE with multiboot
> > headers) on top of this patch series? Well, it is possible but this
> > series is big and I would like to avoid to make it bigger. I prefer to
> > get current patches into Xen tree and then work on new features (it
> > should not take so long because as I can see we almost agreed most
> > of stuff in that case). Or if at least half patches of current series
> > will be accepted (as I can see there is a chance to do that with v3)
> > then I can work on this functionality and put it on top of second not
> > applied part. Does it make sense?
>
> Yes. I'm not objecting to deferring that part. All I want is you to make

Great!

> sure not to submit any changes potentially conflicting with the end

OK.

> goal of having a single binary (which as I understand it can only be a
> PE one).

This is the end goal but I think that we should have transitional phase
when both formats (ELF and PE) are avaibale for users. Just in case.

Daniel

