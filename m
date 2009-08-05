Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYc57-0001qT-At
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2009 04:42:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYc55-0001oa-4z
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:42:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYc50-0001jz-DU
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:42:42 -0400
Received: from [199.232.76.173] (port=59617 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYc50-0001js-7I
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:42:38 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:63955)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MYc4z-0004IK-Lo
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:42:37 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n758gZGJ004436
	for <grub-devel@gnu.org>; Wed, 5 Aug 2009 01:42:35 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.02 64bit (built Apr 16
	2009))
	id <0KNW00900AT8W900@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	05 Aug 2009 01:42:35 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.02
	64bit (built Apr 16 2009)) with ESMTPSA id
	<0KNW004FTAUYUT80@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 05 Aug 2009 01:42:35 -0700 (PDT)
Date: Wed, 05 Aug 2009 01:41:10 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908050132160.887115@oretfbsg.Jrfg.Fha.PBZ>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: i386/pc/grub-setup.c question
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
X-List-Received-Date: Wed, 05 Aug 2009 08:42:43 -0000

Hi,


   I've been looking at grub-setup.c and am perplexed by the following code:


   /* Make sure that GRUB reads the identical image as the OS.  */
   tmp_img = xmalloc (core_size);
   core_path_dev = grub_util_get_path (dir, core_file);

   /* It is a Good Thing to sync two times.  */
   sync ();
   sync ();

#define MAX_TRIES       5

   for (i = 0; i < MAX_TRIES; i++)
     {
       grub_util_info ("attempting to read the core image `%s' from GRUB%s",
                       core_path_dev, (i == 0) ? "" : " again");

       grub_disk_cache_invalidate_all ();

       file = grub_file_open (core_path_dev);
       if (file)
         {
           if (grub_file_size (file) != core_size)

   ....



   Has the blocklist (--force) code path been tested? Since grub_file_open 
fails if there's no device specified in the string, and since core_path_dev 
cannot include a device spec (since it's a concatenation of the grub directory 
+ the core filename), I can't see how this loop could work, but I may be 
missing something :).


  Thanks,
  --S


