Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBsFE-0007ki-Fw
	for mharc-grub-devel@gnu.org; Thu, 26 Jun 2008 10:14:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBsFD-0007kd-5f
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:14:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBsFA-0007gn-Eh
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:14:38 -0400
Received: from [199.232.76.173] (port=47237 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBsFA-0007gf-AT
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:14:36 -0400
Received: from aybabtu.com ([69.60.117.155]:34925)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KBsF9-0007sA-ST
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:14:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KBsBx-0002IA-DF
	for grub-devel@gnu.org; Thu, 26 Jun 2008 16:11:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KBsEV-00023B-0B
	for grub-devel@gnu.org; Thu, 26 Jun 2008 16:13:55 +0200
Date: Thu, 26 Jun 2008 16:13:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080626141354.GC7511@thorin>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: macbook keyboard workaround (Re: [PATCH] Loading windows in macbook)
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
X-List-Received-Date: Thu, 26 Jun 2008 14:14:39 -0000

On Wed, Jun 25, 2008 at 04:11:18AM +0800, Bean wrote:
> Hi,
> 
> This patch fix two problem that can cause problem for grub-pc in macbook.

Somewhat unrelated but, it just made me remember:

I received reports that performing the keyboard workaround for macbook
twice would hang GRUB.  This is typically done when chain-loading GRUB 2
core.img from GRUB Legacy.

Does this sound plausible?  Is the workaround in GRUB 2 meant to support
system states in which it has already been performed?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


