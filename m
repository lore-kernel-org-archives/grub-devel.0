Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiXPV-0001Ny-Dx
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 12:40:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiXPR-0001JA-Kv
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:40:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiXPO-0001Gs-T6
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:40:12 -0400
Received: from [199.232.76.173] (port=58209 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiXPO-0001GT-J4
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:40:10 -0400
Received: from aybabtu.com ([69.60.117.155]:51872)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiXPO-0001z9-7o
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:40:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiXCy-000475-94
	for grub-devel@gnu.org; Wed, 24 Sep 2008 18:27:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiXNg-0000xy-Ok
	for grub-devel@gnu.org; Wed, 24 Sep 2008 18:38:24 +0200
Date: Wed, 24 Sep 2008 18:38:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924163824.GC31610@thorin>
References: <20080924162347.GA20309@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080924162347.GA20309@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Unusued variables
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
X-List-Received-Date: Wed, 24 Sep 2008 16:40:14 -0000

On Wed, Sep 24, 2008 at 06:23:47PM +0200, Carles Pina i Estany wrote:
> 
> Hello,
> 
> This is not my "scope" (I mean, not my code) (so sorry if this was on
> purpose or a warning in my gcc for some reason, etc.):

Such janitor work is very welcome!  Feel free to cleanup things anytime ;-)

> 2008-09-24 Carles Pina i Estany <carles@pina.cat>
> 
> 	* disk/dmraid_nvidia.c (grub_dmraid_nv_detect): Fix `unused parameter'
> 	warning.
> 	* commands/i386/pc/pxecmd.c (dmraid_nvidia): Likewise.

Committed, thanks.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


