Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EV6Uq-0003UN-GE
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 08:04:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EV6Uh-0003Nu-Py
	for grub-devel@gnu.org; Thu, 27 Oct 2005 08:04:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EV6Uf-0003Lo-B4
	for Grub-devel@gnu.org; Thu, 27 Oct 2005 08:04:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EV6Ue-0003Ks-1j
	for Grub-devel@gnu.org; Thu, 27 Oct 2005 08:04:28 -0400
Received: from [206.190.49.36] (helo=web53006.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EV6Ud-0007vx-QX
	for Grub-devel@gnu.org; Thu, 27 Oct 2005 08:04:27 -0400
Received: (qmail 19264 invoked by uid 60001); 27 Oct 2005 12:04:27 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=NlFCNKvU9VtFdBFjRDagHp06vVEiBaoGgr5DgeSY9LGfU3SGT+4NEEL+NQo1Vf+yM0J5K5iG/h/JIHCaGBFKo9q3ZRiY8v5uPuxSzUgHxQtSde0ZUMone13UU2j9TByChuHInC55UDvvrU5xeAYTlKrA1kUNvphGtJpT2rqUSfw=
	; 
Message-ID: <20051027120427.19262.qmail@web53006.mail.yahoo.com>
Received: from [192.114.1.131] by web53006.mail.yahoo.com via HTTP;
	Thu, 27 Oct 2005 05:04:27 PDT
Date: Thu, 27 Oct 2005 05:04:27 -0700 (PDT)
From: E Leibovich <leiboviche@yahoo.com>
To: Grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-904839554-1130414667=:19088"
Content-Transfer-Encoding: 8bit
Cc: 
Subject: Automatic backup with grub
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
X-List-Received-Date: Thu, 27 Oct 2005 12:04:34 -0000

--0-904839554-1130414667=:19088
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Goal: Make the computer load a linux system every certain amount of times, this system would restoe from backup other system installed on a different partition.
Reason: When untechnical users (aka my little brother at my father's house) are using the  windows system they tend to ruin it (installing many small programs w/o proper unistallation method causing the computer to be slower, installing viruses) this cause the technical user (aka me) to be asked for remedy by the manager (aka my father). The technical user don't have time to track and uninstall the endless junk on the system so he usually reinstalls the system. This takes quite a time, and requires the technical user to be physically near the system. Thus an idea for an automatically recovery system has sprung to the technical user's mind and is presented below.
Specs: A home system running windows on partition /dev/hda1 wishes to have the content of /dev/hda1 partition recovered once in a while, and upon request from a file stored on a different partition. The system should also be able to update the image file from the partition upon request. Ideally this request should be able to be done also from the windows system. Every way to achieve this goal is kosher.
My General Idea:
Set up a multiboot computer. Make sure the system will boot to a specially crafted linux system once in a while. This linux system will make backups with partimage, and might display a nice configuration untility if I'll be patient enough.
Idea: Change grub into booting into linux once every period of time. Make the linux system automatically restore the partition when loading with certain options.
Is it possible with grub? even a way to load windows X times and then linux (similarily to savedefault option) is good enough for now.
Is changing grub's source to add this feature a good idea?
Any other/better ideas are welcomed.

		
---------------------------------
 Yahoo! FareChase - Search multiple travel sites in one click.  
--0-904839554-1130414667=:19088
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>Goal: Make the computer load a linux system every certain amount of times, this system would restoe from backup other system installed on a different partition.<BR>Reason: When untechnical users (aka my little brother at my father's house) are using the&nbsp; windows system they tend to ruin it (installing many small programs w/o proper unistallation method causing the computer to be slower, installing viruses) this cause the technical user (aka me) to be asked for remedy by the manager (aka my father). The technical user don't have time to track and uninstall the endless junk on the system so he usually reinstalls the system. This takes quite a time, and requires the technical user to be physically near the system. Thus an idea for an automatically recovery system has sprung to the technical user's mind and is presented below.<BR>Specs: A home system running windows on partition /dev/hda1 wishes to have the content of /dev/hda1 partition recovered once in a while, and upon
 request from a file stored on a different partition. The system should also be able to update the image file from the partition upon request. Ideally this request should be able to be done also from the windows system. Every way to achieve this goal is kosher.<BR>My General Idea:<BR>Set up a multiboot computer. Make sure the system will boot to a specially crafted linux system once in a while. This linux system will make backups with partimage, and might display a nice configuration untility if I'll be patient enough.<BR>Idea: Change grub into booting into linux once every period of time. Make the linux system automatically restore the partition when loading with certain options.<BR>Is it possible with grub? even a way to load windows X times and then linux (similarily to savedefault option) is good enough for now.</DIV>
<DIV>Is&nbsp;changing grub's source to add this feature a good idea?</DIV>
<DIV>Any other/better ideas are welcomed.</DIV><p>
		<hr size=1> <a href="http://us.lrd.yahoo.com/_ylc=X3oDMTFqODRtdXQ4BF9TAzMyOTc1MDIEX3MDOTY2ODgxNjkEcG9zAzEEc2VjA21haWwtZm9vdGVyBHNsawNmYw--/SIG=110oav78o/**http%3a//farechase.yahoo.com/">Yahoo! FareChase - Search multiple travel sites in one click.</a>

 

 
--0-904839554-1130414667=:19088--


