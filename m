Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ce5l5-0003kX-QA
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2017 15:00:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41208)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pbonzini@redhat.com>) id 1ce2ei-0008AT-7E
	for grub-devel@gnu.org; Wed, 15 Feb 2017 11:42:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pbonzini@redhat.com>) id 1ce2ed-0003Ww-SR
	for grub-devel@gnu.org; Wed, 15 Feb 2017 11:42:12 -0500
Received: from mx1.redhat.com ([209.132.183.28]:33974)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pbonzini@redhat.com>) id 1ce2ed-0003Wk-MF
	for grub-devel@gnu.org; Wed, 15 Feb 2017 11:42:07 -0500
Received: from smtp.corp.redhat.com (int-mx16.intmail.prod.int.phx2.redhat.com
	[10.5.11.28])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id AF87061D07;
	Wed, 15 Feb 2017 16:42:07 +0000 (UTC)
Received: from [10.36.117.69] (ovpn-117-69.ams2.redhat.com [10.36.117.69])
	by smtp.corp.redhat.com (Postfix) with ESMTPS id 18697B1232;
	Wed, 15 Feb 2017 16:42:03 +0000 (UTC)
Subject: Re: [RFC PATCH] x86/boot: make ELF kernel multiboot-able
To: Chao Peng <chao.p.peng@linux.intel.com>, linux-kernel@vger.kernel.org,
	x86@kernel.org, grub-devel@gnu.org
References: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Juergen Gross <jgross@suse.com>, "Luis R. Rodriguez" <mcgrof@kernel.org>,
	Borislav Petkov <bp@suse.de>, Josh Poimboeuf <jpoimboe@redhat.com>,
	Thomas Garnier <thgarnie@google.com>, Al Viro <viro@zeniv.linux.org.uk>,
	"Michael S. Tsirkin" <mst@redhat.com>, Amnon Ilan <ailan@redhat.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Message-ID: <eba89c42-7185-3cda-ee5b-c0dbd986af68@redhat.com>
Date: Wed, 15 Feb 2017 17:42:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
Content-Type: text/plain; charset=utf-8
X-Scanned-By: MIMEDefang 2.74 on 10.5.11.28
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Wed, 15 Feb 2017 16:42:07 +0000 (UTC)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
X-Mailman-Approved-At: Wed, 15 Feb 2017 15:00:58 -0500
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
X-List-Received-Date: Wed, 15 Feb 2017 16:42:13 -0000



On 15/02/2017 15:41, Chao Peng wrote:
> Multiboot specification (http://git.savannah.gnu.org/cgit/grub.git/tree=
/doc/multiboot.texi?h=3Dmultiboot2)
> is an open standard that provides kernels with a uniform way to be boot=
ed
> by multiboot-compliant bootloaders (like grub).
>=20
> This patch is trying to make Linux ELF kernel image to be a
> multiboot-compliant OS so that it can be loaded by a multiboot-comliant
> bootloader. The benefit is eliminating the maintainance for realmode an=
d
> decompression code and especially when the kernel is loaded in a virtua=
l
> machine, the reducing for these code can greatly cuts down the boot tim=
e.
>=20
> However, the current version of multiboot spec doesn't support 64 bit
> well so for 64 bit kernel we need stub code to jump from 32 bit code to
> 64 bit code. Besides, there are still some other issues:
>   1). '-z max-page-size=3D0x1000' is used so the text segment start is =
in
>   multiboot header search scope because GNU LD has default page size of
>   0x00200000 for ELF64, which will fail multiboot test.
>=20
>   2). The bootloader like grub has support for ELF kernel (even for ELF=
64)
>   which makes the patch easier. However, the current grub implementaion
>   thinks the entry address should be a VA. E.g. for 64 bit kernel, the =
entry
>   address (0x1000000) is actually phiscial address, grub refuses to loa=
d it
>   by saying: 'entry point isn't in a segment'.

For kvm-unit-tests, we do "objcopy -O elf32-i386 dest.32bit dest.64bit"
and pass the resulting 32bit ELF file to grub.

Out of curiosity, what happens if you pass the resulting multiboot file
to QEMU's -kernel option?

Thanks,

Paolo

> This patch is sent out as RFC in case you have some ideas.
>=20
> Signed-off-by: Chao Peng <chao.p.peng@linux.intel.com>

