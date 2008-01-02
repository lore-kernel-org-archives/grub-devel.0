Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JABTC-0003Kq-GD
	for mharc-grub-devel@gnu.org; Wed, 02 Jan 2008 16:49:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JABTA-0003Hf-86
	for grub-devel@gnu.org; Wed, 02 Jan 2008 16:49:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JABT8-0003FH-Cp
	for grub-devel@gnu.org; Wed, 02 Jan 2008 16:49:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JABT7-0003Eu-TY
	for grub-devel@gnu.org; Wed, 02 Jan 2008 16:49:45 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JABT7-0008Vz-Ig
	for grub-devel@gnu.org; Wed, 02 Jan 2008 16:49:45 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JABSu-0005W1-Mg
	for grub-devel@gnu.org; Wed, 02 Jan 2008 22:49:38 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JABRv-0001gA-3P
	for grub-devel@gnu.org; Wed, 02 Jan 2008 22:48:31 +0100
Date: Wed, 2 Jan 2008 22:48:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080102214831.GA6322@thorin>
References: <20080101124728.GA30417@thorin> <477A3CCA.4090908@nic.fi>
	<20080101134026.GA32057@thorin> <477A456B.2010209@nic.fi>
	<20080101144530.GA11162@thorin> <20080101173806.GA3440@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080101173806.GA3440@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] allow user-configurable menucolor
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
X-List-Received-Date: Wed, 02 Jan 2008 21:49:48 -0000

On Tue, Jan 01, 2008 at 06:38:06PM +0100, Robert Millan wrote:
> 
> `color' command is necessary to propagate user setting from environment
> variables to the internal color of our current terminal.

Vesa suggested (on IRC) to use write hooks (grub_env_write_hook_t) in
variables to avoid this.  I tend to agree.  What do others think?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


