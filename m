Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ce6f7-0005bz-Sj
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2017 15:58:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1ce6f4-0005b7-Tw
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:58:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1ce6f0-0003Ak-WA
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:58:51 -0500
Received: from [2001:1868:a000:17::138] (port=37446 helo=mail.zytor.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <hpa@zytor.com>) id 1ce6f0-00039I-Pw
	for grub-devel@gnu.org; Wed, 15 Feb 2017 15:58:46 -0500
Received: from [10.170.140.147] ([192.55.54.59]) (authenticated bits=0)
	by mail.zytor.com (8.15.2/8.14.5) with ESMTPSA id v1FKwdTm010155
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 15 Feb 2017 12:58:39 -0800
Date: Wed, 15 Feb 2017 12:58:37 -0800
User-Agent: K-9 Mail for Android
In-Reply-To: <20170215201336.GA24047@wotan.suse.de>
References: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
	<60323D2A-BB58-4112-B21C-62D7A483F2D3@zytor.com>
	<20170215201336.GA24047@wotan.suse.de>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH] x86/boot: make ELF kernel multiboot-able
To: "Luis R. Rodriguez" <mcgrof@kernel.org>
CC: Chao Peng <chao.p.peng@linux.intel.com>, linux-kernel@vger.kernel.org,
	x86@kernel.org, grub-devel@gnu.org,
	Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
	Andy Lutomirski <luto@kernel.org>, Juergen Gross <jgross@suse.com>,
	Borislav Petkov <bp@suse.de>, Josh Poimboeuf <jpoimboe@redhat.com>,
	Thomas Garnier <thgarnie@google.com>, Al Viro <viro@zeniv.linux.org.uk>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>, Amnon Ilan <ailan@redhat.com>,
	Alexander Graf <agraf@suse.de>, Matt Fleming <matt@codeblueprint.co.uk>,
	Daniel Kiper <daniel.kiper@oracle.com>
From: hpa@zytor.com
Message-ID: <CD624531-B4B4-4256-B854-76452AEB90D0@zytor.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:1868:a000:17::138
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
X-List-Received-Date: Wed, 15 Feb 2017 20:58:52 -0000

On February 15, 2017 12:13:36 PM PST, "Luis R=2E Rodriguez" <mcgrof@kernel=
=2Eorg> wrote:
>On Wed, Feb 15, 2017 at 10:12:07AM -0800, hpa@zytor=2Ecom wrote:
>> On February 15, 2017 6:41:56 AM PST, Chao Peng
><chao=2Ep=2Epeng@linux=2Eintel=2Ecom> wrote:
>> >Multiboot specification
>>
>>(http://git=2Esavannah=2Egnu=2Eorg/cgit/grub=2Egit/tree/doc/multiboot=2E=
texi?h=3Dmultiboot2)
>> >is an open standard that provides kernels with a uniform way to be
>booted
>> >by multiboot-compliant bootloaders (like grub)=2E
>> >
>> >This patch is trying to make Linux ELF kernel image to be a
>> >multiboot-compliant OS so that it can be loaded by a
>multiboot-comliant
>> >bootloader=2E The benefit is eliminating the maintainance for realmode
>and
>> >decompression code and especially when the kernel is loaded in a
>virtual
>> >machine, the reducing for these code can greatly cuts down the boot
>time=2E
>> >
>> >However, the current version of multiboot spec doesn't support 64
>bit well
>> >so for 64 bit kernel we need stub code to jump from 32 bit code to
>64 bit
>> >code=2E Besides, there are still some other issues:
>> >
>> >1)=2E '-z max-page-size=3D0x1000' is used so the text segment start is
>in
>> >multiboot header search scope because GNU LD has default page size
>of
>> >0x00200000 for ELF64, which will fail multiboot test=2E
>> >
>> >2)=2E The bootloader like grub has support for ELF kernel (even for
>ELF64)
>> >which makes the patch easier=2E However, the current grub
>implementaion thinks
>> >the entry address should be a VA=2E E=2Eg=2E for 64 bit kernel, the en=
try
>address
>> >(0x1000000) is actually phiscial address, grub refuses to load it by
>saying:
>> >'entry point isn't in a segment'=2E
>> >
>> >This patch is sent out as RFC in case you have some ideas=2E
>> >
>> >Signed-off-by: Chao Peng <chao=2Ep=2Epeng@linux=2Eintel=2Ecom>
>>=20
>> As has been shown many times before, this is a really bad idea=2E=20
>Unless there
>> is a real-life use case where this matters enormously, this is nacked
>with
>> extreme prejudice=2E
>
>Just something to consider, provided the issues with multiboot get
>resolved:
>
>If you want to boot Xen you actually use the multiboot protocol, the
>last PVH
>boot patches had borrowed ideas from Multiboot to add an entry to
>Linux, only
>it was Xen'ified=2E What would be Multiboot 2 seemed flexible enough to
>allow all
>sorts of custom semantics and information stacked into a boot image=2E
>The last
>thought I had over this topic (before giving up)  was-- if we're going
>to add
>yet-another-entry (TM) why not add extend Mulitiboot 2 protocol with
>the
>semantics we need to boot any virtual environment and then add
>Multiboot 2
>support entry on Linux? We could redirect any custom boot mechanism
>then to
>just use that given its flexibility=2E
>
>  Luis

Multiboot has a fundamentally broken assumption, which is to do certain wo=
rk for the kernel in the bootloader=2E  This is fundamentally a bad idea, b=
ecause you always want to do things in the latest step possible during the =
boot process, being the most upgradeable, and have the interface as narrow =
as possible=2E

Therefore, using Multiboot is actively a negative step=2E  It is declared =
an "Open Standard" but anything can be such declared; it really is a claim =
that "everything should work like Grub=2E"
--=20
Sent from my Android device with K-9 Mail=2E Please excuse my brevity=2E

