Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjiFX-0007S9-2g
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 16:50:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjiFW-0007Rt-F4
	for grub-devel@gnu.org; Thu, 03 May 2007 16:50:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjiFV-0007RS-Nh
	for grub-devel@gnu.org; Thu, 03 May 2007 16:50:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjiFV-0007RM-Jv
	for grub-devel@gnu.org; Thu, 03 May 2007 16:50:01 -0400
Received: from wr-out-0506.google.com ([64.233.184.229])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1Hji8w-00031n-Ep
	for grub-devel@gnu.org; Thu, 03 May 2007 16:43:14 -0400
Received: by wr-out-0506.google.com with SMTP id i23so675843wra
	for <grub-devel@gnu.org>; Thu, 03 May 2007 13:43:13 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=eQ05bhjDJieNwdRTET2qo/aywlxfqSo1V1cz1uwrAgK7wnf9In9dNF2LnnkKRbZ7mOLDquP3mM3PbnGgRGImmatsIumrIQV+qE9gLNqriOu/BB3y3dZezTXaGPGLo08fL5IIVw21gOVGPhbsgBt0bH359Q5K2qNB5DCPA4eLl30=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=MFnghd4oqYSuUXgkoCuOVbSd+BaunPwrpAYR9fKvHWA8smvlGfTyLjrxPoOo3xWoDCECxFp5MWUpETfn6223byYKudkG7OPy5ALucdtvCqgSq16pHhF3CoAEVaIyH5doRaxXDx/kcVPifAhc/aw/icZgOW/rOm0xU4q/sAvZqYI=
Received: by 10.78.48.16 with SMTP id v16mr1146096huv.1178224991372;
	Thu, 03 May 2007 13:43:11 -0700 (PDT)
Received: by 10.78.46.4 with HTTP; Thu, 3 May 2007 13:43:11 -0700 (PDT)
Message-ID: <511f47f50705031343v7d15323dr58b8dfe8c0a32ac@mail.gmail.com>
Date: Fri, 4 May 2007 02:13:11 +0530
From: "shirish agarwal" <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_27556_26554811.1178224991311"
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: My experience with GRUB2 usage & installation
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
X-List-Received-Date: Thu, 03 May 2007 20:50:02 -0000

------=_Part_27556_26554811.1178224991311
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,
       This is just a newbie user of GRUB 2 1.95 . First lemme share my
experience & then perhaps few newbie questions .

The OS is Ubuntu Gibbon 7.10 in a VM (Virtual Machine image) on VM ware
worksation. Installing GRUB2 was simply :-

sudo aptitude install grub2 . As the package is in the  universe repo. it
installed in a jiffy.

 As I had read about grub.cfg from before , hence went to /boot/grub & found
the familiar menu.lst but no grub.cfg.
 I did a simple sudo aptitude update-grub which in turn asked there is no
grub.cfg & would I like one.  Made some changes
to grub.cfg (damn, forgot to take a backup first) and re-booted. No issues,
the things are working fine. Now my questions are :-

1. I tried giving grub2 --version but that doesn't work. I also tried grub2
--installed_version but even that didn't work.
2. Is menu.lst now a transition file (kinda like dummy file)
3. I tried this link
http://www.inma.ucl.ac.be/~guffens/grub2_netboot/index.html but that one
doesn't lead me anywhere. It dumps right at http://www.inma.ucl.ac.be/

 Please look at the above things. Thanx for your time.
-- 
          Shirish Agarwal
  This work is licensed under the Creative Commons NonCommercial Sampling
Plus 1.0 License. To view a copy of this license, visit
http://creativecommons.org/licenses/nc-sampling+/1.0/

------=_Part_27556_26554811.1178224991311
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; This is just a newbie user of GRUB 2 1.95 . First lemme share my experience &amp; then perhaps few newbie questions . <br><br>The OS is Ubuntu Gibbon 7.10 in a VM (Virtual Machine image) on VM ware worksation. Installing GRUB2 was simply :-
<br><br>sudo aptitude install grub2 . As the package is in the&nbsp; universe repo. it installed in a jiffy. <br><br>&nbsp;As I had read about grub.cfg from before , hence went to /boot/grub &amp; found the familiar menu.lst but no 
grub.cfg. <br>&nbsp;I did a simple sudo aptitude update-grub which in turn asked there is no grub.cfg &amp; would I like one.&nbsp; Made some changes<br>to grub.cfg (damn, forgot to take a backup first) and re-booted. No issues, the things are working fine. Now my questions are :-
<br><br>1. I tried giving grub2 --version but that doesn&#39;t work. I also tried grub2 --installed_version but even that didn&#39;t work. <br>2. Is menu.lst now a transition file (kinda like dummy file) <br>3. I tried this link 
<a href="http://www.inma.ucl.ac.be/~guffens/grub2_netboot/index.html">http://www.inma.ucl.ac.be/~guffens/grub2_netboot/index.html</a> but that one doesn&#39;t lead me anywhere. It dumps right at <a href="http://www.inma.ucl.ac.be/">
http://www.inma.ucl.ac.be/</a> <br><br>&nbsp;Please look at the above things. Thanx for your time. <br>-- <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Shirish Agarwal<br>&nbsp;&nbsp;This work is licensed under the Creative Commons NonCommercial Sampling Plus 1.0 License. To view a copy of this license, visit 
<a href="http://creativecommons.org/licenses/nc-sampling+/1.0/">http://creativecommons.org/licenses/nc-sampling+/1.0/</a>

------=_Part_27556_26554811.1178224991311--


