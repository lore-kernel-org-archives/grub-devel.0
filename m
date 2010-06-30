Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTt47-00032T-GI
	for mharc-grub-devel@gnu.org; Wed, 30 Jun 2010 04:54:43 -0400
Received: from [140.186.70.92] (port=59525 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTt44-00030f-B2
	for grub-devel@gnu.org; Wed, 30 Jun 2010 04:54:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OTt42-0005RQ-Bs
	for grub-devel@gnu.org; Wed, 30 Jun 2010 04:54:40 -0400
Received: from caiajhbdcbbj.dreamhost.com ([208.97.132.119]:52464
	helo=homiemail-a34.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OTt42-0005RK-7B
	for grub-devel@gnu.org; Wed, 30 Jun 2010 04:54:38 -0400
Received: from homiemail-a34.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a34.g.dreamhost.com (Postfix) with ESMTP id 7B9D210074
	for <grub-devel@gnu.org>; Wed, 30 Jun 2010 01:54:36 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=hyarros.com; h=mime-version
	:content-type:content-transfer-encoding:date:from:to:subject:
	message-id; q=dns; s=hyarros.com; b=Go7DMCLkj2jWv/bGAV2cEZF4ocqv
	W4992aBns+XdK0KQqELeydaJgoMt43qjK7tnJ+UrD25RYcLq9l828Nre9fY+Gjlg
	ZFTHefVeOSqQgaEfr/9+nqcYJZcqiBoRmWP/lXlVTqnX6qc170BUlimrDt3Hr52J
	f4Q67z1csa+3V+k=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=hyarros.com; h=
	mime-version:content-type:content-transfer-encoding:date:from:to
	:subject:message-id; s=hyarros.com; bh=eAI3m2oWvRjLxig65A6RvOOMU
	K8=; b=R/SphcixrJhZt1zN/1a9I/KP3T84Sy11UXhar9nZN8t2KfZ0UvROKdNua
	zYp7rzpRVf7CW2q/0rNH5Br9+jtXfITj63eFRV6tH+qopzZFh+0OdcP9zF38tRYw
	pwrU7U1XI29h5/LSnfk8vSmF8mfWTX6N53kgSe6h5L1qHqqb0k=
Received: from www.hyarros.com (praia.dreamhost.com [69.163.187.77])
	(Authenticated sender: stephen@hyarros.com)
	by homiemail-a34.g.dreamhost.com (Postfix) with ESMTPA id 78DB610073
	for <grub-devel@gnu.org>; Wed, 30 Jun 2010 01:54:36 -0700 (PDT)
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Jun 2010 01:54:36 -0700
From: <stephen@hyarros.com>
To: <grub-devel@gnu.org>
Message-ID: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
X-Sender: stephen@hyarros.com
User-Agent: RoundCube Webmail/0.3-beta
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: UEFI Boot with Grub-Experimental
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Jun 2010 08:54:41 -0000

After having no luck using the grub-efi-amd64 package in ubuntu, or 
the grub trunk, I've started trying to compile my own grub and getting 
it to boot on a new Intel motherboard which supports EFI.  I've not 
been able to get any output yet from the acutal linux kernel; usually 
the system will simply hang after the boot menu option is selected, or 
the 'boot' command is issued from the grub command line.

Currently the farthest I've gotten is using the grub command line and 
typing in the following commands:

insmod efi_gop # no impact on result
insmod ext2
insmod part_gpt

set root=(hd0,gpt3)
fakeroot # optional, no impact on result
linux /vmlinuz ro video=efifb noefi single # 'noefi' and 'video=efifb' 
have no impact on overall result
initrd /initrd.img
boot

The output is:

error: no suitable mode found
booting however
_

And then nothing else happens.  I've appended "no impact on result" on 
various things in the command(s) that I've tried that were suggestions, 
but had no visible result in the hang or the message.

I've also tried newreloc, but I don't think this has anything to do 
with relocations.

Any suggestions?

Thanks,
stephen


