Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMOaP-0004Xn-Bs
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 09:15:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMOaO-0004WD-0t
	for grub-devel@gnu.org; Tue, 05 Feb 2008 09:15:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMOaL-0004VN-Mi
	for grub-devel@gnu.org; Tue, 05 Feb 2008 09:15:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMOaL-0004VK-Jv
	for grub-devel@gnu.org; Tue, 05 Feb 2008 09:15:41 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMOaL-0005wR-C6
	for grub-devel@gnu.org; Tue, 05 Feb 2008 09:15:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMOaK-0008F3-1T
	for grub-devel@gnu.org; Tue, 05 Feb 2008 15:15:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMOYl-0006we-QA
	for grub-devel@gnu.org; Tue, 05 Feb 2008 15:14:03 +0100
Date: Tue, 5 Feb 2008 15:14:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080205141403.GA26667@thorin>
References: <a3e372390802050426l2a98d26bjaaaa04df5b866c2d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a3e372390802050426l2a98d26bjaaaa04df5b866c2d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Testing Grub2 on EFI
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
X-List-Received-Date: Tue, 05 Feb 2008 14:15:44 -0000

On Tue, Feb 05, 2008 at 05:56:37PM +0530, G vijaya Bhaskar Muppana wrote:
> Hi,
> 
> I am new to firmware world. I am trying to load Linux using Grub2 on EFI. I
> am trying this on my desktop with intel dual core processor (It's not a Mac
> machine). I have created a DUET USB for EFI environment.  When I try to
> boot with grub, it is failing to find the device name and unable to set the
> prefix. Consequently, it is failing to load  "normal.mod".
> 
> Please share your experiences, if any of you tried to use grub on EFI
> through USB.

Did you try if USB boot works via bootcamp?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


