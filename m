Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PXTYr-0006Q9-WE
	for mharc-grub-devel@gnu.org; Tue, 28 Dec 2010 02:01:34 -0500
Received: from [140.186.70.92] (port=48800 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PXTYp-0006PT-Az
	for grub-devel@gnu.org; Tue, 28 Dec 2010 02:01:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PXTYn-00057p-Dm
	for grub-devel@gnu.org; Tue, 28 Dec 2010 02:01:31 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:42690)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PXTYn-00057X-8l
	for grub-devel@gnu.org; Tue, 28 Dec 2010 02:01:29 -0500
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oBS71QUP020970
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 28 Dec 2010 07:01:27 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oBS6U7sg008633
	for <grub-devel@gnu.org>; Tue, 28 Dec 2010 07:01:22 GMT
Received: from abhmt013.oracle.com by acsmt355.oracle.com
	with ESMTP id 909913481293519583; Mon, 27 Dec 2010 22:59:43 -0800
Received: from rebs (/10.142.243.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 27 Dec 2010 22:59:42 -0800
Date: Mon, 27 Dec 2010 22:58:18 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Message-ID: <alpine.GSO.2.00.1012272254110.228356@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: How to use xzio?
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
X-List-Received-Date: Tue, 28 Dec 2010 07:01:32 -0000

Hi,

   I'm trying to experiment with loading xz-compressed multiboot modules and 
cannot figure out how to do it so that the xzio module can actually deal with 
the compressed file (after instrumenting it, the problem is "unsupported xz 
options"),  I've tried simply compressing the file I'm interested in loading 
with "xz", and with "xz -1" and both of the files cannot be decompressed. 
What's the deal with the xz support, then?

Also, the grub manual currently only lists gzip:

"
Support automatic decompression
     Can decompress files which were compressed by gzip. This function is both 
automatic and transparent to the user (i.e. all functions operate upon the 
uncompressed contents of the specified files). This greatly reduces a file 
size and loading time, a particularly great benefit for floppies.2

     It is conceivable that some kernel modules should be loaded in a 
compressed state, so a different module-loading command can be specified to 
avoid uncompressing the modules. 
"

  (the manual does not mention the --nounzip flag to the module command, 
either).

  --S

