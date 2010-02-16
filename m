Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhTGo-0004ro-Iw
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 14:39:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhTGm-0004pc-AQ
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:39:40 -0500
Received: from [140.186.70.92] (port=34620 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhTGl-0004pE-LP
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:39:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NhTGk-0000p0-JB
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:39:39 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:59357)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NhTGk-0000ot-7m
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:39:38 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o1GJdaN0028458
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 11:39:37 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KXY0030091TK400@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	16 Feb 2010 11:39:36 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KXY00D1B99TJBD0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 16 Feb 2010 11:39:29 -0800 (PST)
Date: Tue, 16 Feb 2010 11:38:28 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <201002161906.07800.szymon@janc.net.pl>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1002161137470.16579@oretfbsg.Jrfg.Fha.PBZ>
References: <201002161906.07800.szymon@janc.net.pl>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] transparent file reader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Feb 2010 19:39:40 -0000


  How do consumers of this interface determine the underlying cause of the 
problem?  Sometimes, more layering creates more problems than it solves. 
Think about how you determine the message to display when getting a return 
value from a function.

  --S

Quoting Szymon Janc, who wrote the following on Tue, 16 Feb 2010:

> Hello,
>
> Attached patch makes file reader transparent. It should make adding new filters
> to file reader easier.
>
> - gzio.h is gone
> - gzio is no more transparent, transparency is handled in grub_file_open()
> - renamed GRUB_ERR_BAD_GZIP_DATA to GRUB_ERR_BAD_IOFILTER_DATA, it will be
> used by other ios like xzio
>
>
> What do You think about it?
>
>
> -- 
> Szymon K. Janc
> szymon@janc.net.pl // GG: 1383435
>


