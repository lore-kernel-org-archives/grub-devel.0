Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PEp7f-0007Qw-7f
	for mharc-grub-devel@gnu.org; Sat, 06 Nov 2010 16:12:23 -0400
Received: from [140.186.70.92] (port=51012 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PEp7c-0007Qe-TH
	for grub-devel@gnu.org; Sat, 06 Nov 2010 16:12:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PEp7a-0003sE-TK
	for grub-devel@gnu.org; Sat, 06 Nov 2010 16:12:20 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:55674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PEp7a-0003s9-R0
	for grub-devel@gnu.org; Sat, 06 Nov 2010 16:12:18 -0400
Received: by qwi2 with SMTP id 2so3587872qwi.0
	for <grub-devel@gnu.org>; Sat, 06 Nov 2010 13:12:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.227.12 with SMTP id iy12mr3458927qcb.101.1289074336995;
	Sat, 06 Nov 2010 13:12:16 -0700 (PDT)
Received: by 10.229.74.80 with HTTP; Sat, 6 Nov 2010 13:12:16 -0700 (PDT)
X-Originating-IP: [75.37.2.156]
In-Reply-To: <4CD52893.5060701@duboucher.eu>
References: <AANLkTikXRauqptdwuhZa9z+=BH_pwVLqppU5WwK9q+G8@mail.gmail.com>
	<AANLkTimfa9RcibJ0=8Cj-cOeTafqdUTZkagBYj+rYODW@mail.gmail.com>
	<4CD52893.5060701@duboucher.eu>
Date: Sat, 6 Nov 2010 13:12:16 -0700
Message-ID: <AANLkTinVkpXm0m7futzNotBM_jqK7Y8CoNXMOncAmdfJ@mail.gmail.com>
From: Evan Broder <evan@ebroder.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PCI device enumeration for lua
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
X-List-Received-Date: Sat, 06 Nov 2010 20:12:22 -0000

On Sat, Nov 6, 2010 at 3:06 AM, Duboucher Thomas <thomas@duboucher.eu> wrote:
> Hi,
>
> Lua 5.2 will integrate bitlib by default to perform bitwise operations;
> we could also readily integrate it in the current version.

Sure, I'd be happy to submit a new patch that leaves the bit mangling
out if that library could be added. Can you point me at the specific
version of bitlib that Lua 5.2 will be using? The only bitlib I can
find is <http://luaforge.net/projects/bitlib>, which as a comment that
it's being deprecated in favor of bitop.

Thanks,
 - Evan

