Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4mA4-0002wC-Lb
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 20:20:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4mA2-0002vJ-Cq
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4m9z-0002uN-Ow
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:56 -0400
Received: from [199.232.76.173] (port=57801 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4m9z-0002uK-Ee
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:55 -0400
Received: from aybabtu.com ([69.60.117.155]:55436)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K4m9z-0000nC-48
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:55 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K4m8m-0006Tt-JG
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:18:41 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K4lW7-00028X-Ls
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:38:43 +0200
Date: Sat, 7 Jun 2008 01:38:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080606233843.GB7956@thorin>
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1212792832.1893.17.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sat, 07 Jun 2008 00:19:58 -0000

On Fri, Jun 06, 2008 at 06:53:52PM -0400, Pavel Roskin wrote:
> On Fri, 2008-06-06 at 17:56 +0200, Robert Millan wrote:
> > Committed.
> 
> I believe it's wrong.

You mean that the lines I removed were wrong, or that my commit is wrong?

I thought you agreed that those lines were bogus.  If not, then we'd have
to figure out why sector 0 of the partition can be accessed directly via
hexdump.

> By the way, the current GRUB just failed to install on my test system.
> After I rebooted it, GRUB hung on startup after showing "GRUB".

Please run a regression test, if you can.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


