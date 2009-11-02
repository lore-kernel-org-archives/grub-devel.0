Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4xKN-0006ua-06
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 08:52:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4xKL-0006tz-Gl
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:52:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4xKI-0006t0-06
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:52:09 -0500
Received: from [199.232.76.173] (port=51317 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4xKH-0006sw-G2
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:52:05 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52473 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4xKG-0004tt-V9
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:52:05 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xKB-0007lu-PI
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:52:00 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xKE-00023l-PI
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:52:02 +0100
Date: Mon, 2 Nov 2009 14:52:02 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102135202.GD7765@thorin>
References: <20091102023334.GD4557@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091102023334.GD4557@const.famille.thibault.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix GNU/Hurd partition number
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
X-List-Received-Date: Mon, 02 Nov 2009 13:52:10 -0000

On Mon, Nov 02, 2009 at 03:33:34AM +0100, Samuel Thibault wrote:
> Hello,
> 
> This patch fixes partition number translation on GNU/Hurd.
> 
> Samuel

> 2009-11-02  Samuel Thibault  <samuel.thibault@ens-lyon.org>
> 
> 	* util/hostdisk.c (grub_util_biosdisk_get_grub_dev): Subtract 1 from
> 	GNU partition number to get internal grub DOS partition number.

Are you sure this is needed?  We use the same numbering scheme as GNU/Hurd.

(hd0,1) means first partition, so does /dev/hd0s1.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


