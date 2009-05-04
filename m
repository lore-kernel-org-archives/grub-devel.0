Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M10ni-0007Fl-3l
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 12:13:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M10nf-0007FX-VG
	for grub-devel@gnu.org; Mon, 04 May 2009 12:13:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M10nb-0007DB-6E
	for grub-devel@gnu.org; Mon, 04 May 2009 12:13:51 -0400
Received: from [199.232.76.173] (port=55955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M10na-0007D4-Ve
	for grub-devel@gnu.org; Mon, 04 May 2009 12:13:47 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43276)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M10na-0002Q2-QV
	for grub-devel@gnu.org; Mon, 04 May 2009 12:13:46 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1M10na-0008VG-7E
	for grub-devel@gnu.org; Mon, 04 May 2009 12:13:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1M10a7-00086f-6l; Mon, 04 May 2009 17:59:51 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1M10nX-0004R3-KG; Mon, 04 May 2009 18:13:43 +0200
Date: Mon, 4 May 2009 18:13:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504161343.GB15112@thorin>
References: <1241360042-19913-1-git-send-email-madduck@madduck.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1241360042-19913-1-git-send-email-madduck@madduck.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: "martin f. krafft" <madduck@madduck.net>
Subject: Re: [PATCH] add disk name to scanning debug output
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
X-List-Received-Date: Mon, 04 May 2009 16:13:52 -0000

On Sun, May 03, 2009 at 04:14:02PM +0200, martin f. krafft wrote:
> Signed-off-by: martin f. krafft <madduck@madduck.net>
> ---
>  disk/raid.c |    2 +-
>  1 files changed, 1 insertions(+), 1 deletions(-)
> 
> diff --git a/disk/raid.c b/disk/raid.c
> index 2b3130b..8b026cd 100644
> --- a/disk/raid.c
> +++ b/disk/raid.c
> @@ -598,7 +598,7 @@ grub_raid_scan_device (int head_only)
>        struct grub_raid_array array;
>        struct grub_raid *p;
>  
> -      grub_dprintf ("raid", "Scanning for RAID devices\n");
> +      grub_dprintf ("raid", "Scanning for RAID devices on disk %s\n", name);
>  
>        disk = grub_disk_open (name);
>        if (!disk)

Committed, thanks.

Btw next time please include a ChangeLog entry (and make it an inline
attachment).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


