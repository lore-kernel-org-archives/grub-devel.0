Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNZ5k-0008DQ-If
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 14:40:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNZ5i-00089y-SI
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:40:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNZ5h-00085s-An
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:40:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNZ5h-00085d-76
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:40:53 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1JNZ5d-0006e0-Aa; Fri, 08 Feb 2008 14:40:49 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JNZ5b-0007LY-8R; Fri, 08 Feb 2008 20:40:48 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JNZ3o-0008Rk-QU; Fri, 08 Feb 2008 20:38:56 +0100
Date: Fri, 8 Feb 2008 20:38:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080208193856.GD24599@thorin>
References: <20080206211840.GA13360@thorin> <20080206231401.GA17655@thorin>
	<20080208145236.GA19517@thorin> <1202498431.5332.3.camel@xerces>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1202498431.5332.3.camel@xerces>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Thomas Wendt <thoemy@gmail.com>, Jan Nieuwenhuizen <janneke@gnu.org>
Subject: Re: [PATCH] fix for partmap detection on RAID/LVM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Feb 2008 19:40:55 -0000

On Fri, Feb 08, 2008 at 07:20:31PM +0000, Sam Morris wrote:
> On Fri, 2008-02-08 at 15:52 +0100, Robert Millan wrote:
> > New patch to fix partmap detection in LVM/RAID.  Changes in comparison to
> > previous patch:
> 
>         (gdb) run -t partmap /boot/grub/
>         Starting program: /home/sam/grub/grub2/grub-probe -t partmap /boot/grub/
>         
>         Program received signal SIGSEGV, Segmentation fault.
>         0x0806035a in grub_raid_scan_device (name=0x806b080 "hd3,2") at disk/raid.c:442
>         442	      if (array->device[sb.this_disk.number]->name != 0)

I didn't touch this function.  I assume this was introduced with my previous
commit that redefined this structure.

.name used to be initialized altogether with .disk, so checking for .name
initialization amounts to checking for .disk initialization, which is what
we still have (but with a different name)).

So:

diff -x configure -x config.h.in -x CVS -x '*~' -x '*.mk' -urp -N ../grub2/disk/raid.c ./disk/raid.c
--- ../grub2/disk/raid.c        2008-02-08 13:35:05.000000000 +0100
+++ ./disk/raid.c       2008-02-08 20:36:47.000000000 +0100
@@ -419,7 +419,7 @@ grub_raid_scan_device (const char *name)
          return 0;
        }

-      if (array->device[sb.this_disk.number]->name != 0)
+      if (array->device[sb.this_disk.number] != NULL)
        {
          /* We found multiple devices with the same number. Again,
             this shouldn't happen.*/

does this work?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


