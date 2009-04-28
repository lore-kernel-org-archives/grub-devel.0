Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lygke-0004fy-3Q
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2009 02:25:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lygkc-0004e4-1w
	for grub-devel@gnu.org; Tue, 28 Apr 2009 02:25:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LygkX-0004cI-F0
	for grub-devel@gnu.org; Tue, 28 Apr 2009 02:25:05 -0400
Received: from [199.232.76.173] (port=57713 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LygkX-0004cF-9b
	for grub-devel@gnu.org; Tue, 28 Apr 2009 02:25:01 -0400
Received: from c60.cesmail.net ([216.154.195.49]:40381)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LygkW-0001Vs-MO
	for grub-devel@gnu.org; Tue, 28 Apr 2009 02:25:01 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 28 Apr 2009 02:24:59 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id A4F4A34C6A
	for <grub-devel@gnu.org>; Tue, 28 Apr 2009 02:22:50 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1240531791.4507.236.camel@ezra>
References: <1240531791.4507.236.camel@ezra>
Content-Type: text/plain
Date: Tue, 28 Apr 2009 02:24:58 -0400
Message-Id: <1240899898.24914.10.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig for combined serial and console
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
X-List-Received-Date: Tue, 28 Apr 2009 06:25:06 -0000

On Fri, 2009-04-24 at 12:09 +1200, Daniel Reurich wrote:
> Hi
> 
> I'd like to be able to define terminal --timeout=5 serial console in a
> way that grub-mkconfig will automatically set that when updating the
> grub.cfg file.
> 
> Is there an easy way to do this (and disable the use of gfxterm).

See 00_header file (it's installed to /usr/local/etc/grub.d by default).
Try variables found in that file, such as GRUB_TERMINAL_INPUT,
GRUB_TIMEOUT, GRUB_SERIAL_COMMAND and others.

-- 
Regards,
Pavel Roskin


