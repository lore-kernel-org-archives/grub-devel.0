Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KchTz-00041F-AE
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 10:12:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KchTy-00040k-1t
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:12:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KchTu-0003yT-IM
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:12:45 -0400
Received: from [199.232.76.173] (port=35585 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KchTu-0003yI-8U
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:12:42 -0400
Received: from aybabtu.com ([69.60.117.155]:35241)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KchTt-0000jA-GA
	for grub-devel@gnu.org; Mon, 08 Sep 2008 10:12:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KchJ5-0000Yj-Sq
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:01:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KchSM-000609-Kl
	for grub-devel@gnu.org; Mon, 08 Sep 2008 16:11:06 +0200
Date: Mon, 8 Sep 2008 16:11:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080908141106.GA22963@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [RFC] halt --no-apm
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
X-List-Received-Date: Mon, 08 Sep 2008 14:12:46 -0000


Hi,

I'm confused as to what "halt --no-apm" could be useful for.  The code in
startup.S seems to check for APM before using it.  Is there any reason why
users would want an infin loop even when power-off is possible?

Unfortunately it makes grub_halt() and all the code surrounding it less
portable, and for example it prevents unification of grub-emu declarations
in *.rmk.

If we really want to support "halt" as a command to bring GRUB to infin
loop, why not make this generic and support the same on all implementations
of grub_halt() ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


