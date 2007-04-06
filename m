Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HZljo-0007Uh-MQ
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2007 06:32:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HZljm-0007Ts-U4
	for grub-devel@gnu.org; Fri, 06 Apr 2007 06:32:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HZlji-0007S3-E1
	for grub-devel@gnu.org; Fri, 06 Apr 2007 06:32:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HZljh-0007Rq-SP
	for grub-devel@gnu.org; Fri, 06 Apr 2007 06:32:06 -0400
Received: from an-out-0708.google.com ([209.85.132.250])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rob.wilco@gmail.com>) id 1HZlgD-0002Dc-4Q
	for grub-devel@gnu.org; Fri, 06 Apr 2007 06:28:29 -0400
Received: by an-out-0708.google.com with SMTP id b8so970549ana
	for <grub-devel@gnu.org>; Fri, 06 Apr 2007 03:27:04 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=ZVZR6fK4HQVQslh9yKMQ1KbvhQu/F9weFaJK/9UwzE6RTaQwdPWw3tMpfXW/XajLoRDitp666r/UkkHsP0wN7prEyqV9J3D6aBioSv8Vrxd45Epzqkvp9wK4X/cQwyk1kx7K/rDiGPo/FNmHqqTm5Q7SZ4+pKDKWz+CEfrOvcbI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=uri8LJ13VkZL35VgDAn/SdBWFR4Khvr/krAeiA5ukqCkIzrhKojB2VRKDfxG+PIKphX0tefG70IabLI4dLmSza1HZyPPUkfpafmhljpqJVjUVkA7CjrSnVycUwd3wHbQf41mHpgb7+uksHWyyuuVl2G4x4iNAJK6xVN5QuuMqdo=
Received: by 10.100.126.2 with SMTP id y2mr1992638anc.1175855224144;
	Fri, 06 Apr 2007 03:27:04 -0700 (PDT)
Received: by 10.100.249.15 with HTTP; Fri, 6 Apr 2007 03:27:04 -0700 (PDT)
Message-ID: <84ad660e0704060327h2951a2day8d44eb2d55d00dee@mail.gmail.com>
Date: Fri, 6 Apr 2007 12:27:04 +0200
From: "rob wilco" <rob.wilco@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_7600_6417330.1175855224104"
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: roles of grub-install and grub-setup?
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
X-List-Received-Date: Fri, 06 Apr 2007 10:32:11 -0000

------=_Part_7600_6417330.1175855224104
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello list,

I want to boot a system laying on lvm, on an intel mac mini, I used :

# grub-mkimage -o /boot/grub/core.img pc lvm ext2

Q1 : Are the cited modules sufficient? Does the 'pc' module means someting
like BIOS or MBR partition table?

Q2 : What is the difference between grub-install and grub-setup? What is
their respective role?
They both seem to alter the mbr.
 - I did a checksum of the MBR
 - then I used grub-setup and the MBR checksum changed
 - then I used grub-install and the MBR checksum changed again

Here are the details

# dd if=/dev/sda count=2  2> /dev/null | md5sum
1e97dbbfd7a2edcffb858318ddf1a554  -

# grub-setup /dev/sda
# dd if=/dev/sda count=2  2> /dev/null | md5sum
a7afaf2c2c65fde00c1696d34def882f  -

# grub-install /dev/sda > /dev/null
# dd if=/dev/sda count=2  2> /dev/null | md5sum
1e97dbbfd7a2edcffb858318ddf1a554  -

# grub-setup /dev/sda
# dd if=/dev/sda count=2  2> /dev/null | md5sum
1e97dbbfd7a2edcffb858318ddf1a554  -

# grub-install /dev/sda > /dev/null
# dd if=/dev/sda count=2  2> /dev/null | md5sum
1e97dbbfd7a2edcffb858318ddf1a554  -

Thanks,

------=_Part_7600_6417330.1175855224104
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello list,<br><br>I want to boot a system laying on lvm, on an intel mac mini, I used :<br><br># grub-mkimage -o /boot/grub/core.img pc lvm ext2<br><br>Q1 : Are the cited modules sufficient? Does the &#39;pc&#39; module means someting like BIOS or MBR partition table?
<br>
<br>Q2 : What is the difference between grub-install and grub-setup? What is their respective role?<br>They both seem to alter the mbr.<br>&nbsp;- I did a checksum of the MBR <br>&nbsp;- then I used grub-setup and the MBR checksum changed
<br>&nbsp;- then I used grub-install and the MBR checksum changed again<br><br>Here are the details<br><br># dd if=/dev/sda count=2&nbsp; 2&gt; /dev/null | md5sum<br>1e97dbbfd7a2edcffb858318ddf1a554&nbsp; -
<br><br># grub-setup /dev/sda<br># dd if=/dev/sda count=2&nbsp; 2&gt; /dev/null | md5sum<br>a7afaf2c2c65fde00c1696d34def882f&nbsp; -<br><br># grub-install /dev/sda &gt; /dev/null<br># dd if=/dev/sda count=2&nbsp; 2&gt; /dev/null | md5sum
<br>1e97dbbfd7a2edcffb858318ddf1a554&nbsp; -
<br><br># grub-setup /dev/sda<br># dd if=/dev/sda count=2&nbsp; 2&gt; /dev/null | md5sum<br>1e97dbbfd7a2edcffb858318ddf1a554&nbsp; -<br><br># grub-install /dev/sda &gt; /dev/null<br># dd if=/dev/sda count=2&nbsp; 2&gt; /dev/null | md5sum
<br>1e97dbbfd7a2edcffb858318ddf1a554&nbsp; -
<br><br>
Thanks,<br><br>

------=_Part_7600_6417330.1175855224104--


