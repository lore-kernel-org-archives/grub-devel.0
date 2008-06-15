Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7sKc-0000iI-9V
	for mharc-grub-devel@gnu.org; Sun, 15 Jun 2008 09:31:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7sKa-0000h3-Q2
	for grub-devel@gnu.org; Sun, 15 Jun 2008 09:31:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7sKZ-0000fF-1r
	for grub-devel@gnu.org; Sun, 15 Jun 2008 09:31:40 -0400
Received: from [199.232.76.173] (port=56455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7sKY-0000f7-MZ
	for grub-devel@gnu.org; Sun, 15 Jun 2008 09:31:38 -0400
Received: from aybabtu.com ([69.60.117.155]:37826)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7sKY-0006s5-CX
	for grub-devel@gnu.org; Sun, 15 Jun 2008 09:31:38 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7sIT-0006nJ-Jg
	for grub-devel@gnu.org; Sun, 15 Jun 2008 15:29:29 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7sK6-0004Yx-Oj
	for grub-devel@gnu.org; Sun, 15 Jun 2008 15:31:10 +0200
Date: Sun, 15 Jun 2008 15:31:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080615133110.GB17222@thorin>
References: <5cc84b460806150356i5a0a729dn57f2c81b452c14b1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5cc84b460806150356i5a0a729dn57f2c81b452c14b1@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: minor bug fix in SFS filesystem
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
X-List-Received-Date: Sun, 15 Jun 2008 13:31:41 -0000

On Sun, Jun 15, 2008 at 11:56:30AM +0100, Kalamatee wrote:
> Im resubmitting an individual patch by Alain Greppin which was originaly
> provided as part of a much larger patch (and declined for that reason).
> 
> 
> 2008-03-08  Alain Greppin  <al@chilibi.org>
>  * fs/sfs.c (grub_sfs_read_extent ): Fix the count of nodes in extent-btree
> which is written as big endian on disk.

Thanks.  I checked in an equivalent fix.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


