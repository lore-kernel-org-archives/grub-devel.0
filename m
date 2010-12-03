Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POd5b-0005GV-0h
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2010 16:22:47 -0500
Received: from [140.186.70.92] (port=32910 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POd5Y-0005FP-Sw
	for grub-devel@gnu.org; Fri, 03 Dec 2010 16:22:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POd5W-0005Gl-MB
	for grub-devel@gnu.org; Fri, 03 Dec 2010 16:22:44 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:36953)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POd5W-0005GX-H1
	for grub-devel@gnu.org; Fri, 03 Dec 2010 16:22:42 -0500
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB3LMcPQ016597
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 3 Dec 2010 21:22:39 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB3CVD33008670 for <grub-devel@gnu.org>; Fri, 3 Dec 2010 21:22:37 GMT
Received: from abhmt007.oracle.com by acsmt355.oracle.com
	with ESMTP id 842888651291411269; Fri, 03 Dec 2010 13:21:09 -0800
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 03 Dec 2010 13:21:08 -0800
Date: Fri, 3 Dec 2010 13:20:13 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
Message-ID: <alpine.GSO.2.00.1012031312250.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Need LARGEFILE_SOURCE && _FILE_OFFSET_BITS=64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Dec 2010 21:22:46 -0000

Hi,

   In testing grub-emu after a merge, I was getting weird behavior whereby a 
zfs volume could not be properly read.  It was failing because, after a lot of 
painful debugging, I discovered that the offsets issued to the underlying host 
disk device were wrong, because the grub-emu was not build 
largefile-aware on platform on which I was testing.  grub-emu should be built 
with -DLARGEFILE_SOURCE and _FILE_OFFSET_BITS=64 so that off_t will be defined 
as a 64-bit type and calls like lseek will work with large files (and 
devices).  So, I think a configure test for this for the emu target is 
essential.  Note that most major platforms in hostdisk.c are covered by their 
own #ifdef'ed code -- it's the common case of:

     off_t offset = (off_t) sector << GRUB_DISK_SECTOR_BITS;

     if (lseek (fd, offset, SEEK_SET) != offset)
       {
         grub_error (GRUB_ERR_BAD_DEVICE, "cannot seek `%s'", map[disk->id].device);
         close (fd);
         return -1;
       }

  that exposes the problem, since without LARGEFILE_SOURCE and 
_FILE_OFFSET_BITS, off_t defaults to a 32-bit quantity.

  --S

