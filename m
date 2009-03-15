Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LisQf-0007B4-4z
	for mharc-grub-devel@gnu.org; Sun, 15 Mar 2009 11:39:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LisQd-00079X-IL
	for grub-devel@gnu.org; Sun, 15 Mar 2009 11:39:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LisQZ-000797-78
	for grub-devel@gnu.org; Sun, 15 Mar 2009 11:39:07 -0400
Received: from [199.232.76.173] (port=52610 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LisQZ-000794-1Y
	for grub-devel@gnu.org; Sun, 15 Mar 2009 11:39:03 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:3195)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1LisQY-0000Us-JL
	for grub-devel@gnu.org; Sun, 15 Mar 2009 11:39:02 -0400
Received: by ti-out-0910.google.com with SMTP id j3so681756tid.10
	for <grub-devel@gnu.org>; Sun, 15 Mar 2009 08:38:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:reply-to:to:subject:date
	:user-agent:mime-version:content-type:content-transfer-encoding
	:content-disposition:message-id;
	bh=UqI6A8CYgych+d2pNAGf51GW5G4Mr0qxemr7U+RYtP4=;
	b=RWZEoX6YMUb8/2usY6ob9E5d49oCC0gSFIJEH3NcmzBJSdm793Qe4N6IEOL8fwdKjJ
	nSEVbEt1LTsxapC1exG0lNawH6Jd2z/H09q/aS3NoiBO9VyAXj7IsQ3TZ+YfYZGkFaxl
	4CDkvIQ8enY5Htc7hhkFPlhfF4tZkVZtv+Nko=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:reply-to:to:subject:date:user-agent:mime-version:content-type
	:content-transfer-encoding:content-disposition:message-id;
	b=NrHlBqCg4nYUM+REX5nX9tJDbY782FO13C9hWfwa1c3AR7I73q3BpmGM8DLczkaE59
	f2ynF76R1G4k1hO735yFUEJL5LwkzPav62QvTERtkGFdXhNJDD+kwNulbKxC/0lnGukC
	VKdRZL8I2/RkOK4rbCLJteXanGEyLvDRFvCdU=
Received: by 10.110.7.5 with SMTP id 5mr5742900tig.58.1237131539814;
	Sun, 15 Mar 2009 08:38:59 -0700 (PDT)
Received: from debian ([116.193.141.74])
	by mx.google.com with ESMTPS id d1sm3645765tid.34.2009.03.15.08.38.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 15 Mar 2009 08:38:59 -0700 (PDT)
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 15 Mar 2009 21:06:45 +0530
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200903152106.46242.bakshi12@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB2 is not working from pendrive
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
X-List-Received-Date: Sun, 15 Mar 2009 15:39:07 -0000

Dear list,

With legacy GRUB I have no problem to install it on a pendrive and boot the 
grub legacy from that drive. Presently I am trying to do the same with grub2.

My pendrive is 8 GB Transcend with 2 partitions. /devsda1 is fat32 (2 GB) 
and /dev/sda2 is reiserfs (6 GB).

My system is debian lenny and grub Version: 1.96+20080724-16

I have mounted my pendrive as ( the reiserfs partition)

~~~~~~~~~~~~~~~~~~~~~~~~~
mount /dev/sda2  /mnt/pen
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Then install grub as

~~~~~~~~~~~~~~~~~~~~~~~~~
grub-install --root-directory=/mnt/pen /dev/sda2
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Grub install reports a success message. Then I copy grub.cfg from my HDD to 
the pendrive at the same location i.e /mnt/pen/boot/grub/

Now If I try to boot from the pendrive it says found boot record ...OK
and then displays GRUB but nothing further happens :-(

What might be the wrong I have done here ?

Please enlighten me.

thanks


