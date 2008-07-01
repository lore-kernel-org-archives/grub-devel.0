Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDiCB-00075D-LC
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 11:55:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDiCA-000747-HE
	for grub-devel@gnu.org; Tue, 01 Jul 2008 11:55:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDiC9-000731-29
	for grub-devel@gnu.org; Tue, 01 Jul 2008 11:55:06 -0400
Received: from [199.232.76.173] (port=42574 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDiC8-00072y-UB
	for grub-devel@gnu.org; Tue, 01 Jul 2008 11:55:04 -0400
Received: from aybabtu.com ([69.60.117.155]:45655)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KDiC8-0004YL-G5
	for grub-devel@gnu.org; Tue, 01 Jul 2008 11:55:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KDi8N-0003YK-Kj
	for grub-devel@gnu.org; Tue, 01 Jul 2008 17:51:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KDiBX-0001qN-4a
	for grub-devel@gnu.org; Tue, 01 Jul 2008 17:54:27 +0200
Date: Tue, 1 Jul 2008 17:54:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080701155427.GA6985@thorin>
References: <ca0f59980806130007u25b35b31l70028fe2c488ca8e@mail.gmail.com>
	<20080614193028.GB840@thorin>
	<ca0f59980806141244t6ed39f11x7768c1cbd8105472@mail.gmail.com>
	<20080615132552.GA17222@thorin>
	<ca0f59980806150709w386f9fc7q132aecda13c87bc3@mail.gmail.com>
	<ca0f59980806300606p11dfcf0frd64b46cb1a3a2df5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806300606p11dfcf0frd64b46cb1a3a2df5@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Save/Load environment variable support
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
X-List-Received-Date: Tue, 01 Jul 2008 15:55:06 -0000

On Mon, Jun 30, 2008 at 09:06:28PM +0800, Bean wrote:
> Hi,
> 
> This is the new patch, some changes:
> 
> 1, envblk.h, remove GRUB_ENVBLK_RDIR and the like, they're not needed
> in this patch.
> 2, util/envblk.c, use grub_* function for string manipulation.
> 3, commands/loadenv.c, use grub_disk_read/grub_disk_write to
> read/write disk, the problem of lower level api is that they don't
> update the cache.
> 
> If there is no problem, I'd like to commit this soon.

Fine with me!

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


