Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJgPO-00012H-Np
	for mharc-grub-devel@gnu.org; Sun, 04 Jan 2009 22:45:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJgPN-000125-EG
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:45:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJgPL-00011s-23
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:45:40 -0500
Received: from [199.232.76.173] (port=56724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJgPK-00011p-Sq
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:45:38 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:63025)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJgPK-0006TB-4Z
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:45:38 -0500
Received: by bwz5 with SMTP id 5so15920879bwz.18
	for <grub-devel@gnu.org>; Sun, 04 Jan 2009 19:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=TOb8780TCeui2zjAsG3V5FkRYTTQr6/m70T9y4qdHrc=;
	b=U6r3FaiNdFi9pvz49Yz6NSZcy0pzEdOTSUvsdpDt0qNzbzkybIwUYWNKJfXCiigyPR
	YhRZv1bGI6YAOFYzAnuylh89a2rzsGcQ69lZPnSsAEAAvOPOkHXoFlXX7Iz3rNNAxVjL
	WHURJloATrZlLuNqK8lToM6GpZ4WWx5dXaNa0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=ZG+GzFI+0bNbTqadJHCVBwYzJDAgharqDNo4X5FEXsXeBGosjU8wMNwtqqBAJE93aw
	jT9daEcmhQ5JGYrYxflIQQ0q3RvpmvT1imqb8ahxT8F0q8oaQ+7n0ATqK6EBf0nd7Mmm
	qJWGuaS23P38zgr7zftruyABZcaUlrVz1GgH0=
Received: by 10.103.161.16 with SMTP id n16mr1934301muo.79.1231127136056;
	Sun, 04 Jan 2009 19:45:36 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Sun, 4 Jan 2009 19:45:36 -0800 (PST)
Message-ID: <9f50a7a00901041945j566980c2t3fcc0390a092e24d@mail.gmail.com>
Date: Sun, 4 Jan 2009 21:45:36 -0600
From: "Jerone Young" <jerone@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_146762_5703172.1231127136044"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Building a steady release cycle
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
X-List-Received-Date: Mon, 05 Jan 2009 03:45:41 -0000

------=_Part_146762_5703172.1231127136044
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hey guys,

        I wanted to start up a discussion on building a steady release
cycle. Many distros are now looking for some stability from Grub 2 as they
are looking to include it in future releases. I was recently at the Ubuntu
Developer Summit in December discussing the possibility of including grub 2
in future releases. One of the big concerns was that there was not a steady
release policy working up to 2.0.

        The main features that seem to be on everyones mind (from what I see
is):
                     - stable x86 & x86-64 support
                             - have some testing matrix for crazy old bioses
that don't work and some quirk is needed
                     - ability to boot grub2 from a CD (to replace isolinux)
                     - More of a test matrix for features
                             - LVM booting work?
                             - RAID ?
                             - RAID + LVM work?
                     - EFI support

         Some other features:
                     - UUID support
                     - loop
                     - ntfs

         While other archs are still being worked. These seem to be the most
import at the moment. Of course this will help stabilies things for the
other architectures also.

        I'll  volunteer to doing the realeases (as I know noone wants this
job). But just want a general consesus of a good schedule. To start things
going. I was thinking marking an unstable binary release at the end of every
month. While maybe setting some time table for stable (need to look the code
over). I was thinking

                                     * Mark unstable binary release for
testing at the end of every month
                                     * Marking a stable release after 2
unstable binary releases (that have been tested).


        What features do you guys think are still needed to bring things
closer to a 2.0 release?



I know this has been tried sooooooooooo many time in the past, but this time
I'm going to try my best to get things going.

------=_Part_146762_5703172.1231127136044
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hey guys,<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I wanted to start up a discussion on building a steady release cycle. Many distros are now looking for some stability from Grub 2 as they are looking to include it in future releases. I was recently at the Ubuntu Developer Summit in December discussing the possibility of including grub 2 in future releases. One of the big concerns was that there was not a steady release policy working up to 2.0.<br>
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; The main features that seem to be on everyones mind (from what I see is):<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - stable x86 &amp; x86-64 support<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - have some testing matrix for crazy old bioses that don&#39;t work and some quirk is needed<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - ability to boot grub2 from a CD (to replace isolinux)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - More of a test matrix for features <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - LVM booting work?<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - RAID ?<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - RAID + LVM work?<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - EFI support<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Some other features:<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - UUID support<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - loop<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - ntfs <br>
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; While other archs are still being worked. These seem to be the most import at the moment. Of course this will help stabilies things for the other architectures also.<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I&#39;ll&nbsp; volunteer to doing the realeases (as I know noone wants this job). But just want a general consesus of a good schedule. To start things going. I was thinking marking an unstable binary release at the end of every month. While maybe setting some time table for stable (need to look the code over). I was thinking<br>
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Mark unstable binary release for testing at the end of every month<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Marking a stable release after 2 unstable binary releases (that have been tested).<br>
<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; What features do you guys think are still needed to bring things closer to a 2.0 release? <br><br><br><br>I know this has been tried sooooooooooo many time in the past, but this time I&#39;m going to try my best to get things going.<br>
<br><br>

------=_Part_146762_5703172.1231127136044--


