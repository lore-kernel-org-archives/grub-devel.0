Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNn0n-0000Qu-Si
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 05:32:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNn0l-0000Qn-S0
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:32:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNn0j-0000Qa-8D
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:32:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNn0i-0000QW-Tu
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:32:40 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNn0i-0003JD-PM
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:32:40 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNn0f-0000PS-DV
	for grub-devel@gnu.org; Sat, 09 Feb 2008 11:32:39 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNmyo-0005R2-Hh
	for grub-devel@gnu.org; Sat, 09 Feb 2008 11:30:42 +0100
Date: Sat, 9 Feb 2008 11:30:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080209103042.GB20685@thorin>
References: <20080208212900.GA30078@thorin> <20080209001716.GA19605@thorin>
	<20080209030205.GA12545@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080209030205.GA12545@nubol.oskuro.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] manpages for everything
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
X-List-Received-Date: Sat, 09 Feb 2008 10:32:44 -0000

On Sat, Feb 09, 2008 at 04:02:06AM +0100, Jordi Mallach wrote:
>   desc=`$prefix/bin/$program --help | sed -n '2s/.*-- //p'`
>   $help2man -N -i debian/mangen.inc -s 1 -S FSF -n "$desc" $prefix/bin/$program >$program.1

Do we need $desc/-n ?  It looks like a workaround for a limitation in help2man
(or for some oddness in mailutils output).

Btw, what will we need when we support l10n in those utils' --help output?  LANG=C
for English manpages, plus some logic to enable each other supported language?  Do
we have to take something into account right now?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


