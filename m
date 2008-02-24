Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTImi-0003N8-38
	for mharc-grub-devel@gnu.org; Sun, 24 Feb 2008 10:29:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTImg-0003MY-Hr
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:28:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTIme-0003Lk-Nr
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:28:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTIme-0003Lg-Eu
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:28:56 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JTIme-0008HD-1Y
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:28:56 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JTIkQ-0004hu-8U
	for grub-devel@gnu.org; Sun, 24 Feb 2008 16:26:38 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JTIhY-0006pC-7Q
	for grub-devel@gnu.org; Sun, 24 Feb 2008 16:23:40 +0100
Date: Sun, 24 Feb 2008 16:23:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080224152340.GC25984@thorin>
References: <47B19C57.9020902@leat.rub.de> <20080213154224.GB30040@thorin>
	<47B32029.200@leat.rub.de> <20080213193534.GA28711@thorin>
	<47B3FCEC.6020107@leat.rub.de> <20080217134219.GB15576@thorin>
	<47BEDCE2.3000301@leat.rub.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47BEDCE2.3000301@leat.rub.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [NEW PATCH] Add option to grub-probe to accept system devices
	as arguments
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
X-List-Received-Date: Sun, 24 Feb 2008 15:28:59 -0000

On Fri, Feb 22, 2008 at 03:32:02PM +0100, Fabian Greffrath wrote:
>  However, grub-probe crashes with a double free error message if run with 
> the -d option. I am somehow stuck in this situation, can you please help me?

Is this solved now?  If not, you could send a gdb backtrace to give us an idea
on what's wrong.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


