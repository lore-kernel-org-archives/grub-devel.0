Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiUML-0002oL-Hf
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 09:24:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiUMK-0002o3-Li
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:24:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiUMG-0002ko-8u
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:24:48 -0400
Received: from [199.232.76.173] (port=53759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiUMG-0002kk-55
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:24:44 -0400
Received: from aybabtu.com ([69.60.117.155]:35735)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiUME-0007xF-3H
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:24:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiU9T-0003VQ-T1
	for grub-devel@gnu.org; Wed, 24 Sep 2008 15:11:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiUK8-000606-5R
	for grub-devel@gnu.org; Wed, 24 Sep 2008 15:22:32 +0200
Date: Wed, 24 Sep 2008 15:22:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924132232.GA22832@thorin>
References: <48C01D0C.1000300@nic.fi> <1220550619.18782.33.camel@fz.local>
	<20080904194559.GG9133@thorin>
	<1221501383.4278.2.camel@fz.local> <48CEA5EB.4000304@nic.fi>
	<20080917135632.GA23010@thorin> <48D114D0.8040509@nic.fi>
	<1221665040.4339.1.camel@fz.local> <20080924094951.GB6973@thorin>
	<1222254243.4289.0.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1222254243.4289.0.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Wed, 24 Sep 2008 13:24:48 -0000

On Wed, Sep 24, 2008 at 01:04:03PM +0200, Felix Zielcke wrote:
> 	* util/update-grub_lib.in: Make it a stub to `grub-mkconfigig_lib.in'.

Typo (mkconfigig).

>      -y)
>          echo "$0: warning: Ignoring -y option (no longer needed)." >&2

This option was for compatibility with Debian's update-grub, it's not
needed in grub-mkconfig.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


