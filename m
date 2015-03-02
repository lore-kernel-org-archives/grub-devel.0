Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSSzJ-0006Kg-Cd
	for mharc-grub-devel@gnu.org; Mon, 02 Mar 2015 11:14:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35593)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSSzG-0006D3-G8
	for grub-devel@gnu.org; Mon, 02 Mar 2015 11:14:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSSzC-0006MM-HY
	for grub-devel@gnu.org; Mon, 02 Mar 2015 11:14:30 -0500
Received: from mail.emea.novell.com ([130.57.118.101]:41280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YSSzC-0006MC-CZ
	for grub-devel@gnu.org; Mon, 02 Mar 2015 11:14:26 -0500
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Mon, 02 Mar 2015 16:14:25 +0000
Message-Id: <54F49A6E02000078000653CF@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Mon, 02 Mar 2015 16:14:22 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH 08/18] efi: build xen.gz with EFI code
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-9-git-send-email-daniel.kiper@oracle.com>
In-Reply-To: <1422640462-28103-9-git-send-email-daniel.kiper@oracle.com>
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
X-List-Received-Date: Mon, 02 Mar 2015 16:14:31 -0000

>>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
> --- a/xen/arch/x86/efi/Makefile
> +++ b/xen/arch/x86/efi/Makefile
> @@ -1,14 +1,14 @@
>  CFLAGS +=3D -fshort-wchar
> =20
> -obj-y +=3D stub.o
> +obj-y +=3D boot.o
> +obj-y +=3D compat.o
> +obj-y +=3D runtime.o

So how is this going to work with a compiler not new enough to
support the MS ABI (via function attribute)?

Jan


