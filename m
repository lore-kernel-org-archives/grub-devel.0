Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BONq9-0000e7-Lv
	for mharc-grub-devel@gnu.org; Thu, 13 May 2004 17:34:05 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BONq5-0000bE-KZ
	for grub-devel@gnu.org; Thu, 13 May 2004 17:34:01 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BONpW-0000Li-Gm
	for grub-devel@gnu.org; Thu, 13 May 2004 17:33:59 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BONe7-0005Us-2p
	for grub-devel@gnu.org; Thu, 13 May 2004 17:21:39 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 3EB561EACAB51
	for <grub-devel@gnu.org>; Thu, 13 May 2004 17:21:37 -0400 (EDT)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 13 May 2004 23:25:13 +0200
User-Agent: KMail/1.5.3
References: <200405100340.47184.mjflick@theblob.org>
In-Reply-To: <200405100340.47184.mjflick@theblob.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200405132325.13332.okuji@enbug.org>
Subject: Re: New GRUB web page layout
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 May 2004 21:34:02 -0000

Thank you, Michael.

On Monday 10 May 2004 09:40, Michael J. Flickinger wrote:
> I updated http://www.gnu.org/software/grub/ with a new layout, akin
> to that of gnu classpath.
> (just wait for the changes to be pushed from cvs to the webserver)

That's great.

> I'd like some feedback on what you all think of it.
> (As in what you think of the layout and what could be improved upon.)

My feeling is that it would be nicer to split the page. For example, the 
menu could be like this:

==============
GNU GRUB

  Home

GRUB Legacy

  Download
  FAQ
  Manual
  Bug Reports
  Development

GRUB 2

  Download
  FAQ
  Bug Reports
  Development

Links
==============

Then, we could split the page into these:

grub.en.html
grub-legacy.en.html
grub-legacy-faq.en.html
grub-2.en.html
grub-2-faq.en.html
grub-links.en.html

Or, if you want, these could be more:

grub.en.html
grub-legacy-download.en.html
grub-legacy-faq.en.html
grub-legacy-bugs.en.html
grub-legacy-devel.en.html
grub-2-download.en.html
grub-2-faq.en.html
grub-2-bugs.en.html
grub-2-devel.en.html
grub-links.en.html

I'd like to have many small pages rather than a few big pages, because 
the menu can be out of your display when you see the bottom of a page.

To split it to many pages, it would be necessary to use a kind of 
preprocessor for HTML, because all HTML files should share the same 
menu.

Okuji



