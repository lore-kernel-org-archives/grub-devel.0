Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNvgc-0004gP-TH
	for mharc-grub-devel@gnu.org; Tue, 29 Jul 2008 16:20:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNvga-0004cE-UN
	for grub-devel@gnu.org; Tue, 29 Jul 2008 16:20:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNvga-0004aU-3u
	for grub-devel@gnu.org; Tue, 29 Jul 2008 16:20:44 -0400
Received: from [199.232.76.173] (port=56191 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNvga-0004a9-0L
	for grub-devel@gnu.org; Tue, 29 Jul 2008 16:20:44 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:53422)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KNvgZ-00036P-JX
	for grub-devel@gnu.org; Tue, 29 Jul 2008 16:20:43 -0400
Received: from fz (e180016111.adsl.alicedsl.de [85.180.16.111])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KNvgL3lCM-0000yO; Tue, 29 Jul 2008 22:20:30 +0200
Message-ID: <D9B3B157382F47568EF6B303B6E162D2@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <1217286307.4016.107.camel@fz-deb.local>
Date: Tue, 29 Jul 2008 22:20:29 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="UTF-8"; reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX180ZdnOTSzqYOw1xZUz0ia9eCWkXGud0IXJkUp
	jbTPsp84x/WXmSY/99lzAlVS/2lWUSY1gi16bj961ME1pFN9W9
	LRctQ4CJlOz+jKXLFK7MDzDRPfEVCMN
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: [PATCH] show an error instead of segfaulting on grub-probe -t
	partmap on a unsynced raid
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
X-List-Received-Date: Tue, 29 Jul 2008 20:20:45 -0000

>#0  0x00000000004015f9 in probe_partmap (disk=0x0)
>at /home/fz/grub/grub2-1.96+20080724/util/grub-probe.c:87
>87   if (disk->partition == NULL)


This is really a good way to get more into this coding and debugging C stuff in general and especially, into grub2's code.

As far as I could find out now (more with trying it out then reading the code) grub itself can handle a raid1
with one missing device or an unsynced one.
Here's a patch which print an error on "grub-probe -t partmap /" instead of segfaulting.
I have to find out why "grub-probe -t fs /" fails with one missing device but succeeds with an unsynced one.
First I thought I let it continue and just print out a warning, but there's no grub_util_warn() and probable anyway better
to reject installing grub on a not fully synced raid.

Please comment :)


Index: util/grub-probe.c
===================================================================
--- util/grub-probe.c   (Revision 1747)
+++ util/grub-probe.c   (Arbeitskopie)
@@ -179,6 +179,8 @@
        list = dev->disk->dev->memberlist (dev->disk);
       while (list)
        {
+         if (! list->disk)
+           grub_util_error ("At least one underlying device for %s is missing.",dev->disk->name);
          probe_partmap (list->disk);
          tmp = list->next;
          free (list);
 


