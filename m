Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjtLV-0003in-Sq
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 06:50:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjtLU-0003hm-OD
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:50:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjtLP-0003du-FL
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:49:59 -0400
Received: from [199.232.76.173] (port=45636 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjtLP-0003dr-A8
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:49:55 -0400
Received: from mailout03.t-online.de ([194.25.134.81]:42769)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LjtLM-00023E-GK
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:49:53 -0400
Received: from fwd11.aul.t-online.de by mailout03.sul.t-online.de with smtp 
	id 1LjtLG-0003JH-01; Wed, 18 Mar 2009 11:49:46 +0100
Received: from localhost
	(r47RbiZCwhSvQDstl1K7zI1jBmRJklbfGVZhUbgf-GGR2qtfzKOUDeCjqUi4sO1gn8@[172.20.101.250])
	by fwd11.aul.t-online.de
	with esmtp id 1LjtKx-0qHDTE0; Wed, 18 Mar 2009 11:49:27 +0100
MIME-Version: 1.0
Received: from 194.45.13.131:38701 by cmpweb27.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-2-24 on API V3-3-19)
In-Reply-To: <20090318100933.GA20072@thorin>
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
	<affa79920808172222j1dd7565bmdcdec43e988e723e@mail.gmail.com>
	<affa79920808220526w8727609x7d5a5e2d62fe431b@mail.gmail.com>
	<affa79920903120149i381f13a6m3131283e0f9b2506@mail.gmail.com>
	<20090313192016.GD17068@thorin>
	<affa79920903161138o580c3216h617cf2666f4df7b7@mail.gmail.com>
	<20090318100933.GA20072@thorin>
Date: Wed, 18 Mar 2009 11:49:27 +0100
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-24
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1LjtKx-0qHDTE0@fwd11.aul.t-online.de>
X-ID: r47RbiZCwhSvQDstl1K7zI1jBmRJklbfGVZhUbgf-GGR2qtfzKOUDeCjqUi4sO1gn8@t-dialin.net
X-TOI-MSGID: f55fa7f9-26b0-4b08-8875-ad81e6b3e7c3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: precision formatting in grub_printf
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
X-List-Received-Date: Wed, 18 Mar 2009 10:50:01 -0000

Robert Millan wrote:
> > Changelog:
> > 2008-08-17  Deepak Vankadaru  <deepak.vankadaru@gmail.com>
> > 
> > Support for precision formatting in grub_printf
> > 
> > * kern/misc.c: modified grub_vsprintf to parse and handle precision
> > formatting
> > 
> 
> Thanks.  Please could you provide this in unified diff format? (diff
> -u) 


I already added (fixed) the precision parsing and added handling of '%s'
precision (truncation):
http://svn.savannah.gnu.org/viewvc/trunk/grub2/kern/misc.c?root=grub&r1=1936&r2=1954
The parsing part of this new patch might conflict with this change.

-- 
Christian Franke





