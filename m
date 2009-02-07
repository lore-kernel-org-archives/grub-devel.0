Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVt1f-0006Ay-KV
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 14:39:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVt1d-0006At-C9
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:39:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVt1c-0006Ah-14
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:39:36 -0500
Received: from [199.232.76.173] (port=53240 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVt1b-0006Ae-S4
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:39:35 -0500
Received: from aybabtu.com ([69.60.117.155]:46190)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVt1b-0005Ew-Fx
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:39:35 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVswP-0005qg-Qw
	for grub-devel@gnu.org; Sat, 07 Feb 2009 20:34:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVt17-0000Mn-3J
	for grub-devel@gnu.org; Sat, 07 Feb 2009 20:39:05 +0100
Date: Sat, 7 Feb 2009 20:39:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207193905.GB988@thorin>
References: <20081214011222.GD25952@thorin>
	<163071.88883.qm@web42108.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <163071.88883.qm@web42108.mail.mud.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: stat for FreeBSD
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
X-List-Received-Date: Sat, 07 Feb 2009 19:39:38 -0000

On Mon, Dec 15, 2008 at 09:24:41AM -0800, Andrey Shuvikov wrote:
> I don't have much experience developing under FreeBSD but this call taken from the fdisk source code seems to work (see attachment also):
> 
> error = ioctl(fd, DIOCGMEDIASIZE, &size);

This seems fine.  Could you provide a tested patch?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


