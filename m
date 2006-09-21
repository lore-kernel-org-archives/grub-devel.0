Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQScH-0004Gb-15
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 13:45:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQScF-0004Dq-0f
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:45:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQScE-0004De-H7
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:45:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQScE-0004Db-BO
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:45:38 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQSfm-0002EL-S3
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:49:19 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GQSbz-000617-2y
	for grub-devel@gnu.org; Thu, 21 Sep 2006 19:45:23 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GQSbx-0006om-BY
	for grub-devel@gnu.org; Thu, 21 Sep 2006 19:45:21 +0200
Date: Thu, 21 Sep 2006 19:45:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060921174506.GA25993@khazad.dyndns.org>
References: <20060917210823.GA22994@khazad.dyndns.org>
	<200609210357.45700.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200609210357.45700.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [PATCH] Linux I2O devices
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
X-List-Received-Date: Thu, 21 Sep 2006 17:45:39 -0000

On Thu, Sep 21, 2006 at 03:57:45AM +0200, Yoshinori K. Okuji wrote:
> On Sunday 17 September 2006 23:08, Robert Millan wrote:
> > Support for Linux I2O devices (imported from GRUB Legacy).
> >
> > 2006-09-17  Robert Millan  <rmh@aybabtu.com>
> >
> > 	Import from GRUB Legacy (lib/device.c):
> > 	* util/i386/pc/grub-mkdevicemap.c (get_i2o_disk_name): New function.
> > 	(init_device_map) [__linux__]: Add support for I2O devices.
> 
> That looks okay to me. Thanks.

Ok, committed.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


