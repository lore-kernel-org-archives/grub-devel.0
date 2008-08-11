Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSe3K-0008VH-4J
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 16:31:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSe3H-0008R7-WE
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:31:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSe3F-0008N1-UF
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:31:39 -0400
Received: from [199.232.76.173] (port=51453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSe3F-0008Ml-QX
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:31:37 -0400
Received: from aybabtu.com ([69.60.117.155]:44416)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSe3F-0001Ye-PT
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:31:37 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSdvJ-0007Bm-HJ
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:23:26 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSe24-0001o4-IZ
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:30:24 +0200
Date: Mon, 11 Aug 2008 22:30:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080811203024.GA6883@thorin>
References: <ca0f59980808100452u505cdc67x9a377929d96f3894@mail.gmail.com>
	<20080810142913.GB27953@thorin>
	<ca0f59980808100745i222f8986g1108abf770854374@mail.gmail.com>
	<ca0f59980808100849i5687027dnb108ec36e267dd0c@mail.gmail.com>
	<ca0f59980808111145m770f5eafv1eb316944ac1c645@mail.gmail.com>
	<ca0f59980808111313r39eb54dx4c85071c751840ee@mail.gmail.com>
	<ca0f59980808111324u1932c3b5y533b77381d331463@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808111324u1932c3b5y533b77381d331463@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Split of raid scan code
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
X-List-Received-Date: Mon, 11 Aug 2008 20:31:40 -0000

On Tue, Aug 12, 2008 at 04:24:26AM +0800, Bean wrote:
> -	disk/lvm.c disk/raid.c grub_probe_init.c
> +	disk/lvm.c disk/raid.c disk/mdraid_linux.c grub_probe_init.c

Hi,

I haven't tried, but I think this module split would break grub-install &
update-grub.  Please check those out before committing!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


