Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaEGk-0001Mt-6m
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 09:46:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaEGi-0001Mi-NJ
	for grub-devel@gnu.org; Tue, 15 Jun 2004 09:46:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaEGh-0001MW-UQ
	for grub-devel@gnu.org; Tue, 15 Jun 2004 09:46:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaEGh-0001MM-Oc
	for grub-devel@gnu.org; Tue, 15 Jun 2004 09:46:27 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaEFb-0001Yv-77
	for grub-devel@gnu.org; Tue, 15 Jun 2004 09:45:19 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id EFD274269; Tue, 15 Jun 2004 15:45:17 +0200 (CEST)
Date: Tue, 15 Jun 2004 15:45:17 +0200
To: grub-devel@gnu.org
Message-ID: <20040615134517.GA19541@artax.karlin.mff.cuni.cz>
Mail-Followup-To: grub-devel@gnu.org
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<20040615113923.GA5398@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20040615113923.GA5398@artax.karlin.mff.cuni.cz>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal/cmdline bug & patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 15 Jun 2004 13:46:28 -0000

I missed there, that hist_end is _not_ the last entry, but it is by one
after it. So here is final version of patch:

--- grub2_x/normal/cmdline.c	2004-06-15 15:41:57.000000000 +0200
+++ grub2_patched/normal/cmdline.c	2004-06-15 15:41:22.000000000 +0200
@@ -52,11 +52,11 @@
 	  int delsize = hist_used - newsize;
 	  hist_used = newsize;
 
-	  for (i = 0; i < delsize; i++)
+	  for (i = 1; i <= delsize; i++)
 	    {
 	      int pos = hist_end - i;
-	      if (pos > hist_size)
-		pos -= hist_size;
+	      if (pos < 0)
+		pos += hist_size;
 	      grub_free (old_hist_lines[pos]);
 	    }
 
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.45533805151



