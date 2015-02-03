Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIh3j-00061j-5N
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 12:14:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44879)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YIh3f-00060n-AW
	for grub-devel@gnu.org; Tue, 03 Feb 2015 12:14:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YIh3a-0000mJ-AL
	for grub-devel@gnu.org; Tue, 03 Feb 2015 12:14:39 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:21668)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YIh3a-0000m5-4S
	for grub-devel@gnu.org; Tue, 03 Feb 2015 12:14:34 -0500
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t13HEQQW015265
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 3 Feb 2015 17:14:27 GMT
Received: from userz7021.oracle.com (userz7021.oracle.com [156.151.31.85])
	by ucsinet22.oracle.com (8.14.5+Sun/8.14.5) with ESMTP id
	t13HEP0u019214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Tue, 3 Feb 2015 17:14:25 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by userz7021.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	t13HEOaD004939; Tue, 3 Feb 2015 17:14:24 GMT
Received: from olila.local.net-space.pl (/10.175.224.2)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 03 Feb 2015 09:14:23 -0800
Date: Tue, 3 Feb 2015 18:14:14 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Jan Beulich <JBeulich@suse.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
Message-ID: <20150203171414.GK29167@olila.local.net-space.pl>
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<54CF5161020000780005BC77@mail.emea.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54CF5161020000780005BC77@mail.emea.novell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Tue, 03 Feb 2015 17:14:40 -0000

On Mon, Feb 02, 2015 at 09:28:49AM +0000, Jan Beulich wrote:
> >>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
> >   - xen.efi build will not so strongly depend
> >     on a given GCC and binutils version.
>
> While I can see the possibility of making the binutils version
> dependency go away (by manually creating the PE header), I can't
> see how you'd overcome the gcc one: The MS calling convention
> support is still going to be needed (not having looked at the patches

Right, I forgot about that one.

> themselves yet, I can't see myself accepting the introduction of
> stubs to convert between calling conventions).

I am not going to do that thing.

Daniel

