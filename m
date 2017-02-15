Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ce6Kt-0004an-J4
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2017 15:37:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lurodriguez@suse.de>) id 1ce5xO-0003Ek-Rs
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:13:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lurodriguez@suse.de>) id 1ce5xL-0002ye-JR
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:13:42 -0500
Received: from mx2.suse.de ([195.135.220.15]:43164)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lurodriguez@suse.de>) id 1ce5xL-0002wi-Cl
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:13:39 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 102CAAD22;
	Wed, 15 Feb 2017 20:13:37 +0000 (UTC)
Date: Wed, 15 Feb 2017 21:13:36 +0100
From: "Luis R. Rodriguez" <mcgrof@kernel.org>
To: hpa@zytor.com
Cc: Chao Peng <chao.p.peng@linux.intel.com>, linux-kernel@vger.kernel.org,
	x86@kernel.org, grub-devel@gnu.org, Thomas Gleixner <tglx@linutronix.de>,
	Ingo Molnar <mingo@redhat.com>, Andy Lutomirski <luto@kernel.org>,
	Juergen Gross <jgross@suse.com>, "Luis R. Rodriguez" <mcgrof@kernel.org>,
	Borislav Petkov <bp@suse.de>, Josh Poimboeuf <jpoimboe@redhat.com>,
	Thomas Garnier <thgarnie@google.com>, Al Viro <viro@zeniv.linux.org.uk>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>, Amnon Ilan <ailan@redhat.com>,
	Alexander Graf <agraf@suse.de>, Matt Fleming <matt@codeblueprint.co.uk>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [RFC PATCH] x86/boot: make ELF kernel multiboot-able
Message-ID: <20170215201336.GA24047@wotan.suse.de>
References: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
	<60323D2A-BB58-4112-B21C-62D7A483F2D3@zytor.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <60323D2A-BB58-4112-B21C-62D7A483F2D3@zytor.com>
User-Agent: Mutt/1.6.0 (2016-04-01)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Wed, 15 Feb 2017 15:37:57 -0500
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
X-List-Received-Date: Wed, 15 Feb 2017 20:13:44 -0000

On Wed, Feb 15, 2017 at 10:12:07AM -0800, hpa@zytor.com wrote:
> On February 15, 2017 6:41:56 AM PST, Chao Peng <chao.p.peng@linux.intel.com> wrote:
> >Multiboot specification
> >(http://git.savannah.gnu.org/cgit/grub.git/tree/doc/multiboot.texi?h=multiboot2)
> >is an open standard that provides kernels with a uniform way to be booted
> >by multiboot-compliant bootloaders (like grub).
> >
> >This patch is trying to make Linux ELF kernel image to be a
> >multiboot-compliant OS so that it can be loaded by a multiboot-comliant
> >bootloader. The benefit is eliminating the maintainance for realmode and
> >decompression code and especially when the kernel is loaded in a virtual
> >machine, the reducing for these code can greatly cuts down the boot time.
> >
> >However, the current version of multiboot spec doesn't support 64 bit well
> >so for 64 bit kernel we need stub code to jump from 32 bit code to 64 bit
> >code. Besides, there are still some other issues:
> >
> >1). '-z max-page-size=0x1000' is used so the text segment start is in
> >multiboot header search scope because GNU LD has default page size of
> >0x00200000 for ELF64, which will fail multiboot test.
> >
> >2). The bootloader like grub has support for ELF kernel (even for ELF64)
> >which makes the patch easier. However, the current grub implementaion thinks
> >the entry address should be a VA. E.g. for 64 bit kernel, the entry address
> >(0x1000000) is actually phiscial address, grub refuses to load it by saying:
> >'entry point isn't in a segment'.
> >
> >This patch is sent out as RFC in case you have some ideas.
> >
> >Signed-off-by: Chao Peng <chao.p.peng@linux.intel.com>
> 
> As has been shown many times before, this is a really bad idea.  Unless there
> is a real-life use case where this matters enormously, this is nacked with
> extreme prejudice.

Just something to consider, provided the issues with multiboot get resolved:

If you want to boot Xen you actually use the multiboot protocol, the last PVH
boot patches had borrowed ideas from Multiboot to add an entry to Linux, only
it was Xen'ified. What would be Multiboot 2 seemed flexible enough to allow all
sorts of custom semantics and information stacked into a boot image. The last
thought I had over this topic (before giving up)  was-- if we're going to add
yet-another-entry (TM) why not add extend Mulitiboot 2 protocol with the
semantics we need to boot any virtual environment and then add Multiboot 2
support entry on Linux? We could redirect any custom boot mechanism then to
just use that given its flexibility.

  Luis

