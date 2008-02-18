Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQz8A-0003qe-EP
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2008 01:05:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQz88-0003qL-3v
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:05:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQz86-0003q9-FQ
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:05:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQz86-0003q6-8n
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:05:30 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JQz85-00040h-U4
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:05:30 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JQz82-0004fr-9m
	for grub-devel@gnu.org; Mon, 18 Feb 2008 07:05:28 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JQz65-0007HL-QH
	for grub-devel@gnu.org; Mon, 18 Feb 2008 07:03:25 +0100
Date: Mon, 18 Feb 2008 07:03:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080218060325.GA27858@thorin>
References: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Journal support for ext2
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
X-List-Received-Date: Mon, 18 Feb 2008 06:05:32 -0000

On Mon, Feb 18, 2008 at 03:07:54AM +0800, Bean wrote:
> Hi,
> 
> This patch extends fshelp for general journal handling, it also
> implement journaling for ext2 file system.

In which situations is this needed, reading writing or both?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


