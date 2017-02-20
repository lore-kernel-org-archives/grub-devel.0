Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cfszS-0005wZ-Nw
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2017 13:47:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cfszQ-0005t6-Se
	for grub-devel@gnu.org; Mon, 20 Feb 2017 13:47:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cfszN-0001cR-Pa
	for grub-devel@gnu.org; Mon, 20 Feb 2017 13:47:12 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:47594)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cfszN-0001c3-DD
	for grub-devel@gnu.org; Mon, 20 Feb 2017 13:47:09 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1763039AbdBTSq6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 20 Feb 2017 19:46:58 +0100
Date: Mon, 20 Feb 2017 19:46:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Juergen Gross <jgross@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Matt Fleming <matt@codeblueprint.co.uk>, phcoder@gmail.com,
	Daniel Kiper <daniel.kiper@oracle.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, Alexander Graf <agraf@suse.de>,
	arvidjaar@gmail.com, "Luis R. Rodriguez" <mcgrof@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Chao Peng <chao.p.peng@linux.intel.com>,
	Al Viro <viro@zeniv.linux.org.uk>, Andy Lutomirski <luto@kernel.org>,
	Josh Poimboeuf <jpoimboe@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Borislav Petkov <bp@suse.de>, Amnon Ilan <ailan@redhat.com>,
	Thomas Garnier <thgarnie@google.com>, konrad.wilk@oracle.com
Subject: Re: [RFC PATCH] x86/boot: make ELF kernel multiboot-able
Message-ID: <20170220184658.GA14469@router-fw-old.local.net-space.pl>
References: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
	<60323D2A-BB58-4112-B21C-62D7A483F2D3@zytor.com>
	<20170215201336.GA24047@wotan.suse.de>
	<CD624531-B4B4-4256-B854-76452AEB90D0@zytor.com>
	<20170216232727.GB31716@router-fw-old.local.net-space.pl>
	<1eba3218-c770-72e1-dd1c-e5a0f6046acd@zytor.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1eba3218-c770-72e1-dd1c-e5a0f6046acd@zytor.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Mon, 20 Feb 2017 18:47:14 -0000

On Thu, Feb 16, 2017 at 09:00:05PM -0800, H. Peter Anvin wrote:
> On 02/16/17 15:27, Daniel Kiper wrote:
> > That is obvious. Do you think that Multiboot/Multiboot2 protocols are
> > substantially suboptimal?
>
> Yes.  They push a lot of things into the bootloader for no good reason,

I have not seen anything in Multiboot(2) specs which stipulates that every
bootloader must implement all features. If somebody needs minimal Multiboot(2)
compatible bootloader he/she can do that. Just parse Multiboot(2) header and
provide, let's call it in that way, empty boot data. Is it difficult?

> thus tying the kernel's hands and making the whole boot process more
> fragile.

Every kernel may take from the bootloader via Multiboot(2) what it needs.
No more no less. There is no requirement to use all data provided by
the bootloader.

> It isn't either like Grub has been very good about keeping to any spec,
> their own or others.

Could you be more precise?

Daniel

