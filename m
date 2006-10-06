Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GVvD4-0000Oj-PV
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2006 15:18:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GVvD3-0000Ll-Ee
	for grub-devel@gnu.org; Fri, 06 Oct 2006 15:18:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GVvD1-0000Gk-Lt
	for grub-devel@gnu.org; Fri, 06 Oct 2006 15:18:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1GVvD1-0000G6-DE; Fri, 06 Oct 2006 15:18:11 -0400
Received: from [199.10.16.12] (helo=crane.navy.mil)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.52)
	id 1GVvJx-0006U0-Ku; Fri, 06 Oct 2006 15:25:21 -0400
Received: from mail.tsb.cranrdte.navy.mil (localhost [127.0.0.1])
	by crane.navy.mil (8.13.6+Sun/8.13.6) with ESMTP id k96JEcCF022205;
	Fri, 6 Oct 2006 14:14:38 -0500 (CDT)
Received: from [130.163.43.58] (dell-2.tsb.cranrdte.navy.mil [130.163.43.58])
	by mail.tsb.cranrdte.navy.mil (8.13.7/8.13.7) with ESMTP id
	k96JDNww011658; Fri, 6 Oct 2006 14:13:24 -0500
Message-ID: <4526AB95.7020004@ssa.crane.navy.mil>
Date: Fri, 06 Oct 2006 14:16:37 -0500
From: Todd Denniston <Todd.Denniston@ssa.crane.navy.mil>
Organization: Code 6067, NSWC Crane
User-Agent: Thunderbird 1.5.0.7 (X11/20060909)
MIME-Version: 1.0
To: grub-devel@gnu.org, bug-grub@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV 0.88.4/2000/Fri Oct 6 07:12:15 2006 on
	mail.tsb.cranrdte.navy.mil
X-Virus-Status: Clean
Cc: 
Subject: grub and DiskOnChip devices.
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
X-List-Received-Date: Fri, 06 Oct 2006 19:18:13 -0000

Hello,
when I looked through the notes in the source and the grub2 (and grub) website 
I did not see anything indicating that either of the current unpatched 
releases of grub could work with a DiskOnChip flash device.
This was a little surprising considering there have been supposedly working 
patches[1] since November 2003. Did I miss something?

It looks like Okuji believed at one time[2] ilgiz had not gotten the 
assignment forms done, but ilgiz later[3] indicated ilgiz had gotten the forms 
in and had received FSF confirmation. Also dwmw2 indicated[4] his assignment 
forms were in for his changes.

Are there other reasons that the patches never got included in grub?

Is there any reason other than the assignment forms, that the concepts (and 
hopefully _some_ of the working code) from the patches can't be incorporated 
into grub2?

Are there ways to confirm with folks at the FSF that the assignment forms are 
done?

If you had not noticed, I would really have liked to have been able to use a 
grub instead of lilo with this device.


[1] http://savannah.gnu.org/bugs/?func=detailitem&item_id=505#comment8

[2] http://savannah.gnu.org/bugs/?func=detailitem&item_id=505#comment10
[3] http://savannah.gnu.org/bugs/?func=detailitem&item_id=505#comment11
[4] http://savannah.gnu.org/bugs/?func=detailitem&item_id=505#comment3

Thanks for your time.
-- 
Todd Denniston
Crane Division, Naval Surface Warfare Center (NSWC Crane)
Harnessing the Power of Technology for the Warfighter


