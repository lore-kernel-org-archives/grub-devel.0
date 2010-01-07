Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxtM-0003x3-99
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 14:19:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxtK-0003ut-0z
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:19:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxtF-0003or-58
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:19:29 -0500
Received: from [199.232.76.173] (port=37222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxtE-0003ob-SI
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:19:24 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51766 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NSxtE-0008D5-EV
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:19:24 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxtC-00011s-Dl
	for grub-devel@gnu.org; Thu, 07 Jan 2010 20:19:22 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxtB-0003My-T7
	for grub-devel@gnu.org; Thu, 07 Jan 2010 20:19:21 +0100
Date: Thu, 7 Jan 2010 20:19:21 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107191921.GJ12029@thorin>
References: <4B2E25F6.4000900@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B2E25F6.4000900@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Move environment context handling out of kernel.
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
X-List-Received-Date: Thu, 07 Jan 2010 19:19:30 -0000

On Sun, Dec 20, 2009 at 02:26:14PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> This is a multi-part message in MIME format.
> --------------040505020001050308040003
> Content-Type: text/plain; charset=UTF-8
> Content-Transfer-Encoding: quoted-printable
> 
> Hello, all. Rescue mode doesn't need contexts so I propose to move
> context handling to normal.mod rather than have it in kernel. Saves 314
> bytes. Available in experimental

Hi,

Your attachment doesn't render well in Mutt.  I think quoted-printable
encoding messes it up.  Perhaps you could disable quoted-printable?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


