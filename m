Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9LAv-0005kq-GF
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 08:59:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9LAs-0005hJ-QY
	for grub-devel@gnu.org; Mon, 31 Dec 2007 08:59:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9LAr-0005fG-6V
	for grub-devel@gnu.org; Mon, 31 Dec 2007 08:59:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9LAr-0005f9-2D
	for grub-devel@gnu.org; Mon, 31 Dec 2007 08:59:25 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J9LAq-0001Fq-MW
	for grub-devel@gnu.org; Mon, 31 Dec 2007 08:59:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J9LAo-0000Ud-6q
	for grub-devel@gnu.org; Mon, 31 Dec 2007 14:59:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J9LAR-0004pH-5H
	for grub-devel@gnu.org; Mon, 31 Dec 2007 14:58:59 +0100
Date: Mon, 31 Dec 2007 14:58:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071231135859.GB17781@thorin>
References: <20071231025959.bl1lmk1q0wwosgg4@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071231025959.bl1lmk1q0wwosgg4@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Treating .old Linux kernels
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
X-List-Received-Date: Mon, 31 Dec 2007 13:59:27 -0000

On Mon, Dec 31, 2007 at 02:59:59AM -0500, Pavel Roskin wrote:
> Hello!
> 
> I have adjusted grub-update to pick up initrd on Fedora.  Fedora uses  
> different filenames.  The version goes before ".img", not after, e.g.  
> initrd-2.6.24-rc3.img
> 
> I'd like to get an opinion on treating old kernels.  If the kernel is  
> installed and there is already a kernel with the same version, the  
> original kernel is renamed by adding ".old" to the filename.  The old  
> initrd is not preserved.
> 
> Currently, grub-update (more specifically, util/grub.d/10_linux.in)  
> treats ".old" as part of the kernel version, so it fails to find the  
> correspondent initrd.  Therefore, an entry is created without initrd.   
> In case of Fedora, it won't boot unless the device files are present  
> on the root filesystem under /dev (they need to be copied).
> 
> I think ".old" kernels don't need to be in the menu. The existing  
> entry can be edited to use the old kernel if the new kernel fails to  
> boot.  It's not a normal situation, it's an emergence, and it's where  
> GTUB shines.  Another approach would be to use the new initrd if the  
> old initrd is not found.  Leaving things as is would be misleading,  
> because the old kernel would fail to boot on many systems, leaving a  
> wrong impression of safety.
> 
> Thus, I see such options:
> 
> 1) Don't add old kernels to the menu
> 
> 2) Keep adding old kernels to the menu, but try harder to find the  
> suitable initrd for them.

I don't have a strong opinion on this, but I'd opt for trying harder.  Skipping
.old breaks compatibility with existing update-grub that is provided with
Debian (and derivatives) for GRUB Legacy, which means there's a big userbase
that has come to expect this behaviour.

Not that I care much about compatibility in the proper sense of the word, but
rather about output that is visible to the user.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


