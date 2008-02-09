Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNnI6-0003Dx-Gu
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 05:50:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNnI5-0003Dk-9H
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:50:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNnI3-0003DP-Fl
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:50:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNnI3-0003DM-A8
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:50:35 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1JNnHz-0006AX-Ct; Sat, 09 Feb 2008 05:50:31 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JNnHl-0000Qf-Sa; Sat, 09 Feb 2008 11:50:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JNnFp-0007O6-S0; Sat, 09 Feb 2008 11:48:17 +0100
Date: Sat, 9 Feb 2008 11:48:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080209104817.GC21087@thorin>
References: <20080206211840.GA13360@thorin> <20080206231401.GA17655@thorin>
	<20080208145236.GA19517@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080208145236.GA19517@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Thomas Wendt <thoemy@gmail.com>, Sam Morris <sam@robots.org.uk>,
	Jan Nieuwenhuizen <janneke@gnu.org>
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
X-List-Received-Date: Sat, 09 Feb 2008 10:50:37 -0000

On Fri, Feb 08, 2008 at 03:52:37PM +0100, Robert Millan wrote:
> 
> 	* disk/lvm.c [GRUB_UTIL] (grub_lvm_memberlist): New function.  Construct
> 	and return a grub_diskmemberlist_t composed of LVM physical volumes.
> 	[GRUB_UTIL] (grub_lvm_dev): Add `memberlist' member.
> 
> 	* disk/raid.c [GRUB_UTIL] (grub_raid_memberlist): New function.  Construct
> 	and return a grub_diskmemberlist_t composed of physical array members.
> 	[GRUB_UTIL] (grub_raid_dev): Add `memberlist' member.
> 
> 	* include/grub/disk.h [GRUB_UTIL] (grub_disk_memberlist): New struct
> 	prototype.
> 	[GRUB_UTIL] (struct grub_disk_dev): Add `memberlist' function pointer.
> 	[GRUB_UTIL] (struct grub_disk_memberlist): New struct declaration.
> 	[GRUB_UTIL] (grub_disk_memberlist_t): New typedef.
> 
> 	* util/grub-probe.c (probe): Move partmap probing code from here ...
> 	(probe_partmap): ... to here.
> 	(probe): Use probe_partmap() once for the disk we're probing, and
> 	additionally, when such disk contains a memberlist() struct member,
> 	once for each disk that is contained in the structure returned by
> 	memberlist().

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


