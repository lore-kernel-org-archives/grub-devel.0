Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ceafR-0000Ow-Ns
	for mharc-grub-devel@gnu.org; Fri, 17 Feb 2017 00:01:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1ceafQ-0000On-AX
	for grub-devel@gnu.org; Fri, 17 Feb 2017 00:01:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1ceafL-0002Hg-Fp
	for grub-devel@gnu.org; Fri, 17 Feb 2017 00:01:12 -0500
Received: from [2001:1868:a000:17::138] (port=44822 helo=mail.zytor.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <hpa@zytor.com>) id 1ceafL-0001TW-7d
	for grub-devel@gnu.org; Fri, 17 Feb 2017 00:01:07 -0500
Received: from hanvin-mobl2.amr.corp.intel.com ([192.55.55.41])
	(authenticated bits=0)
	by mail.zytor.com (8.15.2/8.14.5) with ESMTPSA id v1H508rG015271
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NO);
	Thu, 16 Feb 2017 21:00:09 -0800
Subject: Re: [RFC PATCH] x86/boot: make ELF kernel multiboot-able
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <1487169716-58415-1-git-send-email-chao.p.peng@linux.intel.com>
	<60323D2A-BB58-4112-B21C-62D7A483F2D3@zytor.com>
	<20170215201336.GA24047@wotan.suse.de>
	<CD624531-B4B4-4256-B854-76452AEB90D0@zytor.com>
	<20170216232727.GB31716@router-fw-old.local.net-space.pl>
Cc: "Luis R. Rodriguez" <mcgrof@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	Matt Fleming <matt@codeblueprint.co.uk>,
	Daniel Kiper <daniel.kiper@oracle.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, Alexander Graf <agraf@suse.de>,
	Ingo Molnar <mingo@redhat.com>, Al Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@kernel.org>, Josh Poimboeuf <jpoimboe@redhat.com>,
	Chao Peng <chao.p.peng@linux.intel.com>, Thomas Gleixner
	<tglx@linutronix.de>, Borislav Petkov <bp@suse.de>,
	Amnon Ilan <ailan@redhat.com>, Thomas Garnier <thgarnie@google.com>,
	phcoder@gmail.com, arvidjaar@gmail.com, konrad.wilk@oracle.com
From: "H. Peter Anvin" <hpa@zytor.com>
Message-ID: <1eba3218-c770-72e1-dd1c-e5a0f6046acd@zytor.com>
Date: Thu, 16 Feb 2017 21:00:05 -0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <20170216232727.GB31716@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Fri, 17 Feb 2017 05:01:13 -0000

On 02/16/17 15:27, Daniel Kiper wrote:
> 
> That is obvious. Do you think that Multiboot/Multiboot2 protocols are
> substantially suboptimal?
> 

Yes.  They push a lot of things into the bootloader for no good reason,
thus tying the kernel's hands and making the whole boot process more
fragile.

It isn't either like Grub has been very good about keeping to any spec,
their own or others.

	-hpa


