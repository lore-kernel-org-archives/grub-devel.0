Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hr0M6-00017a-PE
	for mharc-grub-devel@gnu.org; Fri, 26 Jul 2019 09:33:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36556)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1hr0M4-00017R-Gy
 for grub-devel@gnu.org; Fri, 26 Jul 2019 09:33:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1hr0M3-0001Ab-H1
 for grub-devel@gnu.org; Fri, 26 Jul 2019 09:33:52 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:35249)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1hr0M3-00017S-9f
 for grub-devel@gnu.org; Fri, 26 Jul 2019 09:33:51 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 6A533460FBA; Fri, 26 Jul 2019 09:33:48 -0400 (EDT)
Date: Fri, 26 Jul 2019 09:33:48 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2.02 can boot the linux kernel with 64-bit boot protocol
Message-ID: <20190726133348.5rzcc7uyonkaqptp@csclub.uwaterloo.ca>
References: <2b9caa4b6e7a4faca60ab23fb49dedb3@zhaoxin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2b9caa4b6e7a4faca60ab23fb49dedb3@zhaoxin.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Fri, 26 Jul 2019 13:33:53 -0000

On Fri, Jul 26, 2019 at 08:09:11AM +0000, Sherry Zhang(BJ-RD) wrote:
> Hi All,
> I use the grub2.02 to boot the 64-bit kernel of Kernel 3.16.0. The grub2.02 use the 32-bit boot protocol and the grub is also 32-bit.
> But I see that grub can use the 64-bit boot protocol in the Documents/x86/boot.txt. So I want to know how to realize it?

I thought it only used 64 bit when running in EFI mode on 64 bit UEFI.
Maybe I am mistaken.

After all if grub is running in 32bit mode, it isn't going to be loading
anything to memory above 4GB and hence has no need for 64 bit pointers.

-- 
Len Sorensen

