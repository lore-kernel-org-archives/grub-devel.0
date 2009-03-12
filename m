Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhbP8-0000h9-6N
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 23:16:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhbP6-0000h1-83
	for grub-devel@gnu.org; Wed, 11 Mar 2009 23:16:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhbP4-0000gp-On
	for grub-devel@gnu.org; Wed, 11 Mar 2009 23:16:15 -0400
Received: from [199.232.76.173] (port=42632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhbP4-0000gj-Hy
	for grub-devel@gnu.org; Wed, 11 Mar 2009 23:16:14 -0400
Received: from c60.cesmail.net ([216.154.195.49]:54620)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LhbP4-000879-9H
	for grub-devel@gnu.org; Wed, 11 Mar 2009 23:16:14 -0400
Received: from unknown (HELO webmail2) ([192.168.1.183])
	by c60.cesmail.net with ESMTP; 11 Mar 2009 23:16:11 -0400
Received: from pool-141-152-252-28.phlapa.east.verizon.net
	(pool-141-152-252-28.phlapa.east.verizon.net [141.152.252.28]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 11 Mar 2009
	23:16:32 -0400
Message-ID: <20090311231632.w672x2v9c4g8owsg-cebfxv@webmail.spamcop.net>
Date: Wed, 11 Mar 2009 23:16:32 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1236731686.9908.22.camel@localhost.localdomain>
	<1236744273.27368.7.camel@mj>
	<1236815560.8320.78.camel@localhost.localdomain>
In-Reply-To: <1236815560.8320.78.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Search command.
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
X-List-Received-Date: Thu, 12 Mar 2009 03:16:16 -0000

Quoting "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>:

> Nope, as above, because we cannot set Prefix to include the device
> programmatically, as soon as you've changed your root, you can no longer
> load modules or use commands.

You can preload all the modules you need with insmod in the common  
section.  Then you don't need to worry about the prefix anymore.  The  
memory will be freed once the OS starts loading.

-- 
Regards,
Pavel Roskin


