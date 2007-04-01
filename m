Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HY7F3-00048e-B9
	for mharc-grub-devel@gnu.org; Sun, 01 Apr 2007 17:05:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HY7F1-00048R-V0
	for grub-devel@gnu.org; Sun, 01 Apr 2007 17:05:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HY7F0-00048F-Fc
	for grub-devel@gnu.org; Sun, 01 Apr 2007 17:05:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HY7F0-00048C-Ad
	for grub-devel@gnu.org; Sun, 01 Apr 2007 17:05:34 -0400
Received: from an-out-0708.google.com ([209.85.132.248])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rob.wilco@gmail.com>) id 1HY7C2-0003yM-Bb
	for grub-devel@gnu.org; Sun, 01 Apr 2007 17:02:30 -0400
Received: by an-out-0708.google.com with SMTP id b8so992033ana
	for <grub-devel@gnu.org>; Sun, 01 Apr 2007 14:02:30 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=c13uyK4HB9efY9QkE3u7E2anmysBceRohongVFNN5cpzc0tYfDbmxEOXVgXwOSTZXvrIB6Zs9GgzY+70pv0uM7ic4VX+uscziEw00ijde6SqkkaStbPv5OqjFX1rzlbJbTgnpkPKhqIPm+JIRVVT7VO1DoJ4r1w1h2kv/CvEgBY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=UmpKXhrhi7nd/IcA+7n4dBrPyhcNFPShYJisuKB2c3ih5z9iqYHWQxIygkoqMcLgpaf+JlEOoDJJbI7mCEmttpsO5uerBZsqqVK1PbSQ8ht5gTSIRC6OSEUNEx7Wb/akOTAAEw+P0jWuY76WxoLnKYIyH+GWy4obcDo9nVPNnrA=
Received: by 10.100.124.5 with SMTP id w5mr3056493anc.1175461349784;
	Sun, 01 Apr 2007 14:02:29 -0700 (PDT)
Received: by 10.100.249.8 with HTTP; Sun, 1 Apr 2007 14:02:29 -0700 (PDT)
Message-ID: <84ad660e0704011402x5f50f82ah332596dd6cfd7724@mail.gmail.com>
Date: Sun, 1 Apr 2007 23:02:29 +0200
From: "rob wilco" <rob.wilco@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_129782_24465343.1175461349725"
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: grub 1.95-4 on mac intel mini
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
X-List-Received-Date: Sun, 01 Apr 2007 21:05:36 -0000

------=_Part_129782_24465343.1175461349725
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello List,

I have difficulties booting linux only on my mini intel mac.

I am a bit confused with the installation process and can't diagnose exactly
where the problem comes from.

I upgraded the mac mini firmware and installed boot camp. So now I
guess grub can use the MBR emulation mode.

The disk is now partitioned with a /boot (ext2), a / (ext2) and a swap.
Ultimately I would like to partition only / on lvm and a swap, and boot on
lvm.

At the end of the debian installation, I install grub 0.97 which does not
work on its own. But it is convenient to do this step anyway so that
/boot/grub is created and especially the file device.map.

Then, I switch to a console, add the unstable respository to my package
repository list and install grub2 (1.95-4) and refit on the system.

With gptsync from refit, I try to sync the gpt but I get a message saying
there is no GTP found so no need to resync (!?)

Now with grub-probe I try "grub-probe -t fs", "grub-probe -t device" and
"grub-probe -t drive" (verbose but no error, output seems OK to me)

Then I recreate a core.img: "grub-mkimage -o /boot/grub/core.img pc ext2 lvm
_chain" and installs grub into the MBR with "grub-setup -r '(hd0,2)'
'(hd0)'" (verbose but no error).

When I try to reboot, the mac mini displays the icon of a directory with a
question mark without finding grub.

I you have any hints on what to do, check or try, I would be happy to read
it.

Regards,

------=_Part_129782_24465343.1175461349725
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Hello List,</div>
<div>&nbsp;</div>
<div>I have difficulties booting&nbsp;linux only&nbsp;on my mini intel mac.</div>
<div>&nbsp;</div>
<div>I am a bit confused with the installation process and can&#39;t diagnose exactly where the problem comes from.</div>
<div>&nbsp;</div>
<div>I upgraded the mac mini firmware and installed boot camp. So now I guess&nbsp;grub&nbsp;can use&nbsp;the MBR emulation mode.</div>
<div>&nbsp;</div>
<div>The disk&nbsp;is now partitioned with a /boot (ext2), a /&nbsp;(ext2) and a swap. Ultimately I would like to partition only / on lvm and a swap, and boot on lvm.</div>
<div>&nbsp;</div>
<div>At the end of the debian installation, I install grub 0.97 which does not work on its own. But it is convenient to do this step anyway so that /boot/grub is created and especially the file device.map.</div>
<div>&nbsp;</div>
<div>Then,&nbsp;I switch to a console, add the unstable respository to my package repository list and install grub2 (1.95-4) and refit on the system. </div>
<div>&nbsp;</div>
<div>With gptsync from refit, I try to sync the gpt but I get a message saying there is no GTP found so no need to resync (!?)</div>
<div>&nbsp;</div>
<div>Now with grub-probe I try &quot;grub-probe -t fs&quot;, &quot;grub-probe -t device&quot; and &quot;grub-probe -t drive&quot; (verbose but no error, output seems OK to me)</div>
<div>&nbsp;</div>
<div>Then I recreate a core.img: &quot;grub-mkimage -o /boot/grub/core.img pc ext2 lvm _chain&quot; and installs grub into the MBR with &quot;grub-setup -r &#39;(hd0,2)&#39; &#39;(hd0)&#39;&quot; (verbose but no error).</div>

<div>&nbsp;</div>
<div>When I try to reboot, the mac mini displays the icon of a directory with a question mark without finding grub.</div>
<div>&nbsp;</div>
<div>I you have any hints on what to do, check or try, I would be happy to read it.</div>
<div>&nbsp;</div>
<div>Regards, </div>
<div>&nbsp;</div>

------=_Part_129782_24465343.1175461349725--


