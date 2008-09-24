Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiRYy-0003tS-7n
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 06:25:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiRYw-0003ry-9n
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:25:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiRYu-0003qg-Iq
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:25:37 -0400
Received: from [199.232.76.173] (port=59287 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiRYu-0003qV-Cq
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:25:36 -0400
Received: from aybabtu.com ([69.60.117.155]:54684)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiRYu-0005mv-1R
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:25:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiRMU-00034Q-Bt
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:12:48 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiRWy-0002AR-3I
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:23:36 +0200
Date: Wed, 24 Sep 2008 12:23:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924102336.GI6973@thorin>
References: <20080824130216.GA5808@pina.cat> <20080824142944.GA9470@pina.cat>
	<48B187B4.4000302@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48B187B4.4000302@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Correcting GRUB_CONSOLE_KEY_NPAGE/PPAGE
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
X-List-Received-Date: Wed, 24 Sep 2008 10:25:38 -0000

On Sun, Aug 24, 2008 at 07:09:24PM +0300, Vesa Jääskeläinen wrote:
> 
> Sounds fine. Why do we have same thing with TERM and CONSOLE?

TERM is for GRUB's internal, arch-independant, key codes.  CONSOLE is for
key codes as provided by i386-pc BIOS.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


