Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnWvy-0000S8-KU
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 14:42:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YnWvw-0000Ol-8s
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:42:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YnWvt-0001y6-2p
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:42:08 -0400
Received: from walrus.jabberwocky.com ([173.9.29.57]:38737
	helo=mail.jabberwocky.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YnWvs-0001xr-Vc
	for grub-devel@gnu.org; Wed, 29 Apr 2015 14:42:05 -0400
Received: from dshaw.nasuni.net (50-202-126-134-static.hfc.comcastbusiness.net
	[50.202.126.134]) (authenticated bits=0)
	by mail.jabberwocky.com (8.14.4/8.14.4) with ESMTP id t3TIAmMD020220
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Wed, 29 Apr 2015 14:10:48 -0400
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: Using memdisk with grub2 and a gzip-compressed ISO
From: David Shaw <dshaw@jabberwocky.com>
In-Reply-To: <20150429204501.1d3e1021@opensuse.site>
Date: Wed, 29 Apr 2015 14:42:10 -0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <BC828F64-4AD4-4B27-9045-41E2EFD8C40F@jabberwocky.com>
References: <C7ACECCE-ACED-44D0-BD29-22D9D8FB9941@jabberwocky.com>
	<20150429204501.1d3e1021@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 173.9.29.57
Cc: grub-devel@gnu.org, syslinux@zytor.com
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
X-List-Received-Date: Wed, 29 Apr 2015 18:42:09 -0000

On Apr 29, 2015, at 1:45 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> =D0=92 Thu, 23 Apr 2015 10:23:09 -0400
> David Shaw <dshaw@jabberwocky.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> When booting the box with grub2 2.02, it does not work.  The error =
is:
>>=20
>>  Ramdisk at 0x37979000, length 0x0033b290
>>  gzip image: decompressed addr 0xbfff7000, len 0x00008f58: failed
>>  Decompression error: output buffer overrun
>>=20
>=20
> Could you test attached patch? While I'm past this message using your
> archive, in qemu-kvm it hangs after "... booting ..." and in
> qemu-system-i386 I get something that looks like memory corruption =
with
> occasional crash when initrd is uncompressed.

Thanks for the patch - this boots successfully for me.

David


