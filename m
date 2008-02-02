Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLLPg-0003kc-7h
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 11:40:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLLPe-0003kU-II
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:40:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLLPc-0003jx-US
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:40:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLLPc-0003js-Rw
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:40:16 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLLPc-0003XN-FX
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:40:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLLPH-0002R9-7h
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:39:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLLMz-0006VI-DA
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:37:33 +0100
Date: Sat, 2 Feb 2008 17:37:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080202163733.GC24700@thorin>
References: <20080201195838.GA28745@thorin>
	<200802021314.45401.okuji@enbug.org>
	<200802021320.04918.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200802021320.04918.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: read_config_file() is missleading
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
X-List-Received-Date: Sat, 02 Feb 2008 16:40:18 -0000

On Sat, Feb 02, 2008 at 01:20:04PM +0100, Yoshinori K. Okuji wrote:
> 
> I was mistaken. It really depends on the meaning of "execute". For me, 
> executing a menu means analyzing the menu structure, displaying it, 
> controlling user inputs, and so on. read_menu_config does not execute a menu 
> in this sense.
> 
> But, of course, it executes commands in a config file.

Still, "read" is missleading, as it does more than reading.  If you add
"echo foo" to grub.cfg, this function will print "foo".

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


