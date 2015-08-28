Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZVKS4-0004dp-Mk
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2015 10:16:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59593)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZVKRy-0004Qp-5u
	for grub-devel@gnu.org; Fri, 28 Aug 2015 10:16:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZVKRt-00070d-87
	for grub-devel@gnu.org; Fri, 28 Aug 2015 10:16:13 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:50120)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZVKRt-0006ze-2J
	for grub-devel@gnu.org; Fri, 28 Aug 2015 10:16:09 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Fri, 28 Aug 2015 08:16:07 -0600
Message-Id: <55E08945020000780009DD90@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 28 Aug 2015 08:16:05 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>
Subject: Re: [Xen-devel] [PATCH v2 22/23] x86: make Xen early boot code
	relocatable
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-23-git-send-email-daniel.kiper@oracle.com>
	<55DF28E6020000780009D6E4@prv-mh.provo.novell.com>
	<20150827151054.GI10944@olila.local.net-space.pl>
	<55DF48FB020000780009D83F@prv-mh.provo.novell.com>
	<CAKcyEGpdnJUXA=uW4cNdcLn9xS7fUDowzzCbhn6c1yTh4WkPGg@mail.gmail.com>
	<55E03676020000780009DAFB@prv-mh.provo.novell.com>
	<20150828134214.GC2412@l.oracle.com>
In-Reply-To: <20150828134214.GC2412@l.oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
Cc: Juergen Gross <JGross@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	wei.liu2@citrix.com, Ian Campbell <ian.campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	andrew.cooper3@citrix.com,
	Daniel Kiper <daniel.kiper@oracle.com>, ning.sun@intel.com,
	Roy Franz <roy.franz@linaro.org>, Ben Hildred <42656e@gmail.com>,
	david.vrabel@citrix.com, Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	keir@xen.org, richard.l.maliszewski@intel.com,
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
X-List-Received-Date: Fri, 28 Aug 2015 14:16:20 -0000

>>> On 28.08.15 at 15:42, <konrad.wilk@oracle.com> wrote:
> And I am not comfortable to say 'GRUB2+Xen cannot run on this hardware
> because your firmware vendor is not following the EFI spec in spirit.'

Well, not the least since I don't really agree with this (albeit I can
see where you're coming from) ...

> Now that said - do you have suggestions on how to make this work
> with GRUB in the picture?

... I don't think I'm the one to make suggestions on how to make
things work with grub in the picture when I continue to be of the
opinion that it shouldn't have been brought into the picture in the
first place.

But for the purely technical (patch) aspect: Anything (e.g.
macroization such that at least some sym_phys() uses can remain
untouched) allowing to limit the impact of said patch on the source
code (thus helping review and perhaps also long term
maintainability) would be a step towards talking me into
withdrawing my objection.

Jan


