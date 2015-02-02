Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIDJW-00074R-I2
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2015 04:29:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YIDJT-00071i-IB
	for grub-devel@gnu.org; Mon, 02 Feb 2015 04:29:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YIDJP-0000qZ-J1
	for grub-devel@gnu.org; Mon, 02 Feb 2015 04:28:59 -0500
Received: from mail.emea.novell.com ([130.57.118.101]:44778)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YIDJP-0000pm-BF
	for grub-devel@gnu.org; Mon, 02 Feb 2015 04:28:55 -0500
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Mon, 02 Feb 2015 09:28:53 +0000
Message-Id: <54CF5161020000780005BC77@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Mon, 02 Feb 2015 09:28:49 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
In-Reply-To: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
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
X-List-Received-Date: Mon, 02 Feb 2015 09:29:00 -0000

>>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
>   - xen.efi build will not so strongly depend
>     on a given GCC and binutils version.

While I can see the possibility of making the binutils version
dependency go away (by manually creating the PE header), I can't
see how you'd overcome the gcc one: The MS calling convention
support is still going to be needed (not having looked at the patches
themselves yet, I can't see myself accepting the introduction of
stubs to convert between calling conventions).

Jan


