Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH7TZ-00064A-6E
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 22:07:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH7TW-00061x-Sv
	for grub-devel@gnu.org; Sat, 05 Dec 2009 22:07:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH7TS-0005vo-1j
	for grub-devel@gnu.org; Sat, 05 Dec 2009 22:07:54 -0500
Received: from [199.232.76.173] (port=50955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1NH7TN-0005uH-2c; Sat, 05 Dec 2009 22:07:45 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50285 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>)
	id 1NH7TM-0007D0-LE; Sat, 05 Dec 2009 22:07:44 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NH7TJ-00082U-Lv; Sun, 06 Dec 2009 04:07:41 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NH7TI-0007YV-Op; Sun, 06 Dec 2009 04:07:40 +0100
Date: Sun, 6 Dec 2009 04:07:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Message-ID: <20091206030740.GA28972@thorin>
References: <4AE36B5A.60303@gmail.com> <4AE44430.4050304@gmail.com>
	<4AE8A33E.2080401@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AE8A33E.2080401@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: gnewsense-dev@nongnu.org, The development of GRUB 2 <grub-devel@gnu.org>,
	lemote@gnu.org
Subject: Re: [Gnewsense-dev] Re: [Announce] Initial GRUB2 on Yeeloong
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Dec 2009 03:07:55 -0000

On Wed, Oct 28, 2009 at 09:02:06PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >> Create a font.bin as explained here: http://grub.enbug.org/gfxterm
>
> ./grub-mkimage -O elf -o grub.elf -d . -f font.bin sm712 gfxterm sh normal at_keyboard ata linux part_msdos ext2

Hi,

Vladimir's port of GRUB to the Yeeloong has been merged in GRUB experimental
tree, and is now packaged and will be available in metad in a few hours.

There's no grub-install yet.  For those of you who want to try, install
the grub-yeeloong package and follow Vladimir's instructions (quoted above).

When running system-wide grub-mkimage, you may skip the "-d ." flag (in fact,
you probably have to).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


