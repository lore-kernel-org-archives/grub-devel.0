Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gAVqM-0007Mf-CJ
	for mharc-grub-devel@gnu.org; Thu, 11 Oct 2018 03:57:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56616)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1gAVqK-0007LJ-3O
	for grub-devel@gnu.org; Thu, 11 Oct 2018 03:57:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1gAVqG-0004zW-TX
	for grub-devel@gnu.org; Thu, 11 Oct 2018 03:57:11 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:44293 helo=mx1.molgen.mpg.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
	id 1gAVqG-0004vK-MA
	for grub-devel@gnu.org; Thu, 11 Oct 2018 03:57:08 -0400
Received: from [192.168.0.5] (ip5f5bf16c.dynamic.kabel-deutschland.de
	[95.91.241.108])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id C20CE2012D0DC0;
	Thu, 11 Oct 2018 09:56:58 +0200 (CEST)
Subject: Re: [PATCH v3 0/2] btrfs: Add zstd support to grub btrfs
To: grub-devel@gnu.org, Nick Terrell <terrelln@fb.com>
Cc: Kernel Team <Kernel-team@fb.com>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
	David Sterba <dsterba@suse.cz>, Daniel Kiper <dkiper@net-space.pl>,
	Colin Watson <cjwatson@ubuntu.com>
References: <20181009232137.1941290-1-terrelln@fb.com>
	<c00853f9-bc05-fe91-4e58-bf77f3da8583@molgen.mpg.de>
	<C0415AB7-FD1E-4026-8AEF-02B3F7FEABC5@fb.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <2a45bec8-472a-0719-fd8e-b562749fb01a@molgen.mpg.de>
Date: Thu, 11 Oct 2018 09:56:56 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <C0415AB7-FD1E-4026-8AEF-02B3F7FEABC5@fb.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: de-DE
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Thu, 11 Oct 2018 07:57:12 -0000

Dear Nick,


Am 10.10.2018 um 22:28 schrieb Nick Terrell:

>> On Oct 10, 2018, at 12:34 AM, Paul Menzel wrote:
>> 
>> Sorry for being ignorant, but you explain, why the library needs to
>> be imported and it is not enough to use that library as an external
>> dependency?
>> 
>> Importing the library means, it has to be maintained in the GRUB
>> repository, which will result in some maintenance burden.
> 
> I've imported zstd because thats the way the rest of the
> decompressors are imported.
> 
> We could potentially use libzstd as an external dependency, since its
> only dependency is libc and GRUB provides the definitions of the libc
> functions that zstd needs to decompress (memcpy, and memmove). Theres
> some other stuff in the library that requires libc functionality that
> GRUB doesn't provide, but that isn't used during decompression. We
> strip those files out in the import.

Thank you for the explanation.

> Let me know if you want me to switch to an external dependency.

I cannot make that decision. The main developers and the distribution
folks should comment on that.


Kind regards,

Paul

