Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9jfj-000878-D3
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2005 07:55:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9jfe-00085z-4R
	for grub-devel@gnu.org; Fri, 11 Mar 2005 07:55:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9jfc-000857-MH
	for grub-devel@gnu.org; Fri, 11 Mar 2005 07:55:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9jdB-000763-8w
	for grub-devel@gnu.org; Fri, 11 Mar 2005 07:52:41 -0500
Received: from [193.96.115.65] (helo=relay.materna.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9jAT-0007LA-Oz
	for grub-devel@gnu.org; Fri, 11 Mar 2005 07:23:02 -0500
Received: from ganymed.materna.de (ganymed.materna.de [139.2.34.141])
	by relay.materna.de (Postfix) with ESMTP id CD3E86810
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 13:23:00 +0100 (MET)
Received: from ganymed.materna.de (localhost [127.0.0.1])
	by mail.materna.de (Postfix) with ESMTP id A291F2443E
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 13:23:00 +0100 (MET)
Received: from seven.materna.de (seven.materna.de [139.2.152.163])
	by mail.materna.de (Postfix) with ESMTP id 8B32B24409
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 13:23:00 +0100 (MET)
From: Tobias Wollgam <tobias.wollgam@materna.de>
Organization: Materna GmbH
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 11 Mar 2005 13:22:59 +0100
User-Agent: KMail/1.7.2
References: <423173E6.2070602@auto.ucl.ac.be>
In-Reply-To: <423173E6.2070602@auto.ucl.ac.be>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200503111323.00060.tobias.wollgam@materna.de>
Subject: Re: network support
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
X-List-Received-Date: Fri, 11 Mar 2005 12:55:15 -0000


> I started to integrate network support into grub2 using the code from
> etherboot 5.3.14.
>
> Although it is still very basic, I sent it now as I saw the post
> "question" about network support, so it might be time to discuss
> about it.
>
> What I've done so far is simply to add a "lspci" command as a grub
> module, which seems to work on my pc. Because it uses the pci code
> from etherboot, it should be a good starting point to start porting
> all their drivers.

very well, lspci, very usefull tool if one works with nics ...

> I was thinking that it could be a good idea to be able to use their
> drivers with no modification at all so that future management would
> be easier. New driver in grub would also mean new drivers in
> etherboot and the other way around.

Yes, I think not modifying the code would be a nice thing.

> In grub legacy, there was this problem when compiling a lot of
> drivers in. How do we avoid it here ? I was thinking that it could be
> possible to use the lspci to find out the device id and initialize
> only the right driver, but maybe it is not practical ? Is it done
> anywhere else like that or do they probe the card by trying the
> iniliazation routine of the driver ?
>
> Also, if we add a tftp command, what should we do with the downloaded
> file. Maybe it would be convenient to have some kind of ramfs to be
> able to copy the files there ?

I think it should be handled like in grub 1, but I do not know the 
capabilities of grub 2.



