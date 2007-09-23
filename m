Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IZRyR-0007BQ-P5
	for mharc-grub-devel@gnu.org; Sun, 23 Sep 2007 09:58:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IZRyQ-0007AW-6G
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:58:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IZRyO-000791-Oa
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:58:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IZRyO-00078x-Jl
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:58:12 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IZRyO-0007MW-5S
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:58:12 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IZRyN-0006P0-1o
	for grub-devel@gnu.org; Sun, 23 Sep 2007 15:58:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IZRy7-0004H1-Ez
	for grub-devel@gnu.org; Sun, 23 Sep 2007 15:57:55 +0200
Date: Sun, 23 Sep 2007 15:57:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070923135755.GB12258@thorin>
References: <47281e410709170723y490b53abm737fdc1e486b2227@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <47281e410709170723y490b53abm737fdc1e486b2227@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: Grub2 on a Macbook.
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
X-List-Received-Date: Sun, 23 Sep 2007 13:58:14 -0000

On Mon, Sep 17, 2007 at 03:23:09PM +0100, Eoin Hennessy wrote:
> Hello all,
> 
> I've been taking a look at grub2 on an EFI Apple Macbook. I've
> installed a build from CVS HEAD and I can chainload grub.efi via the
> rEFIt loader. When grub loads I'm seeing the 'grub rescue>' command
> prompt. As a test, I'd like to chainload OSX's boot.efi using the
> 'chainloader' command listed at [0] but the command is reported as
> 'unknown'. I've also tried the instructions at [1] but it allooks like
> grub.cfg is being ignored. Perhaps someone could point me in the right
> direction.

Booting MacOS is not yet supported AFAIK

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


