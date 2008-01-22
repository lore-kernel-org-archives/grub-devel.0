Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHPNb-0005Ug-E5
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 15:05:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHPNZ-0005SS-T4
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:05:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHPNZ-0005RC-16
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:05:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHPNY-0005Qv-Ra
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:05:52 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHPNY-0007zJ-D1
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:05:52 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHPNX-0003G2-Fe
	for grub-devel@gnu.org; Tue, 22 Jan 2008 21:05:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHPM6-0005n1-Sz
	for grub-devel@gnu.org; Tue, 22 Jan 2008 21:04:22 +0100
Date: Tue, 22 Jan 2008 21:04:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080122200422.GC21526@thorin>
References: <20080119170105.GJ1341@kirkkit.kollasch.net>
	<fmtfdf$ano$1@ger.gmane.org>
	<ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: UFS (FFS) support seems broken in grub2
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
X-List-Received-Date: Tue, 22 Jan 2008 20:05:54 -0000

On Wed, Jan 23, 2008 at 02:58:02AM +0800, Bean wrote:
> This patch should fix the problem.

Nice!

> -grub_ufs_label (grub_device_t device __attribute ((unused)),
> -		char **label __attribute ((unused)))
> +grub_ufs_label (grub_device_t device,char **label)

Please add a space after the comma ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


