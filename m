Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVtKl-0000P3-Qe
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 14:59:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVtKk-0000O0-Fp
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:59:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVtKj-0000Ml-52
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:59:22 -0500
Received: from [199.232.76.173] (port=53376 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVtKi-0000Me-Sq
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:59:20 -0500
Received: from aybabtu.com ([69.60.117.155]:41480)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVtKi-00079P-AH
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:59:20 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVtFW-0005ru-8G
	for grub-devel@gnu.org; Sat, 07 Feb 2009 20:53:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVtKE-0000Wt-0J
	for grub-devel@gnu.org; Sat, 07 Feb 2009 20:58:50 +0100
Date: Sat, 7 Feb 2009 20:58:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207195849.GE988@thorin>
References: <87k5c9h7dq.fsf@jidanni.org> <87wsdmu2bx.fsf_-_@jidanni.org>
	<1230364105.2633.61.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1230364105.2633.61.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub-install message should mention --recheck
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
X-List-Received-Date: Sat, 07 Feb 2009 19:59:22 -0000

On Sat, Dec 27, 2008 at 02:48:25AM -0500, Pavel Roskin wrote:
> Actually, grub-install should not dump the whole device.map to the
> screen.  It should only show the entries that it actually used during
> the installation.  If no device.map entries were used (which is true in
> 99% cases, I guess), there should be no message at all.

Is it 99, or 100% ?  I think the only case we have left is when user does:

  grub-install "(hd0)"

instead of:

  grub-install /dev/sda

and IMHO we should deprecate this syntax so users will stop assuming GRUB
will guess "(hd0)" as the first BIOS drive.

However, I think disk/host.c still needs device.map only to know which
devices have to be registered.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


