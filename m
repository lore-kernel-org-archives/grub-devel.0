Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRCgE-00022P-5l
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57984)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgB-0001zD-46
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgA-0002Wo-Mn
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54655)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRCgA-0001rZ-9Y
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48464 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947112AbgDVJ4l (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Apr 2020 11:56:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Apr 2020 11:56:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Marc Beninca <grub@rwx.work>
Cc: grub-devel@gnu.org
Subject: Re: ZSTD support for SquashFS module ?
Message-ID: <20200422095639.pwskslaf2rutrznn@tomti.i.net-space.pl>
References: <98896a8e-9894-c7a5-a52c-6284404ae1af@rwx.work>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <98896a8e-9894-c7a5-a52c-6284404ae1af@rwx.work>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 06:32:24
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Apr 2020 10:32:32 -0000

Hi Marc,

On Sun, Apr 19, 2020 at 10:08:19PM +0200, Marc Beninca wrote:
> Hello,
>
> I recently migrated from xz to zstd for my squashfs files,
> and from GRUB version 2.02 to version 2.04,
> which was the occasion for me to notice that :
> – the zstd module has been implemented
>   – the btrfs module uses it for zstd compressed volumes
>   – but the squash4 module doesn't for zstd compressed images
>
> Is there any plan in the development roadmap to make
> squash4 module support zstd compressed squashfs files?
>
> (which would avoid current need to keep extracted vmlinuz/initrd.img files,
> in addition to the squashfs system image, to be able to call linux/initrd)

I have not heard anything about such plans. However, if somebody posts
relevant patches on the list I am happy to review them.

Daniel

