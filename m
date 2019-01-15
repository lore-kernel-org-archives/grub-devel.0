Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjNMf-000308-Ez
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 06:58:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37983)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNMc-0002zb-Ik
	for grub-devel@gnu.org; Tue, 15 Jan 2019 06:58:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNMb-0006vg-RM
	for grub-devel@gnu.org; Tue, 15 Jan 2019 06:58:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35702)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjNMb-0006oM-Er
	for grub-devel@gnu.org; Tue, 15 Jan 2019 06:58:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37318 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271386AbfAOL61 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Jan 2019 12:58:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 15 Jan 2019 12:58:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@google.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: TPM/Verifiers testing bug?
Message-ID: <20190115115823.f7mkj4bj6kp7furz@tomti.i.net-space.pl>
References: <20190109141616.GC4954@akamai.com>
	<20190114111305.nzguqe5yyu4ujnb7@tomti.i.net-space.pl>
	<20190114140944.GE30574@akamai.com>
	<CACdnJusQW9YCjaw=abp_P1wxqLYT8c53+7_MPLYCOBZ7B3vxbg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACdnJusQW9YCjaw=abp_P1wxqLYT8c53+7_MPLYCOBZ7B3vxbg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 15 Jan 2019 11:58:39 -0000

On Mon, Jan 14, 2019 at 11:42:21AM -0800, Matthew Garrett wrote:
> On Mon, Jan 14, 2019 at 6:09 AM 'Max Tottenham' via mjg59
> <mjg59@google.com> wrote:
>
> > I went ahead and did some debugging. Below is a patch that seems to fix
> > my problem. Although those calls to grub_efi_open_protocol() in the tpm
> > module should probably check their return value and do something sane if
> > 0x0 is returned.
>
> LGTM.

May I treat this as Reviewed-by: Matthew Garrett <mjg59@google.com>?

Daniel

