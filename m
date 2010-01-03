Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NRTel-0008CE-3J
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2010 11:50:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NRTei-0008Br-Tz
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:50:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NRTed-0008BB-UN
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:50:16 -0500
Received: from [199.232.76.173] (port=45187 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NRTed-0008B8-Oc
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:50:11 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:49018 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NRTec-0002CA-SI
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:50:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NRTeb-0002H1-59
	for grub-devel@gnu.org; Sun, 03 Jan 2010 17:50:09 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NRTea-0005SR-GN
	for grub-devel@gnu.org; Sun, 03 Jan 2010 17:50:08 +0100
Date: Sun, 3 Jan 2010 17:50:08 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100103165008.GG27698@thorin>
References: <4B3B6B2D.70503@labri.fr> <20100101120336.GI3692@thorin>
	<4B3F52C1.6030201@labri.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B3F52C1.6030201@labri.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Config file generation failure on Linux (gettext.sh)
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
X-List-Received-Date: Sun, 03 Jan 2010 16:50:17 -0000

On Sat, Jan 02, 2010 at 03:05:53PM +0100, Grégoire Sutre wrote:
> You mean with an AC_PATH_PROG(GETTEXTBIN, gettext, echo) and substitute  
> GETTEXTBIN in 10_linux?

Yes.

> But, in order to have a robust configuration script, it would still be  
> desirable to check in 10_linux whether @GETTEXTBIN@ exists and revert to  
> echo otherwise, wouldn't it?

As long as the script complains appropiately and exits non-zero if gettext
was installed, I would consider it robust (keep in mind grub.cfg isn't
touched at all unless all sub-scripts exit succesfuly).

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


