Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4LOj-0006qq-Pl
	for mharc-grub-devel@gnu.org; Wed, 13 May 2009 16:49:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4LOh-0006pT-SI
	for grub-devel@gnu.org; Wed, 13 May 2009 16:49:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4LOd-0006mY-E4
	for grub-devel@gnu.org; Wed, 13 May 2009 16:49:51 -0400
Received: from [199.232.76.173] (port=40006 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4LOd-0006mV-9s
	for grub-devel@gnu.org; Wed, 13 May 2009 16:49:47 -0400
Received: from aybabtu.com ([69.60.117.155]:44208)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M4LOc-0006Sq-LU
	for grub-devel@gnu.org; Wed, 13 May 2009 16:49:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M4LAE-0001SJ-76
	for grub-devel@gnu.org; Wed, 13 May 2009 22:34:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M4LOL-00039T-TX
	for grub-devel@gnu.org; Wed, 13 May 2009 22:49:29 +0200
Date: Wed, 13 May 2009 22:49:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090513204929.GB12098@thorin>
References: <49E4C9EE.1030507@gmail.com>
	<cone.1239744501.891500.3361.1000@toolshiner.phx1.kidfixit.com>
	<20090502114515.GF28362@thorin>
	<cone.1241301887.843802.17161.1000@toolshiner.phx1.kidfixit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cone.1241301887.843802.17161.1000@toolshiner.phx1.kidfixit.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Kexec loading grub2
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
X-List-Received-Date: Wed, 13 May 2009 20:49:52 -0000

On Sat, May 02, 2009 at 03:04:47PM -0700, Joey Korkames wrote:
>> If you use 0x100000, though, the Linux loader will probably stop working.
>
> I'm not too worried about breaking the linux loader since kexec can load 
> linux directly...as long as it can load some other OS's (multiboot - 
> kexec can only multiboot Xen, *BSD)
> or chainloader, I'll be happy.

Our multiboot loader is very flexible, it can load _anywhere_, including
its own heap, stack, code or data segments.  However, not all payloads are
prepared to accept any load address.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


