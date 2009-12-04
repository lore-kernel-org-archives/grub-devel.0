Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGaYh-0003Lx-2f
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 10:59:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGaYe-0003J8-JO
	for grub-devel@gnu.org; Fri, 04 Dec 2009 10:59:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGaYa-0003D7-Ui
	for grub-devel@gnu.org; Fri, 04 Dec 2009 10:59:00 -0500
Received: from [199.232.76.173] (port=52733 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGaYa-0003Ct-Mv
	for grub-devel@gnu.org; Fri, 04 Dec 2009 10:58:56 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40955 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGaYa-0000h6-DC
	for grub-devel@gnu.org; Fri, 04 Dec 2009 10:58:56 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGaYX-0002tI-Sq
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:58:54 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGaYX-00083H-9I
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:58:53 +0100
Date: Fri, 4 Dec 2009 16:58:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091204155853.GA30900@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: mips/*/time.h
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
X-List-Received-Date: Fri, 04 Dec 2009 15:59:01 -0000


Hi,

In mips branch grub_cpu_idle() is provided by grub/mips/yeeloong/time.h
and grub/mips/qemu-mips/time.h, but there's no grub/mips/time.h.

This breaks mipsel-emu port, which lacks this definition.  Why not merge
mips/yeeloong/time.h and mips/qemu-mips/time.h into mips/time.h ?  Both
files are identical.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


