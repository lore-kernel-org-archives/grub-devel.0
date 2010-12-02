Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POGZQ-0004XT-PI
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 16:20:04 -0500
Received: from [140.186.70.92] (port=33791 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POGVz-0002sY-QW
	for grub-devel@gnu.org; Thu, 02 Dec 2010 16:16:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POGVy-0007WK-PW
	for grub-devel@gnu.org; Thu, 02 Dec 2010 16:16:31 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:41116)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POGVy-0007Vj-FW
	for grub-devel@gnu.org; Thu, 02 Dec 2010 16:16:30 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB2LGLK8010778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 2 Dec 2010 21:16:23 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB268vRa022541 for <grub-devel@gnu.org>; Thu, 2 Dec 2010 21:16:19 GMT
Received: from abhmt002.oracle.com by acsmt355.oracle.com
	with ESMTP id 822110931291324565; Thu, 02 Dec 2010 13:16:05 -0800
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Dec 2010 13:16:04 -0800
Date: Thu, 2 Dec 2010 13:15:10 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4CF7B02F.1020105@gmail.com>
Message-ID: <alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Need --divide flag for assembly of startup.S on some platforms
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
X-List-Received-Date: Thu, 02 Dec 2010 21:16:36 -0000

Hi,

   When assembling grub-core/kern/i386/pc/startup.S, gas on some platforms 
chokes on this line:

        movl    $((LOCAL(bypass_table_end) - LOCAL(bypass_table)) / 2), %ecx

  Because on non i386-linux targets, '/' is used as a comment delimiter for 
compatibility purposes.  This can be overridden with the --divide switch.

   Since the default for gas on these platforms is to use he division operator 
as a comment delimiter, the "-Wa,--divide" flags need to be passed on the 
gcc command line when assembling such files.

  --S

