Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItdNK-00050t-00
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 01:11:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItdNH-00050W-3z
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:11:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItdNB-0004zy-KQ
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:11:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItdNB-0004zt-CL
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:11:13 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ItdN8-0006O0-R3
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:11:13 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ItdN2-0005CM-Od
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:11:05 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ItdMn-0005ZH-47
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:10:49 +0100
Date: Sun, 18 Nov 2007 07:10:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118061049.GA21367@thorin>
References: <460f92b70711060924qa5c9ea2tdb9c5a8240f64ba1@mail.gmail.com>
	<20071107202443.GD10337@thorin>
	<460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
	<20071108211930.GA4405@thorin> <871waygjee.fsf@xs4all.nl>
	<460f92b70711110447i6f43d50n5176bbc92d08c601@mail.gmail.com>
	<20071118060259.GA20719@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071118060259.GA20719@thorin>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-setup: error: Non-sector-aligned data is found in the core
	file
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
X-List-Received-Date: Sun, 18 Nov 2007 06:11:19 -0000

On Sun, Nov 18, 2007 at 07:02:59AM +0100, Robert Millan wrote:
> 
> My idea is to allow grub-mkimage to include an image (at least one) with
> arbitrary content, which will later be dumped in memory.  Then make sure
> the runtime module loader won't attempt to treat it as a module, and find
> a way to locate it in memory.

I forgot to mention that the image ought to be wrapped in some way, to prevent
breakage in case it contains something deceitful, like an ELF image.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


