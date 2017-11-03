Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eAaeo-0001Am-CR
	for mharc-grub-devel@gnu.org; Fri, 03 Nov 2017 08:01:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36071)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1eAaeg-00014G-Fj
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:01:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1eAaea-00085r-5W
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:00:58 -0400
Received: from mx2.suse.de ([195.135.220.15]:57177)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1eAaeZ-00083P-V7
	for grub-devel@gnu.org; Fri, 03 Nov 2017 08:00:52 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 11A84ADE4;
	Fri,  3 Nov 2017 12:00:47 +0000 (UTC)
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: =?UTF-8?Q?Roger_Pau_Monn=c3=a9?= <roger.pau@citrix.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xenproject.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
	<230ef18e-6739-58c6-1f95-b04e7245beaf@suse.com>
	<20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
From: Juergen Gross <jgross@suse.com>
Message-ID: <fd4dc0be-57a3-6548-b111-7d3b324f39d3@suse.com>
Date: Fri, 3 Nov 2017 13:00:46 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
Content-Type: text/plain; charset=utf-8
Content-Language: de-DE
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Fri, 03 Nov 2017 12:01:04 -0000

On 29/09/17 17:51, Roger Pau Monn=C3=A9 wrote:
> On Fri, Sep 29, 2017 at 03:33:58PM +0000, Juergen Gross wrote:
>> On 29/09/17 17:24, Roger Pau Monn=C3=A9 wrote:
>>> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
>>> Then, I also wonder whether it would make sense for this grub to load
>>> the kernel using the PVH entry point or the native entry point. Would
>>> it be possible to boot a Linux kernel up to the point where cpuid can
>>> be used inside of a PVH container?
>>
>> I don't think today's Linux allows that. This has been discussed
>> very thoroughly at the time Boris added PVH V2 support to the kernel.
>=20
> OK, I'm not going to insist on that, but my plans for FreeBSD is to
> make the native entry point capable of booting inside of a PVH
> container up to the point where cpuid (or whatever method) can be used
> to detect the environment.

Looking more thoroughly into the Linux boot code I think this could
work for Linux, too. But only if we can tell PVH from HVM in the guest.
How would you do that in FreeBSD? Via flags in the boot params? This
would the have to be done in the boot loader (e.g. grub or OVMF).


Juergen

