Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkeRg-0001D2-Ci
	for mharc-grub-devel@gnu.org; Tue, 30 Sep 2008 08:35:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkeRe-0001BG-F4
	for grub-devel@gnu.org; Tue, 30 Sep 2008 08:35:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkeRc-00019n-Ks
	for grub-devel@gnu.org; Tue, 30 Sep 2008 08:35:13 -0400
Received: from [199.232.76.173] (port=44371 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkeRc-00019a-9C
	for grub-devel@gnu.org; Tue, 30 Sep 2008 08:35:12 -0400
Received: from mail.newtec.eu ([62.58.98.194]:1539)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hans.lambermont@newtec.eu>) id 1KkeRb-0007zs-LX
	for grub-devel@gnu.org; Tue, 30 Sep 2008 08:35:12 -0400
Received: from (NEWTEC_CY.NEWTEC_CORP.NEWTEC_ROOT.newtec.be [192.168.1.209])
	by scmgateway.newtec.be with smtp
	id 7e89_37110b2a_8eec_11dd_8b1c_00188b32e08b;
	Tue, 30 Sep 2008 14:35:10 +0200
Received: from betur.newtec.eu ([192.168.210.209])
	by mail.newtec.eu with ESMTP; Tue, 30 Sep 2008 14:34:51 +0200
Received: from (unknown [192.168.210.209]) by scmgateway.newtec.be with smtp
	id 7e56_2d7ba05c_8eec_11dd_ba4e_00188b32e08b;
	Tue, 30 Sep 2008 14:34:51 +0200
Received: from gagh (gagh.ehv.newtec.eu [192.168.210.140])
	by betur.newtec.eu with ESMTP; Tue, 30 Sep 2008 14:34:41 +0200
Received: by gagh (Postfix, from userid 1001)
	id A64217EACE; Tue, 30 Sep 2008 14:34:36 +0200 (CEST)
Date: Tue, 30 Sep 2008 14:34:36 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080930123436.GA8865@gagh.ehv.newtec.eu>
References: <20080828111405.GD8224@gagh.ehv.newtec.eu>
	<1219922711.4598.49.camel@fz.local>
	<20080829090019.GA6721@gagh.ehv.newtec.eu>
	<87wshzhkh7.fsf@xs4all.nl> <1220476513.21922.7.camel@fz.local>
	<20080909130351.GB6969@gagh.ehv.newtec.eu>
	<20080923082929.GA7205@gagh.ehv.newtec.eu>
	<1222160281.4118.1.camel@fz.local> <20080924094517.GA6973@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080924094517.GA6973@thorin>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
From: hans.lambermont@newtec.eu (Hans Lambermont)
X-NAI-Spam-Score: 0
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub 1.96 svn 20080813 and circular lvm2 metadata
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
X-List-Received-Date: Tue, 30 Sep 2008 12:35:14 -0000

Robert Millan wrote on 20080924:

> On Tue, Sep 23, 2008 at 10:58:01AM +0200, Felix Zielcke wrote:
>> Am Dienstag, den 23.09.2008, 10:29 +0200 schrieb Hans Lambermont:
>>> The new patch was sent to the list 2 weeks ago.
>>> (See http://lists.gnu.org/archive/html/grub-devel/2008-09/msg00210.html )
>>> Is there anything else that is needed ?
>> For me personally it looks fine, but it would be good if Marco has a
>> look over it and unfornatunately he doestn't have much free time now.
> So let's put him in CC.

My email address I put in the changelog proposal will stop working soon, so
here's a new one that'll last longer :

This is intended for the Changelog :

2008-09-09  Hans Lambermont  <hans@lambermont.dyndns.org>

       * disk/lvm.c (grub_lvm_scan_device): Allocate buffer space for the
       circular metadata worst case scenario. If the metadata is circular
       then copy the wrap in place.
       * include/grub/lvm.h: Add GRUB_LVM_MDA_HEADER_SIZE, from the LVM2
       project lib/format_text/layout.h
       Circular metadata bug found and patch debugged by
       Jan Derk Gerlings  <jan.derk.gerlings@newtec.eu>

The address of Jan Derk will stop working too, I'll send an new one as
soon as I have it.

regards,
   Hans Lambermont
-- 
Hans Lambermont, M.Sc.  -  Newtec  -  OS-Platform&VAS
http://newtec.eu/    t:+31408519234    m:+31629064887


