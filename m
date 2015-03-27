Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbT6R-0004D8-9O
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 08:11:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbT6L-0003yM-8M
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:11:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbT6G-0003iK-GG
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:11:01 -0400
Received: from mail.emea.novell.com ([130.57.118.101]:46092)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbT6G-0003hU-Ak
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:10:56 -0400
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Fri, 27 Mar 2015 12:10:55 +0000
Message-Id: <551556E0020000780006E7F4@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 27 Mar 2015 12:10:56 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH 16/18] efi: create efi_exit_boot()
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-17-git-send-email-daniel.kiper@oracle.com>
	<54F4A1CB0200007800065453@mail.emea.novell.com>
	<20150327120027.GH8294@olila.local.net-space.pl>
In-Reply-To: <20150327120027.GH8294@olila.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 130.57.118.101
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
X-List-Received-Date: Fri, 27 Mar 2015 12:11:06 -0000

>>> On 27.03.15 at 13:00, <daniel.kiper@oracle.com> wrote:
> Additionally, efi_start()
> is architecture independent and efi_multiboot2() is x86 only and it =
should
> live in x86 files.

Is that really the case? Looking at the grub2 sources I see support
for other than x86...

Jan


