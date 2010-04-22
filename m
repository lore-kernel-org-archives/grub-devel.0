Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O532a-0000Iq-Tn
	for mharc-grub-devel@gnu.org; Thu, 22 Apr 2010 16:30:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O532Y-0000FR-LP
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:30:26 -0400
Received: from [140.186.70.92] (port=48613 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O532X-0000DH-11
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:30:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O532V-0002be-Mw
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:30:24 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:17151)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O532V-0002bV-E7
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:30:23 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3MKULNc012349
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 22 Apr 2010 20:30:22 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3MC87Km016615
	for <grub-devel@gnu.org>; Thu, 22 Apr 2010 20:30:20 GMT
Received: from abhmt008.oracle.com by acsmt354.oracle.com
	with ESMTP id 182327921271968207; Thu, 22 Apr 2010 13:30:07 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 22 Apr 2010 13:30:07 -0700
Date: Thu, 22 Apr 2010 13:29:59 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <10646747054989@192.168.2.69>
Message-ID: <alpine.GSO.2.00.1004221328370.101348@oretfbsg.ybpny>
References: <4BCD962C.5010603@gmail.com> <10646747054989@192.168.2.69>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090209.4BD0B1DE.0142:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: xorriso and EFI boot images
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 Apr 2010 20:30:27 -0000


> Prone to change is the current rule that the EFI image always is second if a 
> BIOS image is present. I will probably make this depending on the sequence 
> of options in future. Please take care in grub-mkrescue to express your 
> desired sorting by giving -b before --efi-boot.

   For maximum compatibility, the BIOS entry (platform id 0) should be first. 
There are BIOSes out there do not traverse the entire catalog, so sorting 
with platform id 0 first should be the documented default.

  --S


