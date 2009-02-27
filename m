Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdAF4-0005dE-4Y
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 16:27:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdAF2-0005bT-Tp
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:27:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdAF1-0005ZI-FR
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:27:32 -0500
Received: from [199.232.76.173] (port=41509 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdAF1-0005ZC-8A
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:27:31 -0500
Received: from aybabtu.com ([69.60.117.155]:41592)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LdAF0-0005a2-Sy
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:27:31 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LdA7t-0006pN-Cx
	for grub-devel@gnu.org; Fri, 27 Feb 2009 22:20:09 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LdAEy-00009n-JT
	for grub-devel@gnu.org; Fri, 27 Feb 2009 22:27:28 +0100
Date: Fri, 27 Feb 2009 22:27:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090227212728.GL31629@thorin>
References: <49A26517.5050106@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49A26517.5050106@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Minor leak in scsi.c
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
X-List-Received-Date: Fri, 27 Feb 2009 21:27:33 -0000

On Mon, Feb 23, 2009 at 09:57:59AM +0100, phcoder wrote:
> Hello. Here is a fix for a leak I found when debugging grub-emu with  
> valgrind

Committed, thanks.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


