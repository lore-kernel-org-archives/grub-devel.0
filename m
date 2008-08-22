Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWedD-0003YF-Bk
	for mharc-grub-devel@gnu.org; Fri, 22 Aug 2008 17:57:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWedB-0003Wl-RQ
	for grub-devel@gnu.org; Fri, 22 Aug 2008 17:57:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWedA-0003VD-9C
	for grub-devel@gnu.org; Fri, 22 Aug 2008 17:57:17 -0400
Received: from [199.232.76.173] (port=51799 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWedA-0003V5-1X
	for grub-devel@gnu.org; Fri, 22 Aug 2008 17:57:16 -0400
Received: from zero.voxel.net ([69.9.191.6]:36719)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mike@flyn.org>) id 1KWedA-000468-7u
	for grub-devel@gnu.org; Fri, 22 Aug 2008 17:57:16 -0400
Received: from [192.168.0.102] (nc-76-6-122-239.dhcp.embarqhsd.net
	[76.6.122.239])
	by zero.voxel.net (Postfix) with ESMTP id 1F483175BD52
	for <grub-devel@gnu.org>; Fri, 22 Aug 2008 17:56:55 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v753.1)
Content-Transfer-Encoding: 7bit
Message-Id: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: "W. Michael Petullo" <mike@flyn.org>
Date: Fri, 22 Aug 2008 17:56:52 -0400
X-Mailer: Apple Mail (2.753.1)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Modifying GRUB to read DMI data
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
X-List-Received-Date: Fri, 22 Aug 2008 21:57:18 -0000

I am interested in modifying GRUB to read DMI data from my BIOS  
(i.e., the data dmidecode reads). The SMBIOS specification seems to  
state that the Plug-n-Play function interface is deprecated while the  
table-based interface requires a processor running in 32- or 64-bit  
protected mode. Does anyone know where I could find information on a  
non-deprecated method to read DMI data while in real mode?

Mike


