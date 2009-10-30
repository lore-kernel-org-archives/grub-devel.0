Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3wPz-0002Qt-Ok
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 14:41:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3wPx-0002Mt-6I
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:41:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3wPs-0002JE-If
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:41:44 -0400
Received: from [199.232.76.173] (port=60429 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3wPs-0002J1-Ed
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:41:40 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47157 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3wPs-0002cS-0a
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:41:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3wPj-0002cx-6d
	for grub-devel@gnu.org; Fri, 30 Oct 2009 19:41:33 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3wPg-0002y7-HM
	for grub-devel@gnu.org; Fri, 30 Oct 2009 19:41:28 +0100
Date: Fri, 30 Oct 2009 19:41:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091030184128.GA11320@thorin>
References: <20091029202000.61a00e31@shiva.selfip.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091029202000.61a00e31@shiva.selfip.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: success booting hdt.c32 module with memdisk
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
X-List-Received-Date: Fri, 30 Oct 2009 18:41:45 -0000

On Thu, Oct 29, 2009 at 08:20:00PM +0530, J. Bakshi wrote:
> 
> Though it would be nice to see grub's power to directly load syslinux module like this one :-)

If this module is free software, we can adjust it to support a true boot
standard like Multiboot.  Then HDT would be useful in other setups (e.g.
GRUB Legacy or coreboot).

I think a patch that adds Multiboot support to HDT would be more useful
than another standalone loader.

(but failing that, we could have yet another loader, of course)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


