Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NTFRG-0000uJ-UH
	for mharc-grub-devel@gnu.org; Fri, 08 Jan 2010 09:03:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NTFRD-0000qz-1V
	for grub-devel@gnu.org; Fri, 08 Jan 2010 09:03:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NTFR5-0000jr-SD
	for grub-devel@gnu.org; Fri, 08 Jan 2010 09:03:37 -0500
Received: from [199.232.76.173] (port=40178 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NTFR4-0000jA-Nb
	for grub-devel@gnu.org; Fri, 08 Jan 2010 09:03:30 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44422 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NTFR4-0006ql-5Y
	for grub-devel@gnu.org; Fri, 08 Jan 2010 09:03:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NTFR0-000468-EH
	for grub-devel@gnu.org; Fri, 08 Jan 2010 15:03:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NTF2U-0001Fk-1o
	for grub-devel@gnu.org; Fri, 08 Jan 2010 14:38:06 +0100
Date: Fri, 8 Jan 2010 14:38:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100108133805.GA4808@thorin>
References: <4B38ACD2.8030507@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B38ACD2.8030507@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Search hinting support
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
X-List-Received-Date: Fri, 08 Jan 2010 14:03:39 -0000

On Mon, Dec 28, 2009 at 02:04:18PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> -			   "NAME [VARIABLE]",
> +			   "NAME [VARIABLE] [HINTS]",

I think this can be done without an additional interface: root variable
already has the desired information.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


