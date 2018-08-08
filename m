Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnRlM-0005Ea-Po
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 12:56:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matz@suse.de>) id 1fnQ3o-0003oU-PN
	for grub-devel@gnu.org; Wed, 08 Aug 2018 11:07:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matz@suse.de>) id 1fnQ3j-000714-0s
	for grub-devel@gnu.org; Wed, 08 Aug 2018 11:07:40 -0400
Received: from mx2.suse.de ([195.135.220.15]:40014 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matz@suse.de>) id 1fnQ3i-00070m-Ot
	for grub-devel@gnu.org; Wed, 08 Aug 2018 11:07:34 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 0FB00AD48;
	Wed,  8 Aug 2018 15:07:32 +0000 (UTC)
Date: Wed, 8 Aug 2018 15:07:31 +0000 (UTC)
From: Michael Matz <matz@suse.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: binutils@sourceware.org, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
In-Reply-To: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
Message-ID: <alpine.LSU.2.21.1808081506590.30508@wotan.suse.de>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Wed, 08 Aug 2018 12:56:43 -0400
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
X-List-Received-Date: Wed, 08 Aug 2018 15:07:41 -0000

Hi,

On Tue, 7 Aug 2018, John Paul Adrian Glaubitz wrote:

> binutils/bfd recently removed a.out and COFF support for sparc [1].
> 
> Unfortunately, this means that we are no longer able to built GRUB or 
> SILO for sparc/sparc64 which need to be built as a.out binaries as the 
> Open Boot Firmware requires them to be in a.out format [2].

Link as ELF and use elftoaout to convert to a.out.


Ciao,
Michael.

