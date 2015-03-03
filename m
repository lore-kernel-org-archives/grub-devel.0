Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSiVs-00023Q-CS
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2015 03:49:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33289)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSiVq-000215-Ho
	for grub-devel@gnu.org; Tue, 03 Mar 2015 03:49:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSiVn-0008MY-CY
	for grub-devel@gnu.org; Tue, 03 Mar 2015 03:49:10 -0500
Received: from mail.emea.novell.com ([130.57.118.101]:51128)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSiVn-0008M1-3s
	for grub-devel@gnu.org; Tue, 03 Mar 2015 03:49:07 -0500
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Tue, 03 Mar 2015 08:49:05 +0000
Message-Id: <54F58390020000780006580E@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Tue, 03 Mar 2015 08:49:04 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Roy Franz" <roy.franz@linaro.org>
Subject: Re: [PATCH 05/18] efi: split efi_enabled to efi_platform and
	efi_loader
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-6-git-send-email-daniel.kiper@oracle.com>
	<alpine.DEB.2.02.1503021719020.23507@kaball.uk.xensource.com>
	<CAFECyb-MS0nhs8mjKhM4Uyy99JpvG5bLGgk3FANEryBijZ+dyw@mail.gmail.com>
	<CAFECyb8sh6AV_9T4i9o+kHsdPZhPALUX9uUNPqnparqcN0X9-A@mail.gmail.com>
In-Reply-To: <CAFECyb8sh6AV_9T4i9o+kHsdPZhPALUX9uUNPqnparqcN0X9-A@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 130.57.118.101
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, keir <keir@xen.org>,
	Ian Campbell <ian.campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>, ning.sun@intel.com,
	david.vrabel@citrix.com, Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel <xen-devel@lists.xenproject.org>,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, Fu Wei <fu.wei@linaro.org>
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
X-List-Received-Date: Tue, 03 Mar 2015 08:49:11 -0000

>>> On 03.03.15 at 00:40, <roy.franz@linaro.org> wrote:
> Reviewing the #ifndef CONFIG_ARM in EFI code, and the efi_enabled
> usage elsewhere,
> the remaining EFI tasks on ARM look like:
> * Support for SetVirtualAddressMap
> * Runtime service support - looks like just time function used by x86
> in get_cmos_time()

* Provide runtime service access for Dom0

Jan

> Not strictly EFI, but related:
> * Lookup of ACPI tables
> * Lookup of SMBIOS tables
>=20
> Roy




