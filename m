Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E7VM0-0000KO-Td
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2005 05:46:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E7VLz-0000Jh-Qb
	for grub-devel@gnu.org; Tue, 23 Aug 2005 05:45:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E7VLu-0000Ix-Vl
	for grub-devel@gnu.org; Tue, 23 Aug 2005 05:45:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E7VKS-00082C-Dl
	for grub-devel@gnu.org; Tue, 23 Aug 2005 05:44:24 -0400
Received: from [195.212.29.151] (helo=mtagate2.de.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1E7Uit-00036Y-3k
	for grub-devel@gnu.org; Tue, 23 Aug 2005 05:05:35 -0400
Received: from d12nrmr1607.megacenter.de.ibm.com
	(d12nrmr1607.megacenter.de.ibm.com [9.149.167.49])
	by mtagate2.de.ibm.com (8.12.10/8.12.10) with ESMTP id j7N94gd7114150
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 09:04:42 GMT
Received: from d12av04.megacenter.de.ibm.com (d12av04.megacenter.de.ibm.com
	[9.149.165.229])
	by d12nrmr1607.megacenter.de.ibm.com (8.12.10/NCO/VERS6.7) with ESMTP
	id j7N94g6W175062
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 11:04:42 +0200
Received: from d12av04.megacenter.de.ibm.com (loopback [127.0.0.1])
	by d12av04.megacenter.de.ibm.com (8.12.11/8.13.3) with ESMTP id
	j7N94gP9019878
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 11:04:42 +0200
Received: from d12ml061.megacenter.de.ibm.com ([9.149.165.51])
	by d12av04.megacenter.de.ibm.com (8.12.11/8.12.11) with ESMTP id
	j7N94gXH019874
	for <grub-devel@gnu.org>; Tue, 23 Aug 2005 11:04:42 +0200
To: grub-devel@gnu.org
X-Mailer: Lotus Notes Release 6.5.1 January 21, 2004
Message-ID: <OF600D54EE.4F0FE065-ONC1257066.0030A50F-C1257066.0031E09D@de.ibm.com>
From: Ralf Baerwaldt <BAERWALD@de.ibm.com>
Date: Tue, 23 Aug 2005 11:04:40 +0200
X-MIMETrack: Serialize by Router on D12ML061/12/M/IBM(Release 6.53HF247 |
	January 6, 2005) at 23/08/2005 11:04:42
MIME-Version: 1.0
Content-type: text/plain; charset=US-ASCII
Subject: Booting from LVM / LVM2 ?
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
X-List-Received-Date: Tue, 23 Aug 2005 09:46:00 -0000

Hello !

Is it possible to use grub/grub2 to boot from a LVM Volume ?

# fdisk -l
   Device Boot   Start   End   Blocks   Id   System
/dev/sda1   *        1  9729  8225280   8e   Linux LVM

# cat /etc/fstab
/dev/root_lvm/root_lv   /      reiserfs    defaults 0 0
/dev/root_lvm/boot_lv   /boot  ext2        defaults 0 0
/dev/root_lvm/swap_lv   swap   swap        defaults 0 0
none                    /proc  proc        defaults 0 0
none                    /sys   sysfs       defaults 0 0

Please make a CC: to baerwald@de.ibm.com

Best regards,
Ralf



