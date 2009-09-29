Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsUoX-0008CR-QX
	for mharc-grub-devel@gnu.org; Tue, 29 Sep 2009 00:59:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsUoV-0008CL-It
	for grub-devel@gnu.org; Tue, 29 Sep 2009 00:59:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsUoR-0008C8-VN
	for grub-devel@gnu.org; Tue, 29 Sep 2009 00:59:47 -0400
Received: from [199.232.76.173] (port=38696 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsUoR-0008C5-PN
	for grub-devel@gnu.org; Tue, 29 Sep 2009 00:59:43 -0400
Received: from lo.gmane.org ([80.91.229.12]:40214)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MsUoR-0007Wb-8e
	for grub-devel@gnu.org; Tue, 29 Sep 2009 00:59:43 -0400
Received: from list by lo.gmane.org with local (Exim 4.50) id 1MsUo2-0003M8-LX
	for grub-devel@gnu.org; Tue, 29 Sep 2009 06:59:18 +0200
Received: from 118.210.14.162 ([118.210.14.162])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 29 Sep 2009 06:59:18 +0200
Received: from arthur.marsh by 118.210.14.162 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 29 Sep 2009 06:59:18 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 29 Sep 2009 14:24:19 +0930
Message-ID: <0hg8p6-mmi.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 118.210.14.162
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: commands/search.c - not finding hd0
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
X-List-Received-Date: Tue, 29 Sep 2009 04:59:47 -0000

Hi, looking at a fragment of commands/search.c:

     else
       {
         /* type is SEARCH_FS_UUID or SEARCH_LABEL */
         grub_device_t dev;
         grub_fs_t fs;
         int (*compare_fn) (const char *, const char *);
         char *quid;
	/* grub_printf added for debugging */
         grub_printf(" %d", count);
         dev = grub_device_open (name);
         if (dev)
           {
             fs = grub_fs_probe (dev);
             compare_fn =
               (type == SEARCH_FS_UUID) ? grub_strcasecmp : grub_strcmp;

             if (fs && ((type == SEARCH_FS_UUID) ? fs->uuid : fs->label))
               {
                 if (type == SEARCH_FS_UUID)
                   {
                   fs->uuid (dev, &quid);
                   grub_printf (" %s\n", name);
                   }


I added the first grub_printf statement to figure out what the value of 
count was before each call to grub_device_open, and it would report "0" 
four times before printing the first device found, and then only 
partitions on hd1 and hd2 were found (listed by the second grub_printf 
that I added).

Can anyone suggest patches to the file that contains grub_device_open in 
order to print out what devices it is trying to open, and why it is not 
successfully opening hd0?

Arthur.



